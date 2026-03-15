// SPDX-License-Identifier: MIT
// RCC driver — STM32G070RB (Cortex-M0+), bare-metal (CMSIS only).
// Requer: stm32g0xx.h, stm32g070xx.h, system_stm32g0xx.h

#ifndef RCC_G0_H
#define RCC_G0_H

#include <stdint.h>
#include "stm32g0xx.h"

#ifdef __cplusplus
extern "C" {
#endif

// ---------------------------- Status -----------------------------
typedef enum {
    RCC_OK = 0,
    RCC_ERR_TIMEOUT = -1,
    RCC_ERR_INVALID = -2
} rcc_status_t;

// ------------------------- SYSCLK source -------------------------
typedef enum {
    RCC_SYSCLK_SRC_HSI16 = 0,
    RCC_SYSCLK_SRC_HSE,
    RCC_SYSCLK_SRC_PLL
} rcc_sysclk_src_t;

// ----------------------- Bus prescalers --------------------------
typedef enum { RCC_AHB_DIV1=0, RCC_AHB_DIV2, RCC_AHB_DIV4, RCC_AHB_DIV8,
               RCC_AHB_DIV16, RCC_AHB_DIV64, RCC_AHB_DIV128, RCC_AHB_DIV256, RCC_AHB_DIV512 } rcc_ahb_div_t;

typedef enum { RCC_APB_DIV1=0, RCC_APB_DIV2, RCC_APB_DIV4, RCC_APB_DIV8, RCC_APB_DIV16 } rcc_apb_div_t;

// -------------------------- PLL config ---------------------------
// G0: src (HSI16/HSE), M ∈ [1..8], N ∈ [8..86], R ∈ {2,4,6,8}
typedef struct {
    uint8_t  src_hse;  // 0: HSI16, 1: HSE
    uint32_t hse_hz;   // necessário se src_hse=1
    uint8_t  m;        // 1..8
    uint8_t  n;        // 8..86
    uint8_t  r;        // 2,4,6,8
} rcc_pll_cfg_t;

// ---------------------- Resulting clocks -------------------------
typedef struct {
    uint32_t sysclk_hz;
    uint32_t hclk_hz;    // AHB
    uint32_t pclk_hz;    // APB
    uint32_t timclk_hz;  // APB*2 quando PPRE != 1
} rcc_clocks_t;

// ------------------------ Core primitives ------------------------
void         rcc_enable_hsi16(void);
rcc_status_t rcc_enable_hse(uint32_t hse_hz, uint32_t timeout_us);
rcc_status_t rcc_enable_pll(const rcc_pll_cfg_t *cfg, uint32_t timeout_us);
rcc_status_t rcc_switch_sysclk(rcc_sysclk_src_t src, uint32_t timeout_us);

void         rcc_set_ahb_prescaler(rcc_ahb_div_t div);
void         rcc_set_apb_prescaler(rcc_apb_div_t div);
void         rcc_setup_flash_latency(uint32_t sysclk_hz);
void         rcc_compute_clocks(rcc_clocks_t *out);

// ------------------------- LSE / LSI / RTC -----------------------
rcc_status_t rcc_enable_lse(uint32_t timeout_ms); // exige backup write enable
void         rcc_enable_lsi(void);
void         rcc_backup_domain_write_enable(uint8_t en);

// -------------------- Ready-made clock profiles ------------------
// Observação: STM32G070 tem SYSCLK máx. = 64 MHz.
rcc_status_t rcc_profile_48mhz_hsi(void);       // HSI16 -> PLL -> 48 MHz
rcc_status_t rcc_profile_48mhz_hse12(void);     // HSE=12 MHz -> PLL -> 48 MHz
rcc_status_t rcc_profile_64mhz_hse12(void);     // HSE=12 MHz -> PLL -> 64 MHz
void rcc_refresh_SystemCoreClock(void);
#ifdef __cplusplus
}
#endif

#endif // RCC_G0_H
