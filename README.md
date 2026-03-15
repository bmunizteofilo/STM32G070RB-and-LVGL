# LVGL Demo on STM32G070

Demo de interface gráfica com **LVGL 9** rodando em um **STM32G070RB**, um microcontrolador **Cortex-M0+ barato e com memória limitada**: **128 KB de Flash** e **36 KB de RAM**.

O objetivo deste projeto é mostrar que uma GUI embarcada moderna não precisa, obrigatoriamente, de um MCU grande ou de memória externa. Aqui a proposta é justamente a contrária: validar o LVGL em um alvo simples, enxuto e realista para produtos de baixo custo.

## Highlights

- **MCU:** STM32G070RB
- **CPU:** ARM Cortex-M0+
- **Clock:** 48 MHz
- **Display:** ST7789V via SPI
- **Resolução atual:** 320x240
- **Cor:** RGB565
- **LVGL:** v9
- **Execução:** bare-metal, sem RTOS ativo
- **Flush do display:** SPI + DMA
- **Renderização:** parcial, com buffer pequeno em RAM

## Why this project matters

Rodar GUI em um STM32G070 é interessante porque esse não é o tipo de MCU que normalmente aparece em exemplos "bonitos" de interface gráfica. Em vez de trabalhar com um alvo folgado, este projeto encara um cenário mais apertado:

- pouca RAM;
- pouca Flash;
- sem framebuffer full-screen;
- sem aceleração gráfica;
- custo de hardware baixo.

Isso obriga o software a ser mais disciplinado. E é exatamente aí que a demonstração ganha valor.

## What the demo does

A aplicação atual cria uma tela simples com:

- um widget `lv_led`;
- um botão `Ligar`;
- um botão `Desligar`.

Além da UI, o `main` também imprime periodicamente o estado do heap do LVGL a cada 1 segundo, usando `lv_mem_monitor()`, o que ajuda a observar consumo e fragmentação em runtime.

Mesmo sendo uma tela pequena, a demo já valida pontos importantes:

- inicialização do clock do microcontrolador;
- configuração do SPI1;
- inicialização do display ST7789V;
- integração do LVGL 9;
- criação de widgets, estilos e callbacks;
- atualização do display com flush via DMA;
- acompanhamento do heap do LVGL em execução.

## Demo goal

Este projeto foi pensado como uma **prova de conceito técnica**:

- demonstrar que o LVGL funciona no STM32G070;
- servir como base de estudo para GUI embarcada em MCU restrito;
- mostrar as escolhas necessárias para respeitar o orçamento de memória;
- abrir caminho para evoluções futuras sem começar de uma base pesada.

## Current architecture

O projeto está organizado em camadas simples e fáceis de entender:

| Caminho | Função |
|---|---|
| `Src/main.c` | Inicialização do sistema, criação da UI e loop principal |
| `Drivers/Peripherals/` | Drivers bare-metal de RCC, GPIO e SPI |
| `Drivers/CMSIS/Core_M0/systick.*` | Base de tempo do sistema e tick do LVGL |
| `Drivers/Third/ST7789V/` | Driver do controlador do display |
| `Drivers/Third/Display/` | Porta de display do LVGL e flush parcial |
| `Third/Lvgl/` | Código-fonte do LVGL |
| `Third/FreeRTOS/` | Código presente no repositório, mas não usado na demo atual |

### Main execution flow

1. configura o clock para 48 MHz;
2. inicializa o SPI1;
3. inicializa o SysTick em 1 ms;
4. inicializa o ST7789V;
5. inicializa o LVGL;
6. cria o display e registra o flush callback;
7. monta a tela de teste;
8. entra no loop chamando `lv_timer_handler()`;
9. imprime informações do heap do LVGL a cada 1 segundo.

## Memory-oriented design choices

O ponto mais importante deste projeto é que ele foi montado com decisões compatíveis com um MCU pequeno.

### 1. Bare-metal instead of RTOS

A configuração atual do LVGL usa:

```c
#define LV_USE_OS LV_OS_NONE
```

Ou seja, a demo roda **sem FreeRTOS** em tempo de execução. Isso reduz complexidade e ajuda a manter o consumo sob controle.

### 2. Partial rendering instead of full framebuffer

Um framebuffer completo para 320x240 em RGB565 exigiria:

```text
320 x 240 x 2 = 153600 bytes
```

Só esse buffer já seria maior do que toda a RAM disponível no STM32G070RB.

Por isso, o projeto usa renderização parcial com um buffer de **10 linhas**:

```text
320 x 10 x 2 = 6400 bytes
```

Essa escolha é o que torna a demo viável neste hardware.

### 3. SPI + DMA for display flush

Depois que o LVGL desenha no buffer parcial, a área é enviada para o ST7789V por **SPI usando DMA**. Isso reduz a ocupação da CPU durante a transferência e melhora o comportamento do sistema em um Cortex-M0+.

### 4. Lean LVGL configuration

A configuração atual do LVGL é compatível com o foco do projeto:

- `LV_COLOR_DEPTH = 16`
- `LV_MEM_SIZE = 12 KB`
- fonte padrão pequena: `Montserrat 14`
- sem demos oficiais ativadas
- tema default desativado

Ainda assim, há espaço para reduzir mais o footprint desligando widgets não utilizados.

## Build footprint

Saída atual do `arm-none-eabi-size` para `Debug/stm32g0_display.elf`:

```text
text    data    bss     dec     hex
117136  40      24248   141424  22870
```

Leitura prática desses números:

- **Flash usada:** `117176 bytes` (`text + data`)
- **RAM estática usada:** `24288 bytes` (`bss + data`)

Limites do STM32G070RB:

- **Flash total:** `131072 bytes`
- **RAM total:** `36864 bytes`

Isso mostra bem o contexto do projeto: ele funciona, mas o orçamento de memória já é apertado, como esperado para uma GUI em um MCU dessa classe.

## Hardware configuration

Base observada no código atual:

- **MCU:** STM32G070RB
- **Display controller:** ST7789V
- **Display interface:** SPI1
- **Resolution:** 320x240
- **Pixel format:** RGB565
- **Rotation:** `ST7789_ROT_90`

### Display and SPI pins

Configuração atual relevante no projeto:

- `PA5` -> SPI1 `SCK`
- `PA6` -> SPI1 `MISO`
- `PA7` -> SPI1 `MOSI`
- `PB14` -> ST7789 `DC`
- `PA1` -> ST7789 `RST`
- `PA9` -> ST7789 `CS`

## Runtime diagnostics

O `main` possui uma rotina periódica de debug:

- monitora o heap interno do LVGL;
- imprime total, livre, usado, maior bloco livre e fragmentação;
- executa a cada 1 segundo com base no `SysTick`.

Isso é especialmente útil neste projeto porque ajuda a observar, na prática, o impacto das mudanças de UI no uso de RAM.

## Repository status

Estado atual da demo:

- interface básica funcionando;
- display ST7789V integrado;
- LVGL 9 inicializado corretamente;
- atualização parcial com DMA;
- monitoramento de heap ativo;
- sem touch;
- sem múltiplas telas;
- sem otimização extrema de footprint;
- sem RTOS em execução.

## How to build

O projeto foi preparado para uso com **STM32CubeIDE**.

### Build steps

1. abra o projeto no STM32CubeIDE;
2. selecione a configuração `Debug`;
3. compile o projeto;
4. grave o firmware no STM32G070RB;
5. conecte o display SPI compatível com ST7789V;
6. abra a saída serial, se quiser observar os prints de heap do LVGL.

## Suggested next steps

Se a ideia for evoluir esta base para algo mais próximo de produto, os próximos passos mais naturais são:

- desligar widgets não usados no `lv_conf.h`;
- revisar fonte e estilos para economizar Flash;
- modularizar a UI em arquivos separados;
- adicionar camada de input touch;
- implementar navegação entre telas;
- medir tempo de flush e responsividade;
- monitorar uso real de heap durante cenários mais pesados;
- decidir se o STM32G070 continua suficiente para a interface final.

## Who this is for

Este projeto é especialmente útil para:

- quem quer estudar LVGL em hardware restrito;
- quem busca uma base bare-metal simples;
- quem está avaliando se um MCU barato consegue sustentar GUI;
- quem quer entender o impacto real de memória em interfaces embarcadas.

## Summary

Este repositório mostra, de forma prática, que é possível rodar **LVGL em um STM32G070** com **128 KB de Flash** e **36 KB de RAM**, desde que a arquitetura seja pensada para esse cenário.

Em vez de esconder as limitações do hardware, a demo usa essas restrições como parte do aprendizado: **buffer parcial, RGB565, heap controlado, SPI com DMA e uma UI simples, porém funcional**.
