// SPDX-License-Identifier: MIT
// SysTick driver for STM32G070 (Cortex-M0+)
// Bruno-ready: 1ms default, API to reconfigure tick, callback, delay, ms counter.

#ifndef SYSTICK_G0_H
#define SYSTICK_G0_H

#include <stdint.h>
#include "stm32g070xx.h"   // garante CMSIS + SystemCoreClock

#ifdef __cplusplus
extern "C" {
#endif

typedef enum {
    SYSTICK_G0_OK = 0,
    SYSTICK_G0_ERR_INVALID = -1,
    SYSTICK_G0_ERR_RANGE = -2
} systick_g0_status_t;

/**
 * @brief Inicializa SysTick para gerar interrupção a cada (1 / tick_hz) segundo.
 *        Ex.: tick_hz = 1000 -> 1 ms.
 * @param tick_hz  frequência desejada (tipicamente 1000)
 * @param irq_prio prioridade da IRQ (0=mais alta; no G0 geralmente 0..3). Use 3 por padrão.
 */
systick_g0_status_t systick_g0_init(uint32_t tick_hz, uint32_t irq_prio);

/** Reconfigura o SysTick mantendo callback, atualizando com o SystemCoreClock atual. */
systick_g0_status_t systick_g0_reconfig(uint32_t tick_hz);

/** Atualiza usando um core clock explícito (se você não quer/ não pode usar SystemCoreClock). */
systick_g0_status_t systick_g0_reconfig_core(uint32_t tick_hz, uint32_t core_hz);

/** Inicia/para a contagem (habilita/desabilita SysTick e a IRQ). */
void systick_g0_start(void);
void systick_g0_stop(void);

/** Define um callback chamado dentro da ISR a cada tick. */
typedef void (*systick_g0_cb_t)(void *user);
void systick_g0_set_callback(systick_g0_cb_t cb, void *user);

/** Retorna o contador de milissegundos (acumula desde o init; 64-bit). */
uint32_t systick_g0_millis(void);

/** Busy wait por ms (usa o contador de ms). Opcionalmente com WFI a cada passo. */
void systick_g0_delay_ms(uint32_t ms, uint8_t use_wfi);

/** Retorna a frequência do tick atual (Hz). */
uint32_t systick_g0_get_tick_hz(void);

/** Retorna o valor de reload atual (raw). */
uint32_t systick_g0_get_reload(void);

#ifdef __cplusplus
}
#endif

#endif // SYSTICK_G0_H
