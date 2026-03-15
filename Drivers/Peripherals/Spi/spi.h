// SPDX-License-Identifier: MIT
// STM32G070RB SPI driver (bare-metal CMSIS) — pronto para uso real.
// Liga RCC de DMA/DMAMUX sozinho, configura DMAMUX, fornece IRQs fracos.

// ======== Sobrescritas opcionais (antes de incluir este header) ========
// #define SPI_G0_OVRD_SPI1_TX_REQ   17
// #define SPI_G0_OVRD_SPI1_RX_REQ   16
// #define SPI_G0_OVRD_SPI2_TX_REQ   19
// #define SPI_G0_OVRD_SPI2_RX_REQ   18
// #define SPI_G0_SPI1_TX_DMAX_CHIDX 2
// #define SPI_G0_SPI1_RX_DMAX_CHIDX 3
// #define SPI_G0_SPI2_TX_DMAX_CHIDX 1
// #define SPI_G0_SPI2_RX_DMAX_CHIDX 2

#ifndef SPI_G0_H
#define SPI_G0_H

#include <stdint.h>
#include <stddef.h>
#include "stm32g0xx.h"

#ifdef __cplusplus
extern "C" {
#endif

// -------------------- Defaults específicos do G070RB --------------------
#ifndef SPI_G0_REQ_SPI1_RX
#define SPI_G0_REQ_SPI1_RX 16u
#endif
#ifndef SPI_G0_REQ_SPI1_TX
#define SPI_G0_REQ_SPI1_TX 17u
#endif
#ifndef SPI_G0_REQ_SPI2_RX
#define SPI_G0_REQ_SPI2_RX 18u
#endif
#ifndef SPI_G0_REQ_SPI2_TX
#define SPI_G0_REQ_SPI2_TX 19u
#endif

// canais DMA padrão (DMA1)
#ifndef SPI_G0_SPI1_TX_CHIDX
#define SPI_G0_SPI1_TX_CHIDX 2u
#endif
#ifndef SPI_G0_SPI1_RX_CHIDX
#define SPI_G0_SPI1_RX_CHIDX 3u
#endif
#ifndef SPI_G0_SPI2_TX_CHIDX
#define SPI_G0_SPI2_TX_CHIDX 1u
#endif
#ifndef SPI_G0_SPI2_RX_CHIDX
#define SPI_G0_SPI2_RX_CHIDX 2u
#endif

typedef enum {
    SPI_G0_OK = 0,
    SPI_G0_ERR_INVALID = -1,
    SPI_G0_ERR_TIMEOUT = -2,
    SPI_G0_ERR_BUSY    = -3,
    SPI_G0_ERR_DMA     = -4
} spi_g0_status_t;

typedef enum { SPI_G0_1 = 1, SPI_G0_2 = 2 } spi_g0_inst_t;

typedef enum { SPI_G0_MODE_SLAVE = 0, SPI_G0_MODE_MASTER = 1 } spi_g0_mode_t;
typedef enum { SPI_G0_CPOL_LOW = 0,  SPI_G0_CPOL_HIGH = 1 } spi_g0_cpol_t;
typedef enum { SPI_G0_CPHA_1EDGE = 0, SPI_G0_CPHA_2EDGE = 1 } spi_g0_cpha_t;
typedef enum { SPI_G0_MSB_FIRST = 0, SPI_G0_LSB_FIRST = 1 } spi_g0_bitorder_t;

typedef enum { // fPCLK / div
    SPI_G0_BRDIV_2=0, SPI_G0_BRDIV_4, SPI_G0_BRDIV_8, SPI_G0_BRDIV_16,
    SPI_G0_BRDIV_32,  SPI_G0_BRDIV_64, SPI_G0_BRDIV_128, SPI_G0_BRDIV_256
} spi_g0_baud_div_t;

typedef enum { SPI_G0_DS_8BIT=8, SPI_G0_DS_16BIT=16 } spi_g0_datasize_t;

// ----------------------------- Config ------------------------------
typedef struct {
    spi_g0_inst_t     inst;         // SPI_G0_1 ou SPI_G0_2
    spi_g0_mode_t     mode;         // master/slave
    spi_g0_cpol_t     cpol;
    spi_g0_cpha_t     cpha;
    spi_g0_bitorder_t bit_order;    // MSB/LSB
    spi_g0_baud_div_t baud_div;     // só master
    spi_g0_datasize_t datasize;     // 8 ou 16
    uint8_t           nss_hardware; // 0: software NSS, 1: hardware NSS
    uint8_t           nssp_pulse;   // master only, se suportado
} spi_g0_cfg_t;

// ----------------------------- Handle ------------------------------
typedef void (*spi_g0_xfer_cplt_cb_t)(void *user);

typedef struct {
    spi_g0_cfg_t cfg;
    SPI_TypeDef *spi;
    IRQn_Type    irqn;

    // IT (não-DMA)
    const void *tx; void *rx;
    size_t len, tx_idx, rx_idx;
    spi_g0_xfer_cplt_cb_t cb;
    void *cb_user;

    // DMA
    uint8_t dma_tx_idx; // canal DMA1 index 1..7
    uint8_t dma_rx_idx;
    uint8_t dma_tx_req; // DMAMUX request id
    uint8_t dma_rx_req;

    volatile uint8_t dma_tx_done;
    volatile uint8_t dma_rx_done;
    volatile uint8_t dma_error;
} spi_g0_handle_t;

// ----------------------------- API base ----------------------------
spi_g0_status_t spi_g0_init(spi_g0_handle_t *h, const spi_g0_cfg_t *cfg);
void            spi_g0_enable(spi_g0_handle_t *h);
void            spi_g0_disable(spi_g0_handle_t *h);
uint8_t         spi_g0_is_busy(spi_g0_handle_t *h);

// util: escolher baud automaticamente
spi_g0_baud_div_t spi_g0_pick_baud_div(uint32_t pclk_hz, uint32_t freq_target_hz);

// util: configura pinos padrão do SPI1 (PA5/PA6/PA7 AF0)
void            spi_g0_config_pins_spi1_default(void);

// ----------------------------- Polling -----------------------------
spi_g0_status_t spi_g0_tx  (spi_g0_handle_t *h, const void *tx, size_t len, uint32_t timeout_us);
spi_g0_status_t spi_g0_rx  (spi_g0_handle_t *h, void *rx, size_t len, uint32_t timeout_us);
spi_g0_status_t spi_g0_txrx(spi_g0_handle_t *h, const void *tx, void *rx, size_t len, uint32_t timeout_us);

// ---------------------- Interrupção (não-DMA) ---------------------
spi_g0_status_t spi_g0_it_start(spi_g0_handle_t *h, const void *tx, void *rx, size_t len,
                                spi_g0_xfer_cplt_cb_t cb, void *user);
void            spi_g0_irq_handler(spi_g0_handle_t *h); // chamado pelo ISR

// ------------------------------ DMA --------------------------------
// start DMA (liga clocks de DMA/DMAMUX, seta canais/requests/IRQs, tudo pronto)
spi_g0_status_t spi_g0_dma_start(spi_g0_handle_t *h, const void *tx, void *rx, size_t len,
                                 spi_g0_xfer_cplt_cb_t cb, void *user);
void            spi_g0_dma_stop(spi_g0_handle_t *h);

// IRQs prontos (você não precisa implementar nada se não quiser):
void DMA1_Channel1_IRQHandler(void);
void DMA1_Channel2_3_IRQHandler(void);
void DMA1_Ch4_7_DMAMUX1_OVR_IRQHandler(void);
void SPI1_IRQHandler(void);
void SPI2_IRQHandler(void);

extern spi_g0_handle_t hspi1;
extern spi_g0_handle_t hspi2;

#ifdef __cplusplus
}
#endif
#endif // SPI_G0_H
