#include "lvgl.h"
#include "st7789v.h"
#include "spi.h"
#include "systick.h"

/* --- Ajustes de resolução/offset do painel --- */
#ifndef LCD_W
#define LCD_W   320
#endif
#ifndef LCD_H
#define LCD_H   240
#endif
#ifndef LCD_XOFF
#define LCD_XOFF 0
#endif
#ifndef LCD_YOFF
#define LCD_YOFF 0   // GFX01M2: 240x240 “centralizado” num 320x240
#endif

#define BUFF_LINES 10
/* Buffers de exibição: escolha 1 ou 2 conforme RAM.
   Aqui: 2 buffers de 40 linhas (240*40*2 bytes ≈ 19.2 KB cada). */
static lv_color_t buf1[LCD_W * BUFF_LINES];
//static uint8_t buf2[LCD_W * BUFF_LINES];

/* Forward */
static void my_lvgl_flush_cb(lv_display_t *disp, const lv_area_t *area, uint8_t *px_map);

/* Callback de término do DMA -> sinaliza o LVGL */
static void _dma_done_cb(void *user)
{
    lv_display_t *disp = (lv_display_t *)user;
    lv_disp_flush_ready(disp);
}

void lv_port_disp_init(void)
{
    /* 1) Criar o display no LVGL 9.x */
    lv_display_t *disp = lv_display_create(LCD_W, LCD_H);

    /* 2) Setar buffers */
    lv_display_set_buffers(disp, buf1, NULL, sizeof(buf1), LV_DISPLAY_RENDER_MODE_PARTIAL);

    /* 3) Registrar flush cb */
    lv_display_set_flush_cb(disp, my_lvgl_flush_cb);
}

/* LVGL chama isso quando precisa transferir uma área [x1..x2][y1..y2] */
static void my_lvgl_flush_cb(lv_display_t *disp, const lv_area_t *a, uint8_t *px_map)
{
    uint16_t x = (uint16_t)a->x1;
    uint16_t y = (uint16_t)a->y1;
    uint16_t w = (uint16_t)(a->x2 + 1);
    uint16_t h = (uint16_t)(a->y2 + 1);

    const uint16_t *p = (const uint16_t *)px_map;

    st7789_flush_dma(x, y, w, h, p, _dma_done_cb, disp);
}
