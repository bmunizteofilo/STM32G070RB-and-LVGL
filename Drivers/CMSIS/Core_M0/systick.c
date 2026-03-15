// SPDX-License-Identifier: MIT
#include "systick.h"
#include "lvgl.h"

#ifndef SYSTICK_MAX_RELOAD
#define SYSTICK_MAX_RELOAD (0xFFFFFFu) // 24 bits
#endif

static volatile uint64_t s_ms = 0;         // contador de milissegundos
static volatile uint32_t s_tick_hz = 1000; // padrão 1kHz
static systick_g0_cb_t   s_cb = 0;
static void             *s_cb_user = 0;

/* Calcula e programa o SysTick para 'tick_hz' com base em 'core_hz'. */
static systick_g0_status_t program_systick(uint32_t tick_hz, uint32_t core_hz)
{
    if (tick_hz == 0 || core_hz == 0) return SYSTICK_G0_ERR_INVALID;

    // RELOAD = core_hz / tick_hz - 1  (conta de 0 até RELOAD)
    uint32_t reload = core_hz / tick_hz;
    if (reload == 0) reload = 1; // clamp para pelo menos 1
    reload -= 1u;

    if (reload > SYSTICK_MAX_RELOAD) {
        // muito baixo tick_hz para esse core_hz: estoura o limite de 24 bits
        return SYSTICK_G0_ERR_RANGE;
    }

    // Desliga para reprogramar com segurança
    SysTick->CTRL = 0;
    SysTick->LOAD = reload;
    SysTick->VAL  = 0;

    // Fonte de clock = core clock (CLKSOURCE=1), habilita IRQ (TICKINT), não starta ainda
    SysTick->CTRL = SysTick_CTRL_CLKSOURCE_Msk | SysTick_CTRL_TICKINT_Msk;

    s_tick_hz = tick_hz;
    return SYSTICK_G0_OK;
}

systick_g0_status_t systick_g0_init(uint32_t tick_hz, uint32_t irq_prio)
{
    // Programação inicial com SystemCoreClock
    systick_g0_status_t st = program_systick(tick_hz, SystemCoreClock);
    if (st != SYSTICK_G0_OK) return st;

    // Prioridade e habilitação da IRQ
    NVIC_SetPriority(SysTick_IRQn, (uint32_t)(irq_prio & 0xFFu));
    NVIC_ClearPendingIRQ(SysTick_IRQn);
    NVIC_EnableIRQ(SysTick_IRQn);

    // Zera contador e inicia
    s_ms = 0;
    SysTick->CTRL |= SysTick_CTRL_ENABLE_Msk;
    return SYSTICK_G0_OK;
}

systick_g0_status_t systick_g0_reconfig(uint32_t tick_hz)
{
    systick_g0_status_t st = program_systick(tick_hz, SystemCoreClock);
    if (st != SYSTICK_G0_OK) return st;

    // mantém a IRQ habilitada, só garante ENABLE
    SysTick->CTRL |= SysTick_CTRL_ENABLE_Msk;
    return SYSTICK_G0_OK;
}

systick_g0_status_t systick_g0_reconfig_core(uint32_t tick_hz, uint32_t core_hz)
{
    systick_g0_status_t st = program_systick(tick_hz, core_hz);
    if (st != SYSTICK_G0_OK) return st;
    SysTick->CTRL |= SysTick_CTRL_ENABLE_Msk;
    return SYSTICK_G0_OK;
}

void systick_g0_start(void)
{
    SysTick->VAL = 0;
    SysTick->CTRL |= SysTick_CTRL_ENABLE_Msk | SysTick_CTRL_TICKINT_Msk;
}

void systick_g0_stop(void)
{
    SysTick->CTRL &= ~(SysTick_CTRL_ENABLE_Msk);
}

void systick_g0_set_callback(systick_g0_cb_t cb, void *user)
{
    s_cb = cb;
    s_cb_user = user;
}

uint32_t systick_g0_millis(void)
{
    // leitura atômica simples: como s_ms é 64-bit e IRQ pode incrementar no meio,
    // faz dupla leitura; para 1ms, a chance de rasgo é mínima, mas vamos na boa prática.
    uint64_t a, b;
    do {
        a = s_ms;
        b = s_ms;
    } while (a != b);
    return (uint32_t)a;
}

void systick_g0_delay_ms(uint32_t ms, uint8_t use_wfi)
{
    uint64_t start = systick_g0_millis();
    while ((systick_g0_millis() - start) < (uint64_t)ms) {
        if (use_wfi) { __WFI(); }
    }
}

uint32_t systick_g0_get_tick_hz(void)   { return s_tick_hz; }
uint32_t systick_g0_get_reload(void)    { return SysTick->LOAD; }

/* ----------- IRQ Handler ----------- */
void SysTick_Handler(void)
{
    // O flag COUNTFLAG é clear-on-read do CTRL, mas a leitura implícita pela CPU
    // já ocorreu; de qualquer forma, não precisamos ler CTRL aqui.
    s_ms++;

    if (s_cb) {
        s_cb(s_cb_user); // callback leve (não bloqueie aqui)
    }

    lv_tick_inc(1);
}
