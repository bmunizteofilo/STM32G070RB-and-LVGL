// SPDX-License-Identifier: MIT
#include <stdint.h>
#include <stddef.h>
#include <stdbool.h>
#include "st7789v.h"
#include "systick.h"
// =================== Comandos ST7789 ===================
#define CMD_SWRESET   0x01
#define CMD_SLPOUT    0x11
#define CMD_INVOFF    0x20
#define CMD_INVON     0x21
#define CMD_GAMSET    0x26
#define CMD_DISPOFF   0x28
#define CMD_DISPON    0x29
#define CMD_CASET     0x2A
#define CMD_RASET     0x2B
#define CMD_RAMWR     0x2C
#define CMD_MADCTL    0x36
#define CMD_PIXFMT    0x3A
#define CMD_PORCTRL   0xB2
#define CMD_GCTRL     0xB7
#define CMD_VCOMS     0xBB
#define CMD_LCMCTRL   0xC0
#define CMD_VDVVRHEN  0xC2
#define CMD_VRHS      0xC3
#define CMD_VDVS      0xC4
#define CMD_FRCTRL2   0xC6
#define CMD_PWCTRL1   0xD0
#define CMD_PVGAMCTRL 0xE0
#define CMD_NVGAMCTRL 0xE1
#define CMD_TEON      0x35

// MADCTL bits
#define MADCTL_MH   0x04
#define MADCTL_RGB  0x00
#define MADCTL_BGR  0x08
#define MADCTL_ML   0x10
#define MADCTL_MV   0x20
#define MADCTL_MX   0x40
#define MADCTL_MY   0x80

// =================== Estado local ===================
extern spi_g0_handle_t hspi1;

static st7789_rot_t s_rot = ST7789_ROT_270;
static uint16_t s_width  = ST7789_DEF_WIDTH;
static uint16_t s_height = ST7789_DEF_HEIGHT;
static uint16_t s_xstart = ST7789_DEF_XSTART;
static uint16_t s_ystart = ST7789_DEF_YSTART;

static volatile uint8_t s_busy = 0; // DMA em andamento?


// delays pequenos (us de baixa precisão)
static inline void dly_us(volatile uint32_t us)
{
    while (us--) { __NOP(); __NOP(); __NOP(); __NOP(); __NOP(); __NOP(); __NOP(); __NOP(); }
}

static inline void dc_cmd(void) { gpio_reset(ST7789_DC_PORT, ST7789_DC_PIN); }
static inline void dc_data(void){ gpio_set  (ST7789_DC_PORT, ST7789_DC_PIN); }

#if ST7789_USE_SOFT_CS
static inline void cs_assert(void)   { gpio_reset(ST7789_CS_PORT, ST7789_CS_PIN); }
static inline void cs_deassert(void) { gpio_set  (ST7789_CS_PORT, ST7789_CS_PIN); }
#else
static inline void cs_assert(void)   { /* HW NSS */ }
static inline void cs_deassert(void) { /* HW NSS */ }
#endif

typedef struct {
    uint8_t cmd;
    uint8_t data[16];
    uint8_t databytes; //No of data in data; bit 7 = delay after set; 0xFF = end of cmds.
} lcd_init_cmd_t;

static const lcd_init_cmd_t st7789_init_cmds[] = {
    {0x01, {0}, 0}, // Software reset
    {0x28, {0}, 0}, // Display OFF
    {0x3A, {0x55}, 1}, // Interface Pixel Format
    {0xB2, {0x0C, 0x0C, 0x00, 0x33, 0x33}, 6}, // Porch Setting
	{0x36, {0xA0}, 1},
    {0xB7, {0x35}, 1}, // Gate Control
    {0xBB, {0x19}, 1}, // VCOM Setting
    {0xC0, {0x2C}, 1}, // LCM Control
    {0xC2, {0x01}, 1}, // VDV and VRH Command Enable
    {0xC3, {0x12}, 1}, // VRH Set
    {0xC4, {0x20}, 1}, // VDV Set
    {0xC6, {0x0F}, 1}, // Frame Rate Control in Normal Mode
    {0xD0, {0xA4, 0xA1}, 2}, // Power Control 1
    {0xE0, {0xD0, 0x04, 0x0D, 0x11, 0x13, 0x2B, 0x3F, 0x54, 0x4C, 0x18, 0x0D, 0x0B, 0x1F, 0x23}, 14}, // Positive Voltage Gamma Control
    {0xE1, {0xD0, 0x04, 0x0C, 0x11, 0x13, 0x2C, 0x3F, 0x44, 0x51, 0x2F, 0x1F, 0x1F, 0x20, 0x23}, 14}, // Negative Voltage Gamma Control
    //{0x21, {0}, 0}, // Display Inversion ON
    {0x11, {0}, 0}, // Sleep OUT
    {0x29, {0}, 0}, // Display ON
    {0, {0}, 0xFF}, // End of commands
};

static void hw_pins_init(void)
{
    // DC
    gpio_pin_cfg_t dc = { .port=ST7789_DC_PORT, .pin=ST7789_DC_PIN,
                          .mode=GPIO_MODE_OUTPUT,.otype=GPIO_OTYPE_PP,
                          .speed=GPIO_SPEED_HIGH,.pull=GPIO_NOPULL,.alt=0 };
    gpio_init_pin(&dc);
    gpio_set(ST7789_DC_PORT, ST7789_DC_PIN);

    // RST
    gpio_pin_cfg_t rst = { .port=ST7789_RST_PORT, .pin=ST7789_RST_PIN,
                           .mode=GPIO_MODE_OUTPUT,.otype=GPIO_OTYPE_PP,
                           .speed=GPIO_SPEED_HIGH,.pull=GPIO_NOPULL,.alt=0 };
    gpio_init_pin(&rst);
    gpio_set(ST7789_RST_PORT, ST7789_RST_PIN);

#if ST7789_USE_SOFT_CS
    gpio_pin_cfg_t cs = { .port=ST7789_CS_PORT, .pin=ST7789_CS_PIN,
                          .mode=GPIO_MODE_OUTPUT,.otype=GPIO_OTYPE_PP,
                          .speed=GPIO_SPEED_HIGH,.pull=GPIO_NOPULL,.alt=0 };
    gpio_init_pin(&cs);
    cs_deassert();
#endif

#ifdef ST7789_BL_PORT
    gpio_pin_cfg_t bl = { .port=ST7789_BL_PORT, .pin=ST7789_BL_PIN,
                          .mode=GPIO_MODE_OUTPUT,.otype=GPIO_OTYPE_PP,
                          .speed=GPIO_SPEED_HIGH,.pull=GPIO_NOPULL,.alt=0 };
    gpio_init_pin(&bl);
# if ST7789_BL_ACTIVE_HIGH
    gpio_reset(ST7789_BL_PORT, ST7789_BL_PIN);
# else
    gpio_set(ST7789_BL_PORT, ST7789_BL_PIN);
# endif
#endif
}

// TX helpers (polling)
static inline void spi_write_bytes(const uint8_t *b, size_t n)
{
	spi_g0_tx(&hspi1, b, n, 2000);
}
static inline void write_cmd(uint8_t cmd)
{
    cs_assert();
    dc_cmd();
    spi_write_bytes(&cmd, 1);
    cs_deassert();
}
static inline void write_data(const uint8_t *data, size_t len)
{
    cs_assert();
    dc_data();
    spi_write_bytes(data, len);
    cs_deassert();
}

static void set_addr_window(uint16_t x, uint16_t y, uint16_t w, uint16_t h)
{
    x += s_xstart; y += s_ystart;
    uint16_t x1 = x, x2 = x + w - 1;
    uint16_t y1 = y, y2 = y + h - 1;

    uint8_t buf[4];

    // CASET
    write_cmd(CMD_CASET);
    buf[0] = (x1 >> 8) & 0xFF; buf[1] = x1 & 0xFF;
    buf[2] = (x2 >> 8) & 0xFF; buf[3] = x2 & 0xFF;
    write_data(buf, 4);

    // RASET
    write_cmd(CMD_RASET);
    buf[0] = (y1 >> 8) & 0xFF; buf[1] = y1 & 0xFF;
    buf[2] = (y2 >> 8) & 0xFF; buf[3] = y2 & 0xFF;
    write_data(buf, 4);

    // RAMWR
    write_cmd(CMD_RAMWR);
}

static void set_madctl(st7789_rot_t rot)
{
    uint8_t mad = MADCTL_RGB; // use MADCTL_BGR se precisar inverter cores

    switch (rot)
    {
        case ST7789_ROT_0:   mad |= (MADCTL_MX | MADCTL_MY); break;
        case ST7789_ROT_90:  mad |= (MADCTL_MV | MADCTL_MY); break;
        case ST7789_ROT_180: mad |= (0);                     break;
        case ST7789_ROT_270: mad |= (MADCTL_MV | MADCTL_MX); break;
    }

    write_cmd(CMD_MADCTL);
    write_data(&mad, 1);
}

// =================== API ===================
void st7789_set_panel(uint16_t width, uint16_t height, uint16_t xstart, uint16_t ystart)
{
    s_width = width;
    s_height = height;
    s_xstart = xstart;
    s_ystart = ystart;
}

void st7789_init(st7789_rot_t rot)
{
    hw_pins_init();

#ifdef ST7789_BL_PORT
    st7789_backlight_off();
#endif

    // Reset por hardware
    gpio_reset(ST7789_RST_PORT, ST7789_RST_PIN);
    systick_g0_delay_ms(120, false);
    gpio_set(ST7789_RST_PORT, ST7789_RST_PIN);
    systick_g0_delay_ms(150, false);

	int cmd=0;
	const lcd_init_cmd_t* lcd_init_cmds;

 	lcd_init_cmds = st7789_init_cmds;

	while (lcd_init_cmds[cmd].databytes != 0xff) {

		write_cmd( lcd_init_cmds[cmd].cmd );
		write_data( (const uint8_t*)lcd_init_cmds[cmd].data, lcd_init_cmds[cmd].databytes & 0x1F );

		if ( lcd_init_cmds[cmd].databytes & 0x80 ) {
			systick_g0_delay_ms(120, false);
		}
		cmd++;
	}

	st7789_set_rotation(rot);

#ifdef ST7789_BL_PORT
    st7789_backlight_on();
#endif
}

void st7789_backlight_on(void)
{
#ifdef ST7789_BL_PORT
# if ST7789_BL_ACTIVE_HIGH
    gpio_set(ST7789_BL_PORT, ST7789_BL_PIN);
# else
    gpio_reset(ST7789_BL_PORT, ST7789_BL_PIN);
# endif
#endif
}

void st7789_backlight_off(void)
{
#ifdef ST7789_BL_PORT
# if ST7789_BL_ACTIVE_HIGH
    gpio_reset(ST7789_BL_PORT, ST7789_BL_PIN);
# else
    gpio_set(ST7789_BL_PORT, ST7789_BL_PIN);
# endif
#endif
}

void st7789_set_rotation(st7789_rot_t rot)
{
    s_rot = rot;
    set_madctl(rot);
}

// =================== Primitivas (polling) ===================
static inline void write_pixel_be(uint16_t rgb565)
{
    uint8_t hi = (uint8_t)(rgb565 >> 8), lo = (uint8_t)(rgb565 & 0xFF);
    spi_g0_tx(&hspi1, &hi, 1, 2000);
    spi_g0_tx(&hspi1, &lo, 1, 2000);
}

void st7789_fill_screen(uint16_t rgb565)
{
    st7789_fill_rect(0, 0, s_width, s_height, rgb565);
}

void st7789_draw_pixel(uint16_t x, uint16_t y, uint16_t rgb565)
{
    if (x >= s_width || y >= s_height) return;
    set_addr_window(x, y, 1, 1);
#if ST7789_USE_SOFT_CS
    cs_assert();
#endif
    dc_data();
    write_pixel_be(rgb565);
#if ST7789_USE_SOFT_CS
    cs_deassert();
#endif
}

void st7789_draw_hline(uint16_t x, uint16_t y, uint16_t w, uint16_t rgb565)
{
    if (y >= s_height || x >= s_width) return;
    if (x + w > s_width) w = s_width - x;
    set_addr_window(x, y, w, 1);
#if ST7789_USE_SOFT_CS
    cs_assert();
#endif
    dc_data();
    for (uint16_t i=0;i<w;i++) write_pixel_be(rgb565);
#if ST7789_USE_SOFT_CS
    cs_deassert();
#endif
}

void st7789_draw_vline(uint16_t x, uint16_t y, uint16_t h, uint16_t rgb565)
{
    if (x >= s_height || y >= s_height) return;
    if (y + h > s_height) h = s_height - y;
    set_addr_window(x, y, 1, h);
#if ST7789_USE_SOFT_CS
    cs_assert();
#endif
    dc_data();
    for (uint16_t i=0;i<h;i++) write_pixel_be(rgb565);
#if ST7789_USE_SOFT_CS
    cs_deassert();
#endif
}

void st7789_fill_rect(uint16_t x, uint16_t y, uint16_t w, uint16_t h, uint16_t rgb565)
{
    if (x >= s_width || y >= s_height) return;
    if ((x + w) > s_width)  w = s_width  - x;
    if ((y + h) > s_height) h = s_height - y;

    set_addr_window(x, y, w, h);

#if ST7789_USE_SOFT_CS
    cs_assert();
#endif
    dc_data();

    uint16_t line[64];
    for (uint32_t i=0;i<64;i++) line[i]=rgb565;

    uint32_t total = (uint32_t)w * h;
    while (total) {
        uint32_t chunk = (total > 64u) ? 64u : total;
        for (uint32_t i=0;i<chunk;i++) write_pixel_be(line[i]);
        total -= chunk;
    }
#if ST7789_USE_SOFT_CS
    cs_deassert();
#endif
}

void st7789_fill_color(uint16_t color)
{
	uint16_t i;
	uint16_t j;
	set_addr_window(0, 0, s_width, s_height);
	cs_assert();

	for (i = 0; i < s_width; i++)
		for (j = 0; j < s_height; j++) {
			uint8_t data[] = { color >> 8, color & 0xFF };
			write_data(data, sizeof(data));
		}

	cs_deassert();
}

void st7789_draw_bitmap_rgb565(uint16_t x, uint16_t y, uint16_t w, uint16_t h, const uint16_t *pixels)
{
    if (!pixels) return;
    if (x >= s_width || y >= s_height) return;
    if ((x + w) > s_width)  w = s_width - x;
    if ((y + h) > s_height) h = s_height - y;

    set_addr_window(x, y, w, h);

#if ST7789_USE_SOFT_CS
    cs_assert();
#endif
    dc_data();

    // envia como 8-bit (MSB->LSB por pixel)
    for (uint32_t i=0;i<(uint32_t)w*h;i++) {
        uint8_t hi = (uint8_t)(pixels[i] >> 8), lo = (uint8_t)(pixels[i] & 0xFF);
        spi_g0_tx(&hspi1, &hi, 1, 2000);
        spi_g0_tx(&hspi1, &lo, 1, 2000);
    }
#if ST7789_USE_SOFT_CS
    cs_deassert();
#endif
}

// =================== DMA (assíncrono) ===================
typedef struct {
    // Retângulo alvo
    uint16_t x, y, w, h;
    const uint16_t *src; // pointer para o buffer LVGL (uint16_t RGB565 em RAM LE)
    // Progresso (modo SPI 8-bit com conversão linha a linha)
    uint16_t row;
    // Callback do usuário (ex.: lv_disp_flush_ready)
    spi_g0_xfer_cplt_cb_t user_cb;
    void *user_ptr;
    // Se verdadeiro, estamos usando caminho 16-bit (um único DMA de w*h halfwords)
    uint8_t mode16;
} st_dma_state_t;

static st_dma_state_t s_dma;

// callback para o caminho 8-bit: envia próxima linha ou finaliza
static void _dma_line_done(void *arg)
{
    (void)arg;

#if ST7789_USE_SOFT_CS
    cs_deassert();
#endif

    s_busy = 0;

    if (s_dma.user_cb)
    {
        s_dma.user_cb(s_dma.user_ptr);
    }
}

static inline void spi_force_16bit(SPI_TypeDef *s)
{
    /* Aguarda SPI ocioso antes de mexer em DS/SPE */
    while (s->SR & SPI_SR_BSY) { /* wait */ }

    /* Desabilita SPI para alterar DS */
    s->CR1 &= ~SPI_CR1_SPE;

    /* DS = 15 (-> 16 bits), FRXTH=0 (threshold 16-bit) */
    uint32_t cr2 = s->CR2;
    cr2 &= ~SPI_CR2_DS;
    cr2 |=  (15u << SPI_CR2_DS_Pos);   /* 16-bit frame */
    cr2 &= ~SPI_CR2_FRXTH;             /* RXNE em 16-bit threshold */
    s->CR2 = cr2;

    /* Reabilita SPI */
    s->CR1 |= SPI_CR1_SPE;
}


void st7789_flush_dma(uint16_t x, uint16_t y, uint16_t w, uint16_t h,
                      const uint16_t *pixels,
                      spi_g0_xfer_cplt_cb_t cb, void *user)
{
    if (s_busy) {
        while (1)
        {
        }
    }

    // Prepara janela e mantém CS ativo para DATA
    set_addr_window(x, y, w, h);
#if ST7789_USE_SOFT_CS
    cs_assert();
#endif
    dc_data();

    spi_force_16bit(hspi1.spi);              // garante CR2.DS=16b e FRXTH=0
    hspi1.cfg.datasize = SPI_G0_DS_16BIT;    // garante MSIZE/PSIZE = halfword

    // Estado do flush
    s_dma.user_cb  = cb;
    s_dma.user_ptr = user;
    s_busy         = 1;

    const size_t n_words = (size_t)w * (size_t)(h - y);

    // Dispara DMA TX (mem->SPI DR), RX nulo
    spi_g0_dma_start(&hspi1, pixels, NULL, n_words, _dma_line_done, NULL);
}

void st7789_flush_blocking(uint16_t x, uint16_t y, uint16_t w, uint16_t h, const uint16_t *pixels)
{
    if (!pixels || w == 0 || h == 0) {
        return;
    }

    set_addr_window(x, y, w, h);

#if ST7789_USE_SOFT_CS
    cs_assert();
#endif
    dc_data();

    spi_g0_tx(&hspi1, pixels, (size_t)w * (size_t)h, 10000);

    while (hspi1.spi->SR & SPI_SR_BSY) {
    }

#if ST7789_USE_SOFT_CS
    cs_deassert();
#endif
}
