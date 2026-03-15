// SPDX-License-Identifier: MIT
// ST7789V SPI driver — STM32G070RB + spi_g0/gpio_g0
// Compatível com X-NUCLEO-GFX01M2. Suporta 240x240 e 320x240 via set_panel().

#ifndef ST7789V_H
#define ST7789V_H

#include <stdint.h>
#include <stddef.h>
#include "gpio.h"
#include "spi.h"

// =================== Presets (podem ser sobrescritos antes do include) ===================
// Default: 240x240 com offsets 0. Se seu painel for 320x240, chame st7789_set_panel() em runtime.
#ifndef ST7789_DEF_WIDTH
#define ST7789_DEF_WIDTH   320u
#endif
#ifndef ST7789_DEF_HEIGHT
#define ST7789_DEF_HEIGHT  240u
#endif
#ifndef ST7789_DEF_XSTART
#define ST7789_DEF_XSTART  0u
#endif
#ifndef ST7789_DEF_YSTART
#define ST7789_DEF_YSTART  0u   // alguns painéis 240x240 usam YSTART=80
#endif

// =================== Pinos (ajuste conforme seu hardware) ===================
#ifndef ST7789_DC_PORT
#define ST7789_DC_PORT GPIO_PORT_B
#endif
#ifndef ST7789_DC_PIN
#define ST7789_DC_PIN  14u
#endif

#ifndef ST7789_RST_PORT
#define ST7789_RST_PORT GPIO_PORT_A
#endif
#ifndef ST7789_RST_PIN
#define ST7789_RST_PIN  1u
#endif

// CS por software (1=usa GPIO para CS; 0=assuma NSS hardware no SPI)
#ifndef ST7789_USE_SOFT_CS
#define ST7789_USE_SOFT_CS 1
#endif
#if ST7789_USE_SOFT_CS
#ifndef ST7789_CS_PORT
#define ST7789_CS_PORT GPIO_PORT_A
#endif
#ifndef ST7789_CS_PIN
#define ST7789_CS_PIN  9u
#endif
#endif

// Backlight opcional (defina ST7789_BL_PORT/ST7789_BL_PIN para usar)
#ifdef ST7789_BL_PORT
#ifndef ST7789_BL_ACTIVE_HIGH
#define ST7789_BL_ACTIVE_HIGH 1
#endif
#endif

// Helper p/ montar uma cor (RGB888 -> RGB565)
#define RGB565(r,g,b)  (uint16_t)((((r)&0xF8)<<8) | (((g)&0xFC)<<3) | ((b)>>3))

// Básicas
#define COLOR_BLACK        0x0000  // RGB565(0,0,0)
#define COLOR_WHITE        0xFFFF  // RGB565(255,255,255)
#define COLOR_RED          0xF800  // RGB565(255,0,0)
#define COLOR_GREEN   	   0x07E0
#define COLOR_BLUE         0x001F  // RGB565(0,0,255)
#define COLOR_YELLOW       0xFFE0  // RGB565(255,255,0)
#define COLOR_CYAN         0x07FF  // RGB565(0,255,255)
#define COLOR_MAGENTA      0xF81F  // RGB565(255,0,255)

// Tons comuns
#define COLOR_ORANGE       0xFD20  // RGB565(255,165,0)
#define COLOR_PINK         0xF97F  // RGB565(255,105,180 aprox)
#define COLOR_PURPLE       0x8010  // RGB565(128,0,128 aprox)
#define COLOR_BROWN        0xA145  // RGB565(165,42,42 aprox)
#define COLOR_GOLD         0xFEA0  // RGB565(255,215,0 aprox)
#define COLOR_SILVER       0xC618  // RGB565(192,192,192 aprox)
#define COLOR_NAVY         0x000F  // RGB565(0,0,128)
#define COLOR_TEAL         0x0410  // RGB565(0,128,128 aprox)
#define COLOR_OLIVE        0x7BE0  // RGB565(128,128,0 aprox)
#define COLOR_MAROON       0x7800  // RGB565(128,0,0)
#define COLOR_DARKGREEN    0x03E0  // RGB565(0,128,0 aprox)
#define COLOR_DARKGRAY     0x7BEF  // RGB565(123,123,123 aprox)
#define COLOR_GRAY         0x8410  // RGB565(132,132,132 aprox)
#define COLOR_LIGHTGRAY    0xC618  // RGB565(198,198,198 aprox)
#define COLOR_SKYBLUE      0x7D7C  // RGB565(135,206,235 aprox)
#define COLOR_DEEPSKYBLUE  0x05FF  // RGB565(0,191,255 aprox)
#define COLOR_DODGERBLUE   0x1C9F  // RGB565(30,144,255 aprox)
#define COLOR_TURQUOISE    0x471A  // RGB565(64,224,208 aprox)
#define COLOR_VIOLET       0xEC1D  // RGB565(238,130,238 aprox)
#define COLOR_INDIGO       0x4810  // RGB565(75,0,130 aprox)
#define COLOR_CORAL        0xFBEA  // RGB565(255,127,80 aprox)
#define COLOR_SALMON       0xFC0E  // RGB565(250,128,114 aprox)
#define COLOR_KHAKI        0xF731  // RGB565(240,230,140 aprox)
#define COLOR_BEIGE        0xF7BB  // RGB565(245,245,220 aprox)

// Escala de cinza rápida
#define GRAY_10            0x2104  // ~10%
#define GRAY_25            0x4208  // ~25%
#define GRAY_50            0x8410  // ~50%
#define GRAY_75            0xC618  // ~75%
#define GRAY_90            0xE71C  // ~90%

// Use SPI1 por padrão (declare este handle no seu TU principal)
extern spi_g0_handle_t hspi1;

// =================== API ===================
typedef enum { ST7789_ROT_0=0, ST7789_ROT_90, ST7789_ROT_180, ST7789_ROT_270 } st7789_rot_t;

// Inicializa pinos + sequência do ST7789V. Assume SPI já init/enable fora.
void st7789_init(st7789_rot_t rot);

// Configura painel/offsets em runtime (ex.: 320x240, 0/0)
void st7789_set_panel(uint16_t width, uint16_t height, uint16_t xstart, uint16_t ystart);

// Backlight
void st7789_backlight_on(void);
void st7789_backlight_off(void);

// Rotação
void st7789_set_rotation(st7789_rot_t rot);

// Primitivas (polling)
void st7789_fill_screen(uint16_t rgb565);
void st7789_draw_pixel(uint16_t x, uint16_t y, uint16_t rgb565);
void st7789_draw_hline(uint16_t x, uint16_t y, uint16_t w, uint16_t rgb565);
void st7789_draw_vline(uint16_t x, uint16_t y, uint16_t h, uint16_t rgb565);
void st7789_fill_rect(uint16_t x, uint16_t y, uint16_t w, uint16_t h, uint16_t rgb565);
void st7789_fill_color(uint16_t color);

// Bitmap (polling) — buffer RGB565 (uint16_t LE em RAM)
void st7789_draw_bitmap_rgb565(uint16_t x, uint16_t y, uint16_t w, uint16_t h, const uint16_t *pixels);

// =================== DMA (assíncrono) ===================
// Envia região (w*h) via DMA e chama cb ao concluir. Ideal p/ LVGL.
void st7789_flush_dma(uint16_t x, uint16_t y, uint16_t w, uint16_t h,
                      const uint16_t *pixels,
                      spi_g0_xfer_cplt_cb_t cb, void *user);

void st7789_flush_blocking(uint16_t x, uint16_t y, uint16_t w, uint16_t h, const uint16_t *pixels);

// Glue opcional p/ usar direto como flush_cb do LVGL (sem header do LVGL aqui)
void st7789_lvgl_flush_cb(uint16_t x1, uint16_t y1, uint16_t x2, uint16_t y2,
                          const uint16_t *color_p,
                          spi_g0_xfer_cplt_cb_t cb, void *cb_user);

// Estado do DMA (1 = ocupado)
uint8_t st7789_is_busy(void);

// Util: RGB888 -> RGB565
static inline uint16_t st7789_rgb888_to_565(uint8_t r, uint8_t g, uint8_t b)
{
    return (uint16_t)(((r & 0xF8) << 8) | ((g & 0xFC) << 3) | (b >> 3));
}

#endif // ST7789V_H
