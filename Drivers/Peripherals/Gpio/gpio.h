// SPDX-License-Identifier: MIT
// GPIO driver — STM32G070RB (Cortex-M0+), bare-metal (CMSIS only).
// Requer: stm32g0xx.h, stm32g070xx.h

#ifndef GPIO_G0_H
#define GPIO_G0_H

#include <stdint.h>
#include "stm32g0xx.h"

#ifdef __cplusplus
extern "C" {
#endif

// -------------------- Tipos e enums de configuração --------------------
typedef enum {
    GPIO_OK = 0,
    GPIO_ERR_INVALID = -1
} gpio_status_t;

typedef enum {
    GPIO_PORT_A = 'A',
    GPIO_PORT_B = 'B',
    GPIO_PORT_C = 'C',
    GPIO_PORT_D = 'D',
    GPIO_PORT_F = 'F'
} gpio_port_t;

typedef enum {
    GPIO_MODE_INPUT  = 0x0, // MODER=00
    GPIO_MODE_OUTPUT = 0x1, // MODER=01
    GPIO_MODE_AF     = 0x2, // MODER=10
    GPIO_MODE_ANALOG = 0x3  // MODER=11
} gpio_mode_t;

typedef enum {
    GPIO_OTYPE_PP = 0,  // Push-pull
    GPIO_OTYPE_OD = 1   // Open-drain
} gpio_otype_t;

typedef enum {
    GPIO_SPEED_LOW       = 0x0,
    GPIO_SPEED_MEDIUM    = 0x1,
    GPIO_SPEED_HIGH      = 0x2,
    GPIO_SPEED_VERY_HIGH = 0x3
} gpio_speed_t;

typedef enum {
    GPIO_NOPULL = 0x0,
    GPIO_PULLUP = 0x1,
    GPIO_PULLDOWN = 0x2
} gpio_pull_t;

typedef struct {
    gpio_port_t   port;     // 'A','B','C','D','F'
    uint8_t       pin;      // 0..15
    gpio_mode_t   mode;     // input/output/af/analog
    gpio_otype_t  otype;    // PP/OD
    gpio_speed_t  speed;    // low..very high
    gpio_pull_t   pull;     // up/down/none
    uint8_t       alt;      // alternate function 0..15 (se mode=AF)
} gpio_pin_cfg_t;

// ----------------------------- API básica ------------------------------
gpio_status_t gpio_init_pin(const gpio_pin_cfg_t *cfg);
void          gpio_write(gpio_port_t port, uint8_t pin, uint8_t level);   // 0/1
void          gpio_set(gpio_port_t port, uint8_t pin);
void          gpio_reset(gpio_port_t port, uint8_t pin);
void          gpio_toggle(gpio_port_t port, uint8_t pin);
uint8_t       gpio_read(gpio_port_t port, uint8_t pin);                   // 0/1
void          gpio_lock(gpio_port_t port, uint16_t pin_mask);             // trava config (LOCK)

// ----------------------------- Interrupção ------------------------------
typedef enum {
    GPIO_IRQ_NONE    = 0x0,
    GPIO_IRQ_RISING  = 0x1,
    GPIO_IRQ_FALLING = 0x2,
    GPIO_IRQ_BOTH    = GPIO_IRQ_RISING | GPIO_IRQ_FALLING
} gpio_irq_edge_t;

typedef void (*gpio_irq_cb_t)(gpio_port_t port, uint8_t pin, uint32_t edge_flags, void *user);

// Anexa callback para EXTI em um pino (0..15). Seta edge e prioridade NVIC.
// O driver liga clock do SYSCFG e programa EXTICR automaticamente.
gpio_status_t gpio_attach_interrupt(gpio_port_t port, uint8_t pin,
                                    gpio_irq_edge_t edge,
                                    uint8_t nvic_priority,
                                    gpio_irq_cb_t cb, void *user);

// Remove callback/mascara a linha (não desfaz EXTICR)
void          gpio_detach_interrupt(uint8_t pin);

// Habilita/Desabilita máscara de interrupção no EXTI (IMR1)
void          gpio_irq_enable(uint8_t pin, uint8_t enable);

// Limpa pending (rising/falling) da linha
void          gpio_irq_clear_pending(uint8_t pin);

// Consulta pending (retorna flags RISING/FALLING ativos)
uint32_t      gpio_irq_pending(uint8_t pin);

#ifdef __cplusplus
}
#endif

#endif // GPIO_G0_H
