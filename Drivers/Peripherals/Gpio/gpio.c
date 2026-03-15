// SPDX-License-Identifier: MIT
#include "gpio.h"

// -------------------- util: mapeamentos e clocks --------------------
static inline GPIO_TypeDef* gpio_port_ptr(gpio_port_t port)
{
    switch ((char)port) {
        case 'A': return GPIOA;
        case 'B': return GPIOB;
        case 'C': return GPIOC;
        case 'D': return GPIOD;
        case 'F': return GPIOF;
        default:  return 0;
    }
}

static inline uint32_t gpio_port_enable_clock(gpio_port_t port)
{
    // RCC->IOPENR bits para A,B,C,D,F
    switch ((char)port) {
        case 'A': RCC->IOPENR |= RCC_IOPENR_GPIOAEN; return 1;
        case 'B': RCC->IOPENR |= RCC_IOPENR_GPIOBEN; return 1;
        case 'C': RCC->IOPENR |= RCC_IOPENR_GPIOCEN; return 1;
        case 'D': RCC->IOPENR |= RCC_IOPENR_GPIODEN; return 1;
        case 'F': RCC->IOPENR |= RCC_IOPENR_GPIOFEN; return 1;
        default:  return 0;
    }
}

// Código do porto para EXTICR (G0: 0=A,1=B,2=C,3=D,5=F)
static inline uint8_t exti_port_code(gpio_port_t port)
{
    switch ((char)port) {
        case 'A': return 0;
        case 'B': return 1;
        case 'C': return 2;
        case 'D': return 3;
        case 'F': return 5;
        default:  return 0xFF;
    }
}

// -------------------------- API de configuração --------------------------
gpio_status_t gpio_init_pin(const gpio_pin_cfg_t *cfg)
{
    if (!cfg) return GPIO_ERR_INVALID;
    if (cfg->pin > 15) return GPIO_ERR_INVALID;

    GPIO_TypeDef* gp = gpio_port_ptr(cfg->port);
    if (!gp) return GPIO_ERR_INVALID;

    // habilita clock do porto
    if (!gpio_port_enable_clock(cfg->port)) return GPIO_ERR_INVALID;

    uint32_t pin   = cfg->pin;
    uint32_t shift2 = pin * 2u;

    // MODER
    gp->MODER &= ~(0x3u << shift2);
    gp->MODER |=  ((uint32_t)cfg->mode & 0x3u) << shift2;

    // Tipo (OTYPER) — só importa para OUTPUT/AF
    if (cfg->mode == GPIO_MODE_OUTPUT || cfg->mode == GPIO_MODE_AF) {
        if (cfg->otype == GPIO_OTYPE_OD) gp->OTYPER |=  (1u << pin);
        else                             gp->OTYPER &= ~(1u << pin);
    } else {
        // em INPUT/ANALOG, deixa PP
        gp->OTYPER &= ~(1u << pin);
    }

    // Velocidade (OSPEEDR) — aplica sempre por simplicidade
    gp->OSPEEDR &= ~(0x3u << shift2);
    gp->OSPEEDR |=  ((uint32_t)cfg->speed & 0x3u) << shift2;

    // Pull (PUPDR)
    gp->PUPDR &= ~(0x3u << shift2);
    gp->PUPDR |=  ((uint32_t)cfg->pull & 0x3u) << shift2;

    // Alternate function (AFRL/AFRH) se AF
    if (cfg->mode == GPIO_MODE_AF) {
        if (pin < 8) {
            uint32_t s4 = pin * 4u;
            gp->AFR[0] &= ~(0xFu << s4);
            gp->AFR[0] |=  ((uint32_t)(cfg->alt & 0xF) << s4);
        } else {
            uint32_t s4 = (pin - 8u) * 4u;
            gp->AFR[1] &= ~(0xFu << s4);
            gp->AFR[1] |=  ((uint32_t)(cfg->alt & 0xF) << s4);
        }
    }

    return GPIO_OK;
}

// ------------------------- IO básica (BSRR/IDR) -------------------------
void gpio_write(gpio_port_t port, uint8_t pin, uint8_t level)
{
    GPIO_TypeDef* gp = gpio_port_ptr(port);
    if (!gp || pin > 15) return;
    if (level) gp->BSRR = (1u << pin);
    else       gp->BRR  = (1u << pin);       // em G0 tem BRR (ou BSRR << 16)
}

void gpio_set(gpio_port_t port, uint8_t pin)
{
    GPIO_TypeDef* gp = gpio_port_ptr(port);
    if (!gp || pin > 15) return;
    gp->BSRR = (1u << pin);
}

void gpio_reset(gpio_port_t port, uint8_t pin)
{
    GPIO_TypeDef* gp = gpio_port_ptr(port);
    if (!gp || pin > 15) return;
    gp->BRR = (1u << pin);
}

void gpio_toggle(gpio_port_t port, uint8_t pin)
{
    GPIO_TypeDef* gp = gpio_port_ptr(port);
    if (!gp || pin > 15) return;
    if (gp->ODR & (1u << pin)) gp->BRR  = (1u << pin);
    else                       gp->BSRR = (1u << pin);
}

uint8_t gpio_read(gpio_port_t port, uint8_t pin)
{
    GPIO_TypeDef* gp = gpio_port_ptr(port);
    if (!gp || pin > 15) return 0;
    return (gp->IDR & (1u << pin)) ? 1u : 0u;
}

// ------------------------------- LOCK -----------------------------------
void gpio_lock(gpio_port_t port, uint16_t pin_mask)
{
    GPIO_TypeDef* gp = gpio_port_ptr(port);
    if (!gp) return;

    // Sequência de lock (RM): LCKK write 1 -> 0 -> 1; ler LCKR para travar
    uint32_t v = (1u << 16) | pin_mask;
    gp->LCKR = v;
    gp->LCKR = pin_mask;
    gp->LCKR = v;
    (void)gp->LCKR;
    (void)gp->LCKR;
}

// ========================== INTERRUPÇÕES (EXTI) ==========================

// Tabela de callbacks por linha (0..15)
typedef struct {
    gpio_irq_cb_t cb;
    void         *user;
    gpio_port_t   port;
} gpio_irq_slot_t;

static gpio_irq_slot_t s_irq[16];


// Programa EXTICR para mapear EXTIx ao porto correto
static void exti_select_port(uint8_t line, gpio_port_t port)
{
    uint8_t code = exti_port_code(port);
    if (code == 0xFF || line > 15) return;

    volatile uint32_t *exticr = &EXTI->EXTICR[line >> 2];
    uint32_t shift = (uint32_t)(line & 0x3u) * 4u;

    *exticr &= ~(0xFu << shift);
    *exticr |=  ((uint32_t)code & 0xFu) << shift;
}

// Configura edge e máscara
static void exti_config_edge_mask(uint8_t line, gpio_irq_edge_t edge, uint8_t enable)
{
    uint32_t bit = (1u << line);

    // Edge
    if (edge & GPIO_IRQ_RISING)  EXTI->RTSR1 |=  bit; else EXTI->RTSR1 &= ~bit;
    if (edge & GPIO_IRQ_FALLING) EXTI->FTSR1 |=  bit; else EXTI->FTSR1 &= ~bit;

    // Mask
    if (enable) EXTI->IMR1 |= bit;
    else        EXTI->IMR1 &= ~bit;

    // Event mask opcional (EMR1) — não usamos aqui
}

// Limpa pending
void gpio_irq_clear_pending(uint8_t pin)
{
    if (pin > 15) return;
    uint32_t bit = (1u << pin);
    // Em G0, limpar escrevendo 1 em RPR1 (rising) e/ou FPR1 (falling)
    EXTI->RPR1 = bit;
    EXTI->FPR1 = bit;
}

// Consulta pending e retorna flags
uint32_t gpio_irq_pending(uint8_t pin)
{
    if (pin > 15) return 0;
    uint32_t bit = (1u << pin);
    uint32_t flags = 0;
    if (EXTI->RPR1 & bit) flags |= GPIO_IRQ_RISING;
    if (EXTI->FPR1 & bit) flags |= GPIO_IRQ_FALLING;
    return flags;
}

void gpio_irq_enable(uint8_t pin, uint8_t enable)
{
    if (pin > 15) return;
    uint32_t bit = (1u << pin);
    if (enable) EXTI->IMR1 |= bit;
    else        EXTI->IMR1 &= ~bit;
}

gpio_status_t gpio_attach_interrupt(gpio_port_t port, uint8_t pin,
                                    gpio_irq_edge_t edge,
                                    uint8_t nvic_priority,
                                    gpio_irq_cb_t cb, void *user)
{
    if (pin > 15 || !cb) return GPIO_ERR_INVALID;
    if (!gpio_port_ptr(port)) return GPIO_ERR_INVALID;

    // Programa roteamento do EXTIx para o porto certo
    exti_select_port(pin, port);

    // Salva callback/ctx
    s_irq[pin].cb   = cb;
    s_irq[pin].user = user;
    s_irq[pin].port = port;

    // Configura edge + habilita máscara
    exti_config_edge_mask(pin, edge, 1);

    // Habilita o IRQ correspondente
    IRQn_Type irqn;
    if      (pin <= 1)  irqn = EXTI0_1_IRQn;
    else if (pin <= 3)  irqn = EXTI2_3_IRQn;
    else                irqn = EXTI4_15_IRQn;

    NVIC_SetPriority(irqn, nvic_priority);
    NVIC_EnableIRQ(irqn);

    // Limpa pendências antigas
    gpio_irq_clear_pending(pin);
    return GPIO_OK;
}

void gpio_detach_interrupt(uint8_t pin)
{
    if (pin > 15) return;
    s_irq[pin].cb = 0;
    s_irq[pin].user = 0;
    // mascara linha
    gpio_irq_enable(pin, 0);
    // não mexe em EXTICR (mapeamento permanece)
}

// -------------------------- despache dos ISRs ---------------------------
// Helper: trata uma linha se pendente (rising/falling)
static inline void handle_line(uint8_t line)
{
    uint32_t flags = gpio_irq_pending(line);
    if (!flags) return;

    // Limpa antes de chamar o usuário (evita perda em edges rápidos)
    gpio_irq_clear_pending(line);

    gpio_irq_slot_t *slot = &s_irq[line];
    if (slot->cb) {
        slot->cb(slot->port, line, flags, slot->user);
    }
}

void EXTI0_1_IRQHandler(void)
{
    handle_line(0);
    handle_line(1);
}

void EXTI2_3_IRQHandler(void)
{
    handle_line(2);
    handle_line(3);
}

void EXTI4_15_IRQHandler(void)
{
    for (uint8_t l = 4; l <= 15; ++l) handle_line(l);
}

//================Aplicação==============================

#if 0
#include "gpio.h"
#include "rcc.h"  // usamos seu RCC para setar clock do sistema, mas o GPIO liga seu próprio clock

// callback de EXTI no botão (ex.: PA0)
static void btn_cb(gpio_port_t port, uint8_t pin, uint32_t edge, void *user)
{
    (void)user;
    // alterna um LED em PB3, por exemplo
    if (edge & GPIO_IRQ_RISING) {
        gpio_toggle(GPIO_PORT_B, 3);
    }
}

int main(void)
{
    // Sobe clock de sistema (exemplo; você escolhe o perfil)
    (void)rcc_profile_48mhz_hsi();

    // LED PB3 como saída
    gpio_pin_cfg_t led = {
        .port  = GPIO_PORT_B,
        .pin   = 3,
        .mode  = GPIO_MODE_OUTPUT,
        .otype = GPIO_OTYPE_PP,
        .speed = GPIO_SPEED_HIGH,
        .pull  = GPIO_NOPULL,
        .alt   = 0
    };
    gpio_init_pin(&led);
    gpio_reset(GPIO_PORT_B, 3);

    // Botão PA0 como input com pull-up e interrupção por borda de descida (apertou)
    gpio_pin_cfg_t btn = {
        .port  = GPIO_PORT_A,
        .pin   = 0,
        .mode  = GPIO_MODE_INPUT,
        .otype = GPIO_OTYPE_PP,
        .speed = GPIO_SPEED_LOW,
        .pull  = GPIO_PULLUP,
        .alt   = 0
    };
    gpio_init_pin(&btn);

    // Interrupção na borda de descida (FALLING), prioridade 2
    gpio_attach_interrupt(GPIO_PORT_A, 0, GPIO_IRQ_FALLING, 2, btn_cb, NULL);

    for (;;) {
        __WFI(); // espera interrupções
    }
}
#endif
