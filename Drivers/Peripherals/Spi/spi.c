// SPDX-License-Identifier: MIT
// STM32G070RB SPI driver (bare-metal CMSIS) — pronto para uso real.
// - Liga RCC de DMA1/DMAMUX1 automaticamente (com fallbacks).
// - DMA parametrizado por índice de canal (1..7); DMAMUX via Channel0..N.
// - IRQs fracos prontos (DMA e SPI).
// - Polling, interrupção (não-DMA) e DMA full-duplex.

#include <stdint.h>     // uintptr_t
#include <stddef.h>
#include "stm32g0xx.h"
#include "spi.h"

// Se você tiver o driver de GPIO e quiser usar spi_g0_config_pins_spi1_default():
#if __has_include("gpio.h")
  #include "gpio.h"
#endif

// ======================= RCC: fallbacks de macros ========================
#ifndef RCC_AHBENR_DMA1EN
# ifdef RCC_AHBENR_DMAEN
#  define RCC_AHBENR_DMA1EN RCC_AHBENR_DMAEN
# endif
#endif

#ifndef RCC_APBENR2_DMAMUXEN
# ifdef RCC_AHBENR_DMAMUX1EN
#  define RCC_APBENR2_DMAMUXEN RCC_AHBENR_DMAMUX1EN
# endif
#endif

spi_g0_handle_t hspi1;
spi_g0_handle_t hspi2;

// ========================== Clocks de DMA/DMAMUX =========================
static inline void enable_dma_clocks(void)
{
#ifdef RCC_AHBENR_DMA1EN
    RCC->AHBENR  |= RCC_AHBENR_DMA1EN;
#endif
#ifdef RCC_APBENR2_DMAMUXEN
    RCC->APBENR2 |= RCC_APBENR2_DMAMUXEN;
#endif
}

// ========================== Helpers gerais ===============================
static inline uint32_t wait_loop(uint32_t us) { return us * 24u + 1u; } // conservador
static inline uint8_t is_16b(const spi_g0_handle_t *h){ return h->cfg.datasize==SPI_G0_DS_16BIT; }

static inline void enable_spi_clock(spi_g0_inst_t inst){
    if (inst == SPI_G0_1) RCC->APBENR2 |= RCC_APBENR2_SPI1EN;
    else                  RCC->APBENR1 |= RCC_APBENR1_SPI2EN;
}
static inline SPI_TypeDef* spi_ptr(spi_g0_inst_t inst){ return (inst==SPI_G0_1)? SPI1: SPI2; }
static inline IRQn_Type    spi_irqn(spi_g0_inst_t inst){ return (inst==SPI_G0_1)? SPI1_IRQn: SPI2_IRQn; }

static void spi_disable_periph(SPI_TypeDef *s){ s->CR1 &= ~SPI_CR1_SPE; (void)s->CR1; }
static void spi_enable_periph (SPI_TypeDef *s){ s->CR1 |=  SPI_CR1_SPE; (void)s->CR1; }

// ====================== DMA helpers (canal por índice) ====================
// Bits por canal (1..7) no ISR/IFCR: GIF(0), TCIF(1), HTIF(2), TEIF(3), repetem a cada canal.
static inline uint32_t dma_mask_bit(uint8_t idx, uint8_t which){ return (1u << (((uint32_t)idx - 1u) * 4u + which)); }
static inline uint32_t dma_gif (uint8_t idx){ return dma_mask_bit(idx,0); }
static inline uint32_t dma_tcif(uint8_t idx){ return dma_mask_bit(idx,1); }
static inline uint32_t dma_htif(uint8_t idx){ return dma_mask_bit(idx,2); }
static inline uint32_t dma_teif(uint8_t idx){ return dma_mask_bit(idx,3); }

static inline DMA_Channel_TypeDef* dma_ch_ptr(uint8_t idx){
    switch (idx) {
        case 1: return DMA1_Channel1;
        case 2: return DMA1_Channel2;
        case 3: return DMA1_Channel3;
        case 4: return DMA1_Channel4;
        case 5: return DMA1_Channel5;
#if defined(DMA1_Channel6)
        case 6: return DMA1_Channel6;
#endif
#if defined(DMA1_Channel7)
        case 7: return DMA1_Channel7;
#endif
        default: return DMA1_Channel1;
    }
}

// Retorna o canal do DMAMUX casado com o canal DMA (índice 1..7). Robusto a headers diferentes.
static inline DMAMUX_Channel_TypeDef* dmamux_ch_ptr(uint8_t idx)
{
#if defined(DMAMUX1_Channel0)
    // DMAMUX1_Channel0,1,2... são contíguos; podemos fazer aritmética de ponteiro
    if (idx >= 1) {
        return (DMAMUX_Channel_TypeDef *)((uintptr_t)DMAMUX1_Channel0 + (uintptr_t)(idx - 1u) * sizeof(DMAMUX_Channel_TypeDef));
    }
    return DMAMUX1_Channel0;
#else
    // Fallback com o que existir no header
    switch (idx) {
    #if defined(DMAMUX1_Channel1)
        case 1: return DMAMUX1_Channel1;
    #endif
    #if defined(DMAMUX1_Channel2)
        case 2: return DMAMUX1_Channel2;
    #endif
    #if defined(DMAMUX1_Channel3)
        case 3: return DMAMUX1_Channel3;
    #endif
    #if defined(DMAMUX1_Channel4)
        case 4: return DMAMUX1_Channel4;
    #endif
    #if defined(DMAMUX1_Channel5)
        case 5: return DMAMUX1_Channel5;
    #endif
    #if defined(DMAMUX1_Channel6)
        case 6: return DMAMUX1_Channel6;
    #endif
    #if defined(DMAMUX1_Channel7)
        case 7: return DMAMUX1_Channel7;
    #endif
        default: return 0;
    }
#endif
}

static inline uint8_t dma_tc_pending(DMA_TypeDef *d, uint8_t idx){ return (d->ISR & dma_tcif(idx)) ? 1u:0u; }
static inline uint8_t dma_te_pending(DMA_TypeDef *d, uint8_t idx){ return (d->ISR & dma_teif(idx)) ? 1u:0u; }
static inline void dma_clear_all(DMA_TypeDef *d, uint8_t idx)
{
    d->IFCR = dma_gif(idx) | dma_tcif(idx) | dma_htif(idx) | dma_teif(idx);
}

// ============================= API: init/base =============================
spi_g0_status_t spi_g0_init(spi_g0_handle_t *h, const spi_g0_cfg_t *cfg)
{
    if (!h || !cfg) return SPI_G0_ERR_INVALID;
    if (cfg->datasize!=SPI_G0_DS_8BIT && cfg->datasize!=SPI_G0_DS_16BIT) return SPI_G0_ERR_INVALID;

    h->cfg = *cfg;
    enable_spi_clock(cfg->inst);
    h->spi  = spi_ptr(cfg->inst);
    h->irqn = spi_irqn(cfg->inst);

    SPI_TypeDef *s = h->spi;

    spi_disable_periph(s);

    uint32_t cr1 = 0;
    if (cfg->mode == SPI_G0_MODE_MASTER) cr1 |= SPI_CR1_MSTR;
    if (cfg->bit_order == SPI_G0_LSB_FIRST) cr1 |= SPI_CR1_LSBFIRST;
    if (cfg->cpol == SPI_G0_CPOL_HIGH) cr1 |= SPI_CR1_CPOL;
    if (cfg->cpha == SPI_G0_CPHA_2EDGE) cr1 |= SPI_CR1_CPHA;
    cr1 |= ((uint32_t)(cfg->baud_div) << SPI_CR1_BR_Pos) & SPI_CR1_BR;
    if (!cfg->nss_hardware) cr1 |= SPI_CR1_SSM | SPI_CR1_SSI;

    uint32_t cr2 = 0;
    if (cfg->datasize == SPI_G0_DS_16BIT) cr2 |= (0xFu << SPI_CR2_DS_Pos);
    else                                   cr2 |= (0x7u << SPI_CR2_DS_Pos);
#ifdef SPI_CR2_FRXTH
    if (cfg->datasize == SPI_G0_DS_8BIT) cr2 |= SPI_CR2_FRXTH;
#endif
#ifdef SPI_CR2_NSSP
    if (cfg->nssp_pulse && cfg->mode==SPI_G0_MODE_MASTER) cr2 |= SPI_CR2_NSSP;
#endif

    s->CR2 = cr2;
    s->CR1 = cr1;

    (void)s->SR; (void)s->DR;

    h->tx=h->rx=NULL; h->len=h->tx_idx=h->rx_idx=0;
    h->cb=NULL; h->cb_user=NULL;
    h->dma_tx_done=h->dma_rx_done=h->dma_error=0;

    // Defaults DMA/DMAMUX por instância (podem ser sobrescritos no header)
    if (cfg->inst == SPI_G0_1) {
        h->dma_tx_idx = SPI_G0_SPI1_TX_CHIDX;
        h->dma_rx_idx = SPI_G0_SPI1_RX_CHIDX;
        h->dma_tx_req = SPI_G0_REQ_SPI1_TX;
        h->dma_rx_req = SPI_G0_REQ_SPI1_RX;
    } else {
        h->dma_tx_idx = SPI_G0_SPI2_TX_CHIDX;
        h->dma_rx_idx = SPI_G0_SPI2_RX_CHIDX;
        h->dma_tx_req = SPI_G0_REQ_SPI2_TX;
        h->dma_rx_req = SPI_G0_REQ_SPI2_RX;
    }

    return SPI_G0_OK;
}

void    spi_g0_enable (spi_g0_handle_t *h){ if (h&&h->spi) spi_enable_periph(h->spi); }
void    spi_g0_disable(spi_g0_handle_t *h){ if (h&&h->spi) spi_disable_periph(h->spi); }
uint8_t spi_g0_is_busy(spi_g0_handle_t *h){ return (h&&h->spi && (h->spi->SR & SPI_SR_BSY))?1u:0u; }

spi_g0_baud_div_t spi_g0_pick_baud_div(uint32_t pclk_hz, uint32_t f)
{
    if (f==0) return SPI_G0_BRDIV_256;
    uint32_t div = (pclk_hz + f - 1) / f; // ceil
    if (div <= 2)   return SPI_G0_BRDIV_2;
    if (div <= 4)   return SPI_G0_BRDIV_4;
    if (div <= 8)   return SPI_G0_BRDIV_8;
    if (div <= 16)  return SPI_G0_BRDIV_16;
    if (div <= 32)  return SPI_G0_BRDIV_32;
    if (div <= 64)  return SPI_G0_BRDIV_64;
    if (div <= 128) return SPI_G0_BRDIV_128;
    return SPI_G0_BRDIV_256;
}

// Pinos padrão SPI1: PA5=SCK, PA6=MISO (PU), PA7=MOSI — AF0
void spi_g0_config_pins_spi1_default(void)
{
#if __has_include("gpio.h")
    gpio_pin_cfg_t sck =  { .port='A', .pin=5, .mode=GPIO_MODE_AF, .otype=GPIO_OTYPE_PP, .speed=GPIO_SPEED_HIGH, .pull=GPIO_NOPULL, .alt=0 };
    gpio_pin_cfg_t miso = { .port='A', .pin=6, .mode=GPIO_MODE_AF, .otype=GPIO_OTYPE_PP, .speed=GPIO_SPEED_HIGH, .pull=GPIO_PULLUP, .alt=0 };
    gpio_pin_cfg_t mosi = { .port='A', .pin=7, .mode=GPIO_MODE_AF, .otype=GPIO_OTYPE_PP, .speed=GPIO_SPEED_HIGH, .pull=GPIO_NOPULL, .alt=0 };
    gpio_init_pin(&sck); gpio_init_pin(&miso); gpio_init_pin(&mosi);
#endif
}

// ============================ Polling =====================================
static inline void    spi_dr_write(SPI_TypeDef *s, uint16_t v, uint8_t is16){ if (is16) s->DR=v; else *(__IO uint8_t*)&s->DR=(uint8_t)v; }
static inline uint16_t spi_dr_read (SPI_TypeDef *s, uint8_t is16){ return is16? (uint16_t)s->DR : *(__IO uint8_t*)&s->DR; }

spi_g0_status_t spi_g0_tx(spi_g0_handle_t *h, const void *tx, size_t len, uint32_t to_us)
{
    if (!h || !h->spi || !tx || !len) return SPI_G0_ERR_INVALID;

    SPI_TypeDef *s = h->spi;
    const uint8_t *p = (const uint8_t *)tx;
    uint32_t loops;

    /* 0) Aguarda SPI ocioso antes de mexer em DS/SPE */
    loops = wait_loop(to_us);
    while (s->SR & SPI_SR_BSY) {
        if (!(--loops)) return SPI_G0_ERR_TIMEOUT;
    }

    /* 1) Garante frame de 8 bits: CR2.DS = 7 (bits-1) e FRXTH=1 (threshold 8-bit) */
    {
        uint32_t ds = ((s->CR2 & SPI_CR2_DS) >> SPI_CR2_DS_Pos) + 1u;
        if (ds != 8u) {
            /* Desabilita SPI para alterar DS */
            s->CR1 &= ~SPI_CR1_SPE;

            uint32_t cr2 = s->CR2;
            cr2 &= ~SPI_CR2_DS;
            cr2 |= (7u << SPI_CR2_DS_Pos);   /* 8 bits */
            cr2 |= SPI_CR2_FRXTH;            /* RXNE em 8-bit threshold */
            s->CR2 = cr2;

            s->CR1 |= SPI_CR1_SPE;
        } else {
            /* já está em 8 bits → só garante FRXTH=1 */
            s->CR2 |= SPI_CR2_FRXTH;
        }
    }

    /* 2) Transmite em polling (8-bit) descartando eco */
    for (size_t i = 0; i < len; ++i) {
        /* espera TXE */
        loops = wait_loop(to_us);
        while (!(s->SR & SPI_SR_TXE)) {
            if (!(--loops)) return SPI_G0_ERR_TIMEOUT;
        }

        /* escreve 8 bits no DR */
        *(__IO uint8_t *)&s->DR = p[i];

        /* aguarda RXNE e descarta (full-duplex) */
        loops = wait_loop(to_us);
        while (!(s->SR & SPI_SR_RXNE)) {
            if (!(--loops)) return SPI_G0_ERR_TIMEOUT;
        }
        (void)*(__IO uint8_t *)&s->DR;
    }

    /* 3) Garante fim da transmissão */
    loops = wait_loop(to_us);
    while (s->SR & SPI_SR_BSY) {
        if (!(--loops)) return SPI_G0_ERR_TIMEOUT;
    }

    return SPI_G0_OK;
}

spi_g0_status_t spi_g0_rx(spi_g0_handle_t *h, void *rx, size_t len, uint32_t to_us)
{
    if (!h||!h->spi||!rx||!len) return SPI_G0_ERR_INVALID;
    SPI_TypeDef *s=h->spi; uint8_t is16=is_16b(h); uint32_t loops;

    for (size_t i=0;i<len;++i){
        loops=wait_loop(to_us); while(!(s->SR&SPI_SR_TXE)){ if(!(--loops)) return SPI_G0_ERR_TIMEOUT; }
        spi_dr_write(s,0xFFFF,is16);
        loops=wait_loop(to_us); while(!(s->SR&SPI_SR_RXNE)){ if(!(--loops)) return SPI_G0_ERR_TIMEOUT; }
        uint16_t d=spi_dr_read(s,is16);
        if (is16) ((uint16_t*)rx)[i]=d; else ((uint8_t*)rx)[i]=(uint8_t)d;
    }
    loops=wait_loop(to_us); while(s->SR&SPI_SR_BSY){ if(!(--loops)) return SPI_G0_ERR_TIMEOUT; }
    return SPI_G0_OK;
}

spi_g0_status_t spi_g0_txrx(spi_g0_handle_t *h, const void *tx, void *rx, size_t len, uint32_t to_us)
{
    if (!h||!h->spi||!tx||!rx||!len) return SPI_G0_ERR_INVALID;
    SPI_TypeDef *s=h->spi; uint8_t is16=is_16b(h); uint32_t loops;

    for (size_t i=0;i<len;++i){
        loops=wait_loop(to_us); while(!(s->SR&SPI_SR_TXE)){ if(!(--loops)) return SPI_G0_ERR_TIMEOUT; }
        uint16_t t = is16? ((const uint16_t*)tx)[i] : ((const uint8_t*)tx)[i];
        spi_dr_write(s,t,is16);
        loops=wait_loop(to_us); while(!(s->SR&SPI_SR_RXNE)){ if(!(--loops)) return SPI_G0_ERR_TIMEOUT; }
        uint16_t r=spi_dr_read(s,is16);
        if (is16) ((uint16_t*)rx)[i]=r; else ((uint8_t*)rx)[i]=(uint8_t)r;
    }
    loops=wait_loop(to_us); while(s->SR&SPI_SR_BSY){ if(!(--loops)) return SPI_G0_ERR_TIMEOUT; }
    return SPI_G0_OK;
}

// ========================= Interrupção (não-DMA) ==========================
spi_g0_status_t spi_g0_it_start(spi_g0_handle_t *h, const void *tx, void *rx, size_t len,
                                spi_g0_xfer_cplt_cb_t cb, void *user)
{
    if (!h||!h->spi||!len) return SPI_G0_ERR_INVALID;
    if (!tx && !rx) return SPI_G0_ERR_INVALID;

    h->tx=tx; h->rx=rx; h->len=len; h->tx_idx=h->rx_idx=0; h->cb=cb; h->cb_user=user;

    SPI_TypeDef *s=h->spi;
    (void)s->SR; (void)s->DR;
    s->CR2 |= SPI_CR2_RXNEIE | SPI_CR2_TXEIE | SPI_CR2_ERRIE;
    NVIC_EnableIRQ(h->irqn);

    if (h->tx && !h->rx && (s->SR & SPI_SR_TXE)) {
        uint16_t d = is_16b(h)? ((const uint16_t*)h->tx)[h->tx_idx++] : ((const uint8_t*)h->tx)[h->tx_idx++];
        spi_dr_write(s,d,is_16b(h));
    } else if (!h->tx && h->rx && (s->SR & SPI_SR_TXE)) {
        spi_dr_write(s,0xFFFF,is_16b(h));
    }
    return SPI_G0_OK;
}

void spi_g0_irq_handler(spi_g0_handle_t *h)
{
    SPI_TypeDef *s=h->spi; uint8_t is16=is_16b(h);

    if ((s->SR & SPI_SR_RXNE) && (s->CR2 & SPI_CR2_RXNEIE)) {
        uint16_t d=spi_dr_read(s,is16);
        if (h->rx && h->rx_idx < h->len) {
            if (is16) ((uint16_t*)h->rx)[h->rx_idx++]=d;
            else      ((uint8_t*)h->rx)[h->rx_idx++]=(uint8_t)d;
        }
    }

    if ((s->SR & SPI_SR_TXE) && (s->CR2 & SPI_CR2_TXEIE)) {
        if (h->tx && h->tx_idx < h->len) {
            uint16_t d = is16? ((const uint16_t*)h->tx)[h->tx_idx++] : ((const uint8_t*)h->tx)[h->tx_idx++];
            spi_dr_write(s,d,is16);
        } else if (!h->tx && h->rx_idx < h->len) {
            spi_dr_write(s,0xFFFF,is16);
        } else {
            s->CR2 &= ~SPI_CR2_TXEIE;
        }
    }

    if (h->rx_idx >= h->len) {
        while (s->SR & SPI_SR_BSY) { __NOP(); }
        s->CR2 &= ~(SPI_CR2_RXNEIE | SPI_CR2_ERRIE | SPI_CR2_TXEIE);
        NVIC_DisableIRQ(h->irqn);
        if (h->cb) h->cb(h->cb_user);
    }

    if ((s->SR & SPI_SR_OVR) && (s->CR2 & SPI_CR2_ERRIE)) { (void)s->DR; (void)s->SR; }
}

// =============================== DMA ======================================
static void dma_cfg_tx(uint8_t chidx, uint8_t req_id, SPI_TypeDef *s, const void *buf, size_t cnt, uint8_t is16, uint8_t minc)
{
    DMA_Channel_TypeDef *ch = dma_ch_ptr(chidx);
    ch->CCR &= ~DMA_CCR_EN;

    DMAMUX_Channel_TypeDef *mx = dmamux_ch_ptr(chidx);
    if (mx) {
        mx->CCR = (mx->CCR & ~DMAMUX_CxCR_DMAREQ_ID_Msk) | (req_id & DMAMUX_CxCR_DMAREQ_ID_Msk);
    }

    ch->CNDTR = (uint32_t)cnt;
    ch->CPAR  = (uint32_t)&s->DR;
    ch->CMAR  = (uint32_t)buf;

    uint32_t ccr = DMA_CCR_DIR | DMA_CCR_TCIE; // mem->periph
    if (minc) ccr |= DMA_CCR_MINC;
    if (is16) ccr |= DMA_CCR_PSIZE_0 | DMA_CCR_MSIZE_0; // 16-bit
    ch->CCR = ccr;
}

static void dma_cfg_rx(uint8_t chidx, uint8_t req_id, SPI_TypeDef *s, void *buf, size_t cnt, uint8_t is16)
{
    DMA_Channel_TypeDef *ch = dma_ch_ptr(chidx);
    ch->CCR &= ~DMA_CCR_EN;

    DMAMUX_Channel_TypeDef *mx = dmamux_ch_ptr(chidx);
    if (mx) {
        mx->CCR = (mx->CCR & ~DMAMUX_CxCR_DMAREQ_ID_Msk) | (req_id & DMAMUX_CxCR_DMAREQ_ID_Msk);
    }

    ch->CNDTR = (uint32_t)cnt;
    ch->CPAR  = (uint32_t)&s->DR;
    ch->CMAR  = (uint32_t)buf;

    uint32_t ccr = DMA_CCR_TCIE | DMA_CCR_MINC; // periph->mem
    if (is16) ccr |= DMA_CCR_PSIZE_0 | DMA_CCR_MSIZE_0;
    ch->CCR = ccr;
}

spi_g0_status_t spi_g0_dma_start(spi_g0_handle_t *h, const void *tx, void *rx, size_t len,
                                 spi_g0_xfer_cplt_cb_t cb, void *user)
{
    if (!h||!h->spi||!len) return SPI_G0_ERR_INVALID;

    enable_dma_clocks();

    SPI_TypeDef *s=h->spi; uint8_t is16=is_16b(h);
    h->tx=tx; h->rx=rx; h->len=len; h->cb=cb; h->cb_user=user;
    h->dma_tx_done=h->dma_rx_done=0; h->dma_error=0;

    (void)s->SR; (void)s->DR;

    // RX primeiro
    if (rx) {
        dma_cfg_rx(h->dma_rx_idx, h->dma_rx_req, s, rx, len, is16);
        dma_ch_ptr(h->dma_rx_idx)->CCR |= DMA_CCR_EN;
        s->CR2 |= SPI_CR2_RXDMAEN;
    }

    // TX (real ou dummy)
    if (tx) {
        dma_cfg_tx(h->dma_tx_idx, h->dma_tx_req, s, tx, len, is16, 1);
        dma_ch_ptr(h->dma_tx_idx)->CCR |= DMA_CCR_EN;
        s->CR2 |= SPI_CR2_TXDMAEN;
    } else {
        static uint16_t dummy16=0xFFFF; static uint8_t dummy8=0xFF;
        const void *src = is16? (const void*)&dummy16 : (const void*)&dummy8;
        dma_cfg_tx(h->dma_tx_idx, h->dma_tx_req, s, src, len, is16, 0); // sem MINC
        dma_ch_ptr(h->dma_tx_idx)->CCR |= DMA_CCR_EN;
        s->CR2 |= SPI_CR2_TXDMAEN;
    }

    // NVIC padrão (caso não tenha sido habilitado no projeto)
    NVIC_EnableIRQ(DMA1_Channel1_IRQn);
    NVIC_EnableIRQ(DMA1_Channel2_3_IRQn);
#ifdef DMA1_Ch4_7_DMAMUX1_OVR_IRQn
    NVIC_EnableIRQ(DMA1_Ch4_7_DMAMUX1_OVR_IRQn);
#endif
    return SPI_G0_OK;
}

void spi_g0_dma_stop(spi_g0_handle_t *h)
{
    if (!h) return;
    SPI_TypeDef *s=h->spi;

    s->CR2 &= ~(SPI_CR2_TXDMAEN | SPI_CR2_RXDMAEN);

    // desabilita todos os canais (seguro mesmo se não usados)
    for (uint8_t i=1;i<=7;++i) {
        DMA_Channel_TypeDef *ch = dma_ch_ptr(i);
        if (ch && (ch->CCR & DMA_CCR_EN)) ch->CCR &= ~DMA_CCR_EN;
    }
}

// Finalização comum (quando RX terminou — se houver — e TX terminou)
static void try_finalize_dma(spi_g0_handle_t *h)
{
    if (h->dma_error) { spi_g0_dma_stop(h); return; }
    uint8_t done = (h->dma_tx_done && (h->rx ? h->dma_rx_done : 1));
    if (!done) return;

    while (h->spi->SR & SPI_SR_BSY) { __NOP(); }
    spi_g0_dma_stop(h);

    if (h->cb) h->cb(h->cb_user);
}

// ====================== IRQs fracos prontos (DMA/SPI) =====================
// Estes handlers assumem o default do header (SPI1: TX ch2/RX ch3; SPI2: TX ch1/RX ch2).
// Se o seu projeto usar outro roteamento, basta implementar seus próprios IRQHandlers e eles
// substituirão estes (weak).

// Para SPI2_TX (default ch1)
__attribute__((weak)) void DMA1_Channel1_IRQHandler(void)
{
    DMA_TypeDef *D = DMA1;
    uint8_t i = SPI_G0_SPI2_TX_CHIDX;
#ifdef __GNUC__
    extern spi_g0_handle_t hspi2; // defina em algum TU se usar SPI2
#endif
    if (dma_te_pending(D, i)) { dma_clear_all(D,i);
#ifdef __GNUC__
        hspi2.dma_error=1; spi_g0_dma_stop(&hspi2);
#endif
        return;
    }
    if (dma_tc_pending(D, i)) { dma_clear_all(D,i);
#ifdef __GNUC__
        hspi2.dma_tx_done=1; try_finalize_dma(&hspi2);
#endif
    }
}

// Compartilhada para ch2/ch3 (SPI1 TX/RX e SPI2 RX no default)
__attribute__((weak)) void DMA1_Channel2_3_IRQHandler(void)
{
    DMA_TypeDef *D = DMA1;

#ifdef __GNUC__
    extern spi_g0_handle_t hspi1; // defina em algum TU se usar SPI1
#endif

    // SPI1 TX (Ch2)
    {
        uint8_t i = SPI_G0_SPI1_TX_CHIDX;
        if (D->ISR & (dma_teif(i)|dma_tcif(i))) {
            if (dma_te_pending(D,i)) { dma_clear_all(D,i);
#ifdef __GNUC__
                hspi1.dma_error=1; spi_g0_dma_stop(&hspi1);
#endif
            } else if (dma_tc_pending(D,i)) { dma_clear_all(D,i);
#ifdef __GNUC__
                hspi1.dma_tx_done=1; try_finalize_dma(&hspi1);
#endif
            }
        }
    }

    // SPI1 RX (Ch3)
    {
        uint8_t i = SPI_G0_SPI1_RX_CHIDX;
        if (D->ISR & (dma_teif(i)|dma_tcif(i))) {
            if (dma_te_pending(D,i)) { dma_clear_all(D,i);
#ifdef __GNUC__
                hspi1.dma_error=1; spi_g0_dma_stop(&hspi1);
#endif
            } else if (dma_tc_pending(D,i)) { dma_clear_all(D,i);
#ifdef __GNUC__
                hspi1.dma_rx_done=1; try_finalize_dma(&hspi1);
#endif
            }
        }
    }

#ifdef __GNUC__
    // SPI2 RX (default ch2) — se você usar SPI2 e quiser este caminho
    extern spi_g0_handle_t hspi2;
    {
        uint8_t i = SPI_G0_SPI2_RX_CHIDX;
        if (D->ISR & dma_tcif(i)) { dma_clear_all(D,i); hspi2.dma_rx_done=1; try_finalize_dma(&hspi2); }
    }
#endif
}

// DMAMUX overrun (G0 costuma ter esse IRQ combinado)
__attribute__((weak)) void DMA1_Ch4_7_DMAMUX1_OVR_IRQHandler(void)
{
#if defined(DMAMUX1_ChannelStatus) && defined(DMAMUX1_ChannelStatusClear)
    uint32_t p = DMAMUX1_ChannelStatus->CSR;   // bits pendentes por canal
    if (p) { DMAMUX1_ChannelStatusClear->CFR = p; } // write-1-to-clear
#elif defined(DMAMUX1) && defined(DMAMUX_CSR_OIF0)
    uint32_t p = DMAMUX1->CSR;
    if (p) { DMAMUX1->CFR = p; }
#else
    // Sem registradores de overrun no header — nada a fazer
#endif
}

// SPI ISRs (não-DMA) — chamam o handler genérico do driver
__attribute__((weak)) void SPI1_IRQHandler(void)
{
#ifdef __GNUC__
    extern spi_g0_handle_t hspi1;
    spi_g0_irq_handler(&hspi1);
#endif
}
__attribute__((weak)) void SPI2_IRQHandler(void)
{
#ifdef __GNUC__
    extern spi_g0_handle_t hspi2;
    spi_g0_irq_handler(&hspi2);
#endif
}

#if 0
//=====================Aplicação=========================================================
//=====================Polling===================================
#include "rcc.h"
#include "gpio.h"
#include "spi.h"

spi_g0_handle_t hspi1;              // global
#define CS_PORT GPIO_PORT_B
#define CS_PIN  6                   // exemplo: PB6 como CS

static void cs_init(void) {
    gpio_pin_cfg_t cs = {
        .port=CS_PORT, .pin=CS_PIN, .mode=GPIO_MODE_OUTPUT,
        .otype=GPIO_OTYPE_PP, .speed=GPIO_SPEED_HIGH, .pull=GPIO_NOPULL, .alt=0
    };
    gpio_init_pin(&cs);
    gpio_set(CS_PORT, CS_PIN);      // CS inativo (alto), ajuste conforme seu slave
}

int main(void)
{
    // 1) Clock do sistema
    rcc_profile_48mhz_hsi();

    // 2) Pinos SPI1 padrão e CS
    spi_g0_config_pins_spi1_default();
    cs_init();

    // 3) Config SPI1
    spi_g0_cfg_t cfg = {
        .inst = SPI_G0_1,
        .mode = SPI_G0_MODE_MASTER,
        .cpol = SPI_G0_CPOL_LOW,
        .cpha = SPI_G0_CPHA_1EDGE,
        .bit_order = SPI_G0_MSB_FIRST,
        .baud_div  = spi_g0_pick_baud_div(/*pclk*/48000000u, /*alvo*/8000000u),
        .datasize  = SPI_G0_DS_8BIT,
        .nss_hardware = 0,
        .nssp_pulse   = 0
    };
    spi_g0_init(&hspi1, &cfg);
    spi_g0_enable(&hspi1);

    // 4) Polling TXRX
    uint8_t tx[4] = {0x9F, 0x00, 0x00, 0x00}; // comando + 3 bytes dummy
    uint8_t rx[4] = {0};

    gpio_reset(CS_PORT, CS_PIN);                     // CS ativo
    spi_g0_txrx(&hspi1, tx, rx, sizeof(tx), 2000);   // timeout ~2ms por byte (conservador)
    gpio_set(CS_PORT, CS_PIN);                       // CS inativo

    // rx[1..3] contém JEDEC ID
    while (1) { __WFI(); }
}

//=======================Interrupção==========================================
#include "rcc.h"
#include "gpio.h"
#include "spi.h"

spi_g0_handle_t hspi1; // global
#define CS_PORT GPIO_PORT_B
#define CS_PIN  6

static volatile uint8_t spi_done_flag = 0;

static void cs_init(void) {
    gpio_pin_cfg_t cs = { .port=CS_PORT,.pin=CS_PIN,.mode=GPIO_MODE_OUTPUT,
                          .otype=GPIO_OTYPE_PP,.speed=GPIO_SPEED_HIGH,.pull=GPIO_NOPULL,.alt=0 };
    gpio_init_pin(&cs);
    gpio_set(CS_PORT, CS_PIN);
}

static void on_spi_done(void *user) {
    (void)user;
    gpio_set(CS_PORT, CS_PIN); // solta CS ao terminar
    spi_done_flag = 1;
}

// weak no driver já chama spi_g0_irq_handler(&hspi1), então não precisa implementar SPI1_IRQHandler

int main(void)
{
    rcc_profile_48mhz_hsi();
    spi_g0_config_pins_spi1_default();
    cs_init();

    spi_g0_cfg_t cfg = {
        .inst = SPI_G0_1, .mode = SPI_G0_MODE_MASTER,
        .cpol = SPI_G0_CPOL_LOW, .cpha = SPI_G0_CPHA_1EDGE,
        .bit_order = SPI_G0_MSB_FIRST,
        .baud_div  = spi_g0_pick_baud_div(48000000u, 8000000u),
        .datasize  = SPI_G0_DS_8BIT,
        .nss_hardware = 0, .nssp_pulse = 0
    };
    spi_g0_init(&hspi1, &cfg);
    spi_g0_enable(&hspi1);

    static uint8_t tx[256], rx[256];
    for (uint16_t i=0;i<sizeof(tx);++i) tx[i]=(uint8_t)i;

    spi_done_flag = 0;
    gpio_reset(CS_PORT, CS_PIN); // CS ativo

    // full-duplex: escreve tx e lê rx
    spi_g0_it_start(&hspi1, tx, rx, sizeof(tx), on_spi_done, NULL);

    // loop principal
    while (!spi_done_flag) {
        __WFI(); // espera interrupções
    }

    // rx agora contém echo do slave, se houver
    while (1) { __WFI(); }
}

//===========================DMA=============================================
#include "rcc.h"
#include "gpio.h"
#include "spi.h"

spi_g0_handle_t hspi1; // global para os IRQs fracos
#define CS_PORT GPIO_PORT_B
#define CS_PIN  6

static volatile uint8_t dma_done = 0;

static void cs_init(void) {
    gpio_pin_cfg_t cs = { .port=CS_PORT,.pin=CS_PIN,.mode=GPIO_MODE_OUTPUT,
                          .otype=GPIO_OTYPE_PP,.speed=GPIO_SPEED_HIGH,.pull=GPIO_NOPULL,.alt=0 };
    gpio_init_pin(&cs);
    gpio_set(CS_PORT, CS_PIN);
}

static void dma_cb(void *user) {
    (void)user;
    gpio_set(CS_PORT, CS_PIN); // solta CS ao terminar
    dma_done = 1;
}

int main(void)
{
    rcc_profile_48mhz_hsi();
    spi_g0_config_pins_spi1_default();
    cs_init();

    spi_g0_cfg_t cfg = {
        .inst = SPI_G0_1, .mode = SPI_G0_MODE_MASTER,
        .cpol = SPI_G0_CPOL_LOW, .cpha = SPI_G0_CPHA_1EDGE,
        .bit_order = SPI_G0_MSB_FIRST,
        .baud_div  = spi_g0_pick_baud_div(48000000u, 12000000u), // por ex. 12 MHz
        .datasize  = SPI_G0_DS_8BIT,
        .nss_hardware = 0, .nssp_pulse = 0
    };
    spi_g0_init(&hspi1, &cfg);
    spi_g0_enable(&hspi1);

    static uint8_t tx[1024], rx[1024];
    for (uint32_t i=0;i<sizeof(tx);++i) tx[i]=(uint8_t)(i ^ 0x5A);

    // IMPORTANTE: o driver já habilita NVIC dos DMA1 ch1, ch2_3 e DMAMUX OVR se existir
    dma_done = 0;
    gpio_reset(CS_PORT, CS_PIN); // CS ativo

    // Full-duplex; se quiser RX-only, passe tx=NULL (driver envia dummy)
    spi_g0_dma_start(&hspi1, tx, rx, sizeof(tx), dma_cb, NULL);

    while (!dma_done) {
        __WFI();
    }

    // rx agora contém os dados vindos do slave
    while (1) { __WFI(); }
}
#endif
