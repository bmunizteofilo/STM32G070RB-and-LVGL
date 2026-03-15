################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Third/Lvgl/src/draw/nxp/pxp/lv_draw_buf_pxp.c \
../Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp.c \
../Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp_fill.c \
../Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp_img.c \
../Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp_layer.c \
../Third/Lvgl/src/draw/nxp/pxp/lv_pxp_cfg.c \
../Third/Lvgl/src/draw/nxp/pxp/lv_pxp_osa.c \
../Third/Lvgl/src/draw/nxp/pxp/lv_pxp_utils.c 

OBJS += \
./Third/Lvgl/src/draw/nxp/pxp/lv_draw_buf_pxp.o \
./Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp.o \
./Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp_fill.o \
./Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp_img.o \
./Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp_layer.o \
./Third/Lvgl/src/draw/nxp/pxp/lv_pxp_cfg.o \
./Third/Lvgl/src/draw/nxp/pxp/lv_pxp_osa.o \
./Third/Lvgl/src/draw/nxp/pxp/lv_pxp_utils.o 

C_DEPS += \
./Third/Lvgl/src/draw/nxp/pxp/lv_draw_buf_pxp.d \
./Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp.d \
./Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp_fill.d \
./Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp_img.d \
./Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp_layer.d \
./Third/Lvgl/src/draw/nxp/pxp/lv_pxp_cfg.d \
./Third/Lvgl/src/draw/nxp/pxp/lv_pxp_osa.d \
./Third/Lvgl/src/draw/nxp/pxp/lv_pxp_utils.d 


# Each subdirectory must supply rules for building sources it contributes
Third/Lvgl/src/draw/nxp/pxp/%.o Third/Lvgl/src/draw/nxp/pxp/%.su Third/Lvgl/src/draw/nxp/pxp/%.cyclo: ../Third/Lvgl/src/draw/nxp/pxp/%.c Third/Lvgl/src/draw/nxp/pxp/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m0plus -std=gnu11 -g3 -DDEBUG -DLV_CONF_INCLUDE_SIMPLE -DNUCLEO_G070RB -DSTM32G070RBTx -DSTM32 -DSTM32G0 -c -I../Inc -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third/Display" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/core" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/display" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/draw" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/drivers" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/font" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/indev" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/layouts" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/libs" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/misc" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/osal" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/others" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/stdlib" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/themes" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/tick" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/widgets" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/CMSIS/Core_M0" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third/ST7789V" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/Gpio" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/RCC" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/Spi" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/include" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/GCC" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/GCC/ARM_CM0" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/MemMang" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/CMSIS" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/ST" -Og -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfloat-abi=soft -mthumb -o "$@"

clean: clean-Third-2f-Lvgl-2f-src-2f-draw-2f-nxp-2f-pxp

clean-Third-2f-Lvgl-2f-src-2f-draw-2f-nxp-2f-pxp:
	-$(RM) ./Third/Lvgl/src/draw/nxp/pxp/lv_draw_buf_pxp.cyclo ./Third/Lvgl/src/draw/nxp/pxp/lv_draw_buf_pxp.d ./Third/Lvgl/src/draw/nxp/pxp/lv_draw_buf_pxp.o ./Third/Lvgl/src/draw/nxp/pxp/lv_draw_buf_pxp.su ./Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp.cyclo ./Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp.d ./Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp.o ./Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp.su ./Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp_fill.cyclo ./Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp_fill.d ./Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp_fill.o ./Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp_fill.su ./Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp_img.cyclo ./Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp_img.d ./Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp_img.o ./Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp_img.su ./Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp_layer.cyclo ./Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp_layer.d ./Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp_layer.o ./Third/Lvgl/src/draw/nxp/pxp/lv_draw_pxp_layer.su ./Third/Lvgl/src/draw/nxp/pxp/lv_pxp_cfg.cyclo ./Third/Lvgl/src/draw/nxp/pxp/lv_pxp_cfg.d ./Third/Lvgl/src/draw/nxp/pxp/lv_pxp_cfg.o ./Third/Lvgl/src/draw/nxp/pxp/lv_pxp_cfg.su ./Third/Lvgl/src/draw/nxp/pxp/lv_pxp_osa.cyclo ./Third/Lvgl/src/draw/nxp/pxp/lv_pxp_osa.d ./Third/Lvgl/src/draw/nxp/pxp/lv_pxp_osa.o ./Third/Lvgl/src/draw/nxp/pxp/lv_pxp_osa.su ./Third/Lvgl/src/draw/nxp/pxp/lv_pxp_utils.cyclo ./Third/Lvgl/src/draw/nxp/pxp/lv_pxp_utils.d ./Third/Lvgl/src/draw/nxp/pxp/lv_pxp_utils.o ./Third/Lvgl/src/draw/nxp/pxp/lv_pxp_utils.su

.PHONY: clean-Third-2f-Lvgl-2f-src-2f-draw-2f-nxp-2f-pxp

