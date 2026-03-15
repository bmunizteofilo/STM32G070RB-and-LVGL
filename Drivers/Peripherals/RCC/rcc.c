// SPDX-License-Identifier: MIT
#include "rcc.h"

#ifndef RCC_TIMEOUT_US
#define RCC_TIMEOUT_US 20000u
#endif

// --- valores portáveis para SW/SWS=PLL (família G0 não traz SW_PLL prontos)
#ifndef RCC_CFGR_SW_PLL
#define RCC_CFGR_SW_PLL   (2u << RCC_CFGR_SW_Pos)
#endif
#ifndef RCC_CFGR_SWS_PLL
#define RCC_CFGR_SWS_PLL  (2u << RCC_CFGR_SWS_Pos)
#endif

#ifndef TIMEOUT
#define TIMEOUT 1000000u
#endif

// ---------------------- módulo: estado interno -------------------
static uint32_t g_hse_hz = 0;          // último HSE configurado (se houver)
static rcc_pll_cfg_t g_pll_last = {0}; // última PLL programada
static rcc_sysclk_src_t g_sys_src = RCC_SYSCLK_SRC_HSI16;

static inline void delay_cycles(volatile uint32_t n) { while (n--) __NOP(); }

static rcc_status_t wait_flag(volatile uint32_t *reg, uint32_t mask, uint8_t set, uint32_t timeout_us)
{
    // Busy-wait simples; fator de conversão conservador (depende do clock corrente)
    uint32_t loops = timeout_us * 24u;
    while (loops--) {
        if (((*reg & mask) != 0) == set) return RCC_OK;
        __NOP();
    }
    return RCC_ERR_TIMEOUT;
}

// -------------------------- HSI / HSE ----------------------------
void rcc_enable_hsi16(void)
{
    RCC->CR |= RCC_CR_HSION;
    (void)wait_flag(&RCC->CR, RCC_CR_HSIRDY, 1, RCC_TIMEOUT_US);
}

rcc_status_t rcc_enable_hse(uint32_t hse_hz, uint32_t timeout_us)
{
    g_hse_hz = hse_hz;
    RCC->CR |= RCC_CR_HSEON;
    return wait_flag(&RCC->CR, RCC_CR_HSERDY, 1, timeout_us);
}

// ----------------------------- PLL -------------------------------
rcc_status_t rcc_enable_pll(const rcc_pll_cfg_t *cfg, uint32_t timeout_us)
{
    if (!cfg) return RCC_ERR_INVALID;

    // Desliga PLL se ativa
    if (RCC->CR & RCC_CR_PLLON) {
        RCC->CR &= ~RCC_CR_PLLON;
        rcc_status_t st = wait_flag(&RCC->CR, RCC_CR_PLLRDY, 0, timeout_us);
        if (st != RCC_OK) return st;
    }

    // Seleção de fonte
    uint32_t src = cfg->src_hse ? RCC_PLLCFGR_PLLSRC_HSE : RCC_PLLCFGR_PLLSRC_HSI;

    // Codificações (ver RM0454 - G0)
    uint32_t m = cfg->m;
    uint32_t n = cfg->n;
    uint32_t r = cfg->r;
    if (m < 1 || m > 8) return RCC_ERR_INVALID;
    if (n < 8 || n > 86) return RCC_ERR_INVALID;
    uint32_t r_enc;
    switch (r) { case 2: r_enc=0; break; case 4: r_enc=1; break; case 6: r_enc=2; break; case 8: r_enc=3; break; default: return RCC_ERR_INVALID; }

    uint32_t pllm = (uint32_t)(m - 1) << RCC_PLLCFGR_PLLM_Pos;
    uint32_t plln = ((uint32_t)n) << RCC_PLLCFGR_PLLN_Pos;

    RCC->PLLCFGR = src | pllm | plln |
                   (r_enc << RCC_PLLCFGR_PLLR_Pos) |
                   RCC_PLLCFGR_PLLREN; // habilita saída R (SYSCLK)

    // Liga PLL
    RCC->CR |= RCC_CR_PLLON;
    rcc_status_t st = wait_flag(&RCC->CR, RCC_CR_PLLRDY, 1, timeout_us);
    if (st == RCC_OK) g_pll_last = *cfg;
    return st;
}

// ----------------------- Sysclk + prescalers ---------------------
rcc_status_t rcc_switch_sysclk(rcc_sysclk_src_t src, uint32_t timeout_us)
{
    uint32_t sw;
    switch (src) {
        case RCC_SYSCLK_SRC_HSI16: sw = 0x0; break;
        case RCC_SYSCLK_SRC_HSE:   sw = 0x1; break;
        case RCC_SYSCLK_SRC_PLL:   sw = 0x2; break;
        default: return RCC_ERR_INVALID;
    }
    RCC->CFGR = (RCC->CFGR & ~RCC_CFGR_SW) | (sw << RCC_CFGR_SW_Pos);

    // espera SWS == sw
    uint32_t expect = sw << RCC_CFGR_SWS_Pos;
    rcc_status_t st = wait_flag(&RCC->CFGR, (0x3u << RCC_CFGR_SWS_Pos), 1, timeout_us);
    if (st != RCC_OK) return st;
    if ((RCC->CFGR & (0x3u << RCC_CFGR_SWS_Pos)) != expect) return RCC_ERR_TIMEOUT;

    g_sys_src = src;
    return RCC_OK;
}

void rcc_set_ahb_prescaler(rcc_ahb_div_t div)
{
    static const uint32_t map[] = {
        0x0, 0x8, 0x9, 0xA, 0xB, 0xC, 0xD, 0xE, 0xF
    };
    RCC->CFGR = (RCC->CFGR & ~RCC_CFGR_HPRE) | (map[div] << RCC_CFGR_HPRE_Pos);
}

void rcc_set_apb_prescaler(rcc_apb_div_t div)
{
    static const uint32_t map[] = {
        0x0, 0x4, 0x5, 0x6, 0x7
    };
    RCC->CFGR = (RCC->CFGR & ~RCC_CFGR_PPRE) | (map[div] << RCC_CFGR_PPRE_Pos);
}

void rcc_setup_flash_latency(uint32_t sysclk_hz)
{
    // VOS Range 1 assumido; guideline típica G0:
    // 0WS até 24 MHz, 1WS até 48 MHz, 2WS até 64 MHz
    uint32_t ws = 0;
    if (sysclk_hz > 48000000u) ws = 2;
    else if (sysclk_hz > 24000000u) ws = 1;

    FLASH->ACR = (FLASH->ACR & ~FLASH_ACR_LATENCY) | ws;
    (void)FLASH->ACR;
}

// ------------------------ LSE / LSI / RTC ------------------------
rcc_status_t rcc_enable_lse(uint32_t timeout_ms)
{
    // Requer DBP=1
    RCC->BDCR &= ~RCC_BDCR_LSEBYP;
    RCC->BDCR |=  RCC_BDCR_LSEON;

    uint32_t loops = timeout_ms * 3000u;
    while (loops--) {
        if (RCC->BDCR & RCC_BDCR_LSERDY) return RCC_OK;
        __NOP();
    }
    return RCC_ERR_TIMEOUT;
}

void rcc_enable_lsi(void)
{
    RCC->CSR |= RCC_CSR_LSION;
    (void)wait_flag(&RCC->CSR, RCC_CSR_LSIRDY, 1, 2000);
}

void rcc_backup_domain_write_enable(uint8_t en)
{
    // habilita clock de PWR e alterna DBP
    RCC->APBENR1 |= RCC_APBENR1_PWREN;
    // Range1 para altas frequências
    PWR->CR1 &= ~PWR_CR1_VOS;
    PWR->CR1 |=  PWR_CR1_VOS_0; // Range1
    if (en) PWR->CR1 |=  PWR_CR1_DBP;
    else    PWR->CR1 &= ~PWR_CR1_DBP;
}

// -------------------- Cálculo de frequências ---------------------
void rcc_compute_clocks(rcc_clocks_t *out)
{
    if (!out) return;

    // SYSCLK
    uint32_t sysclk = 16000000u; // default HSI16

    uint32_t sws = (RCC->CFGR >> RCC_CFGR_SWS_Pos) & 0x3u;
    if (sws == 0x0) {
        sysclk = 16000000u; // HSI16
    } else if (sws == 0x1) {
        sysclk = (g_hse_hz != 0) ? g_hse_hz : 8000000u; // fallback se usuário não informou
    } else if (sws == 0x2) {
        // PLL R = (src / M) * N / R
        uint32_t fin = (g_pll_last.src_hse ? (g_pll_last.hse_hz ? g_pll_last.hse_hz : g_hse_hz) : 16000000u);
        uint32_t vco_in = fin / (g_pll_last.m ? g_pll_last.m : 1);
        uint32_t vco    = vco_in * (g_pll_last.n ? g_pll_last.n : 8);
        uint32_t r      = (g_pll_last.r ? g_pll_last.r : 2);
        sysclk = vco / r;
    }

    // AHB
    static const uint16_t ahb_tbl[16] = {1,1,1,1,1,1,1,1, 2,4,8,16,64,128,256,512};
    uint32_t hpre = (RCC->CFGR >> RCC_CFGR_HPRE_Pos) & 0xFu;
    uint32_t hclk = sysclk / ahb_tbl[hpre];

    // APB
    static const uint8_t apb_tbl[8] = {1,1,1,1,2,4,8,16};
    uint32_t ppre = (RCC->CFGR >> RCC_CFGR_PPRE_Pos) & 0x7u;
    uint32_t pclk = hclk / apb_tbl[ppre];

    out->sysclk_hz = sysclk;
    out->hclk_hz   = hclk;
    out->pclk_hz   = pclk;
    out->timclk_hz = (ppre < 4) ? pclk : pclk * 2u; // timer x2 quando PPRE != 1
}

// -------------------- Perfis de clock prontos --------------------
static void finish_bus_prescalers_and_flash(uint32_t sysclk)
{
    rcc_set_ahb_prescaler(RCC_AHB_DIV1);
    rcc_set_apb_prescaler(RCC_APB_DIV1);
    rcc_setup_flash_latency(sysclk);
}

// ws = 0 (0 WS) ou 1 (1 WS) para 48 MHz
static inline void flash_set_latency_ws(uint32_t ws)
{
    // preserva bits (PRFTEN/others) e troca só LATENCY
    uint32_t acr = FLASH->ACR;
    acr &= ~FLASH_ACR_LATENCY;              // zera LATENCY
    acr |= (ws ? FLASH_ACR_LATENCY : 0u);   // seta WS desejado (0 ou 1)
    FLASH->ACR = acr;

    // aguarda refletir (algumas famílias exigem)
    while (((FLASH->ACR & FLASH_ACR_LATENCY) ? 1u : 0u) != (ws ? 1u : 0u)) {
        /* wait */
    }

    // barreiras de sincronização para garantir que
    // próximas instruções vejam a nova latência
    __DSB();
    __ISB();
}

// opcional: habilitar prefetch sem mexer na latência
static inline void flash_enable_prefetch(void)
{
    FLASH->ACR |= FLASH_ACR_PRFTEN;
    (void)FLASH->ACR;
}

rcc_status_t rcc_profile_48mhz_hsi(void)
{
    rcc_enable_hsi16();

    // *** AUMENTE a latência ANTES de subir a frequência ***
    flash_set_latency_ws(1);        // 1 WS para 48 MHz
    //flash_enable_prefetch();        // opcional, ajuda performance

    // configura PLL (HSI16 /2 *12 /2 = 48 MHz) com PLLREN=1
    rcc_pll_cfg_t pll = { .src_hse=0, .hse_hz=0, .m=2, .n=12, .r=2 };
    rcc_status_t st = rcc_enable_pll(&pll, RCC_TIMEOUT_US);
    if (st != RCC_OK) return st;

    finish_bus_prescalers_and_flash(48000000u); // aqui NÃO reduza WS
    st = rcc_switch_sysclk(RCC_SYSCLK_SRC_PLL, RCC_TIMEOUT_US);
    if (st != RCC_OK) return st;

    rcc_refresh_SystemCoreClock();        // agora a ST calcula 48 MHz
    return RCC_OK;
}

static uint32_t rcc_calc_sysclk_hz(void)
{
    // Fonte do SYSCLK
    uint32_t sws = (RCC->CFGR & RCC_CFGR_SWS) >> RCC_CFGR_SWS_Pos;
    uint32_t sysclk;

    if (sws == 0) {                          // HSI16
        sysclk = 16000000u;
    } else if (sws == 1) {                   // HSE
        sysclk = 8000000UL;
    } else if (sws == 2) {                   // PLL (R)
        uint32_t pllsrc = (RCC->PLLCFGR & RCC_PLLCFGR_PLLSRC);
        uint32_t src = (pllsrc == RCC_PLLCFGR_PLLSRC_HSI) ? 16000000u : 8000000UL;

        uint32_t m  = ((RCC->PLLCFGR >> RCC_PLLCFGR_PLLM_Pos) & 0x7u) + 1u;
        uint32_t n  = ((RCC->PLLCFGR >> RCC_PLLCFGR_PLLN_Pos) & 0x7Fu);   // 8..86
        uint32_t rc = ((RCC->PLLCFGR >> RCC_PLLCFGR_PLLR_Pos) & 0x3u);
        uint32_t r  = (rc==0)?2u : (rc==1)?4u : (rc==2)?6u : 8u;

        // Precaução: só usa PLLR se PLLREN=1
        if ((RCC->PLLCFGR & RCC_PLLCFGR_PLLREN) == 0) {
            sysclk = 16000000u; // fallback seguro
        } else {
            uint32_t vcoin = src / m;
            uint32_t vco   = vcoin * n;
            sysclk = vco / r;
        }
    } else {
        sysclk = 16000000u; // MSI não existe no G0; fallback
    }

    // AHB prescaler
    static const uint16_t ahb_tbl[16] = {
        1,1,1,1, 1,1,1,1, 2,4,8,16, 64,128,256,512
    };
    uint32_t hpre = (RCC->CFGR & RCC_CFGR_HPRE) >> RCC_CFGR_HPRE_Pos;
    uint32_t hclk = sysclk / ahb_tbl[hpre];

    return hclk;
}

void rcc_refresh_SystemCoreClock(void)
{
    extern uint32_t SystemCoreClock;
    SystemCoreClock = rcc_calc_sysclk_hz();
}


rcc_status_t rcc_profile_48mhz_hse12(void)
{
    // HSE=12 MHz -> M=3 (4 MHz), N=24 (96 MHz), R=2 => 48 MHz
    rcc_status_t st = rcc_enable_hse(12000000u, RCC_TIMEOUT_US);
    if (st != RCC_OK) return st;

    rcc_pll_cfg_t pll = { .src_hse=1, .hse_hz=12000000u, .m=3, .n=24, .r=2 };
    st = rcc_enable_pll(&pll, RCC_TIMEOUT_US);
    if (st != RCC_OK) return st;

    finish_bus_prescalers_and_flash(48000000u);
    // Clock Security opcional ao usar HSE
    RCC->CR |= RCC_CR_CSSON;

    return rcc_switch_sysclk(RCC_SYSCLK_SRC_PLL, RCC_TIMEOUT_US);
}

rcc_status_t rcc_profile_64mhz_hse12(void)
{
    // Máximo do G070 = 64 MHz
    // HSE=12 MHz -> M=3 (4 MHz), N=32 (128 MHz), R=2 => 64 MHz
    rcc_status_t st = rcc_enable_hse(12000000u, RCC_TIMEOUT_US);
    if (st != RCC_OK) return st;

    rcc_pll_cfg_t pll = { .src_hse=1, .hse_hz=12000000u, .m=3, .n=32, .r=2 };
    st = rcc_enable_pll(&pll, RCC_TIMEOUT_US);
    if (st != RCC_OK) return st;

    finish_bus_prescalers_and_flash(64000000u);
    RCC->CR |= RCC_CR_CSSON;

    return rcc_switch_sysclk(RCC_SYSCLK_SRC_PLL, RCC_TIMEOUT_US);
}
