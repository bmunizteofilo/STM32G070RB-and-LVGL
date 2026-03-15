################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d.c \
../Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_arc.c \
../Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_border.c \
../Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_fill.c \
../Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_image.c \
../Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_label.c \
../Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_line.c \
../Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_mask_rectangle.c \
../Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_triangle.c \
../Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_utils.c 

OBJS += \
./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d.o \
./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_arc.o \
./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_border.o \
./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_fill.o \
./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_image.o \
./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_label.o \
./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_line.o \
./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_mask_rectangle.o \
./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_triangle.o \
./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_utils.o 

C_DEPS += \
./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d.d \
./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_arc.d \
./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_border.d \
./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_fill.d \
./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_image.d \
./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_label.d \
./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_line.d \
./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_mask_rectangle.d \
./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_triangle.d \
./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_utils.d 


# Each subdirectory must supply rules for building sources it contributes
Third/Lvgl/src/draw/renesas/dave2d/%.o Third/Lvgl/src/draw/renesas/dave2d/%.su Third/Lvgl/src/draw/renesas/dave2d/%.cyclo: ../Third/Lvgl/src/draw/renesas/dave2d/%.c Third/Lvgl/src/draw/renesas/dave2d/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m0plus -std=gnu11 -g3 -DDEBUG -DLV_CONF_INCLUDE_SIMPLE -DNUCLEO_G070RB -DSTM32G070RBTx -DSTM32 -DSTM32G0 -c -I../Inc -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third/Display" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/core" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/display" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/draw" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/drivers" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/font" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/indev" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/layouts" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/libs" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/misc" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/osal" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/others" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/stdlib" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/themes" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/tick" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/widgets" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/CMSIS/Core_M0" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third/ST7789V" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/Gpio" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/RCC" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/Spi" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/include" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/GCC" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/GCC/ARM_CM0" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/MemMang" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/CMSIS" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/ST" -Og -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfloat-abi=soft -mthumb -o "$@"

clean: clean-Third-2f-Lvgl-2f-src-2f-draw-2f-renesas-2f-dave2d

clean-Third-2f-Lvgl-2f-src-2f-draw-2f-renesas-2f-dave2d:
	-$(RM) ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d.cyclo ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d.d ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d.o ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d.su ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_arc.cyclo ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_arc.d ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_arc.o ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_arc.su ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_border.cyclo ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_border.d ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_border.o ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_border.su ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_fill.cyclo ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_fill.d ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_fill.o ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_fill.su ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_image.cyclo ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_image.d ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_image.o ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_image.su ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_label.cyclo ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_label.d ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_label.o ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_label.su ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_line.cyclo ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_line.d ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_line.o ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_line.su ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_mask_rectangle.cyclo ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_mask_rectangle.d ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_mask_rectangle.o ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_mask_rectangle.su ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_triangle.cyclo ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_triangle.d ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_triangle.o ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_triangle.su ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_utils.cyclo ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_utils.d ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_utils.o ./Third/Lvgl/src/draw/renesas/dave2d/lv_draw_dave2d_utils.su

.PHONY: clean-Third-2f-Lvgl-2f-src-2f-draw-2f-renesas-2f-dave2d

