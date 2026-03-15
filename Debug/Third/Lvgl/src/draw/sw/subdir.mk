################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Third/Lvgl/src/draw/sw/lv_draw_sw.c \
../Third/Lvgl/src/draw/sw/lv_draw_sw_arc.c \
../Third/Lvgl/src/draw/sw/lv_draw_sw_border.c \
../Third/Lvgl/src/draw/sw/lv_draw_sw_box_shadow.c \
../Third/Lvgl/src/draw/sw/lv_draw_sw_fill.c \
../Third/Lvgl/src/draw/sw/lv_draw_sw_gradient.c \
../Third/Lvgl/src/draw/sw/lv_draw_sw_img.c \
../Third/Lvgl/src/draw/sw/lv_draw_sw_letter.c \
../Third/Lvgl/src/draw/sw/lv_draw_sw_line.c \
../Third/Lvgl/src/draw/sw/lv_draw_sw_mask.c \
../Third/Lvgl/src/draw/sw/lv_draw_sw_mask_rect.c \
../Third/Lvgl/src/draw/sw/lv_draw_sw_transform.c \
../Third/Lvgl/src/draw/sw/lv_draw_sw_triangle.c \
../Third/Lvgl/src/draw/sw/lv_draw_sw_vector.c 

OBJS += \
./Third/Lvgl/src/draw/sw/lv_draw_sw.o \
./Third/Lvgl/src/draw/sw/lv_draw_sw_arc.o \
./Third/Lvgl/src/draw/sw/lv_draw_sw_border.o \
./Third/Lvgl/src/draw/sw/lv_draw_sw_box_shadow.o \
./Third/Lvgl/src/draw/sw/lv_draw_sw_fill.o \
./Third/Lvgl/src/draw/sw/lv_draw_sw_gradient.o \
./Third/Lvgl/src/draw/sw/lv_draw_sw_img.o \
./Third/Lvgl/src/draw/sw/lv_draw_sw_letter.o \
./Third/Lvgl/src/draw/sw/lv_draw_sw_line.o \
./Third/Lvgl/src/draw/sw/lv_draw_sw_mask.o \
./Third/Lvgl/src/draw/sw/lv_draw_sw_mask_rect.o \
./Third/Lvgl/src/draw/sw/lv_draw_sw_transform.o \
./Third/Lvgl/src/draw/sw/lv_draw_sw_triangle.o \
./Third/Lvgl/src/draw/sw/lv_draw_sw_vector.o 

C_DEPS += \
./Third/Lvgl/src/draw/sw/lv_draw_sw.d \
./Third/Lvgl/src/draw/sw/lv_draw_sw_arc.d \
./Third/Lvgl/src/draw/sw/lv_draw_sw_border.d \
./Third/Lvgl/src/draw/sw/lv_draw_sw_box_shadow.d \
./Third/Lvgl/src/draw/sw/lv_draw_sw_fill.d \
./Third/Lvgl/src/draw/sw/lv_draw_sw_gradient.d \
./Third/Lvgl/src/draw/sw/lv_draw_sw_img.d \
./Third/Lvgl/src/draw/sw/lv_draw_sw_letter.d \
./Third/Lvgl/src/draw/sw/lv_draw_sw_line.d \
./Third/Lvgl/src/draw/sw/lv_draw_sw_mask.d \
./Third/Lvgl/src/draw/sw/lv_draw_sw_mask_rect.d \
./Third/Lvgl/src/draw/sw/lv_draw_sw_transform.d \
./Third/Lvgl/src/draw/sw/lv_draw_sw_triangle.d \
./Third/Lvgl/src/draw/sw/lv_draw_sw_vector.d 


# Each subdirectory must supply rules for building sources it contributes
Third/Lvgl/src/draw/sw/%.o Third/Lvgl/src/draw/sw/%.su Third/Lvgl/src/draw/sw/%.cyclo: ../Third/Lvgl/src/draw/sw/%.c Third/Lvgl/src/draw/sw/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m0plus -std=gnu11 -g3 -DDEBUG -DLV_CONF_INCLUDE_SIMPLE -DNUCLEO_G070RB -DSTM32G070RBTx -DSTM32 -DSTM32G0 -c -I../Inc -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third/Display" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/core" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/display" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/draw" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/drivers" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/font" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/indev" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/layouts" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/libs" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/misc" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/osal" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/others" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/stdlib" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/themes" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/tick" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/widgets" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/CMSIS/Core_M0" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third/ST7789V" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/Gpio" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/RCC" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/Spi" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/include" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/GCC" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/GCC/ARM_CM0" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/MemMang" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/CMSIS" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/ST" -Og -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfloat-abi=soft -mthumb -o "$@"

clean: clean-Third-2f-Lvgl-2f-src-2f-draw-2f-sw

clean-Third-2f-Lvgl-2f-src-2f-draw-2f-sw:
	-$(RM) ./Third/Lvgl/src/draw/sw/lv_draw_sw.cyclo ./Third/Lvgl/src/draw/sw/lv_draw_sw.d ./Third/Lvgl/src/draw/sw/lv_draw_sw.o ./Third/Lvgl/src/draw/sw/lv_draw_sw.su ./Third/Lvgl/src/draw/sw/lv_draw_sw_arc.cyclo ./Third/Lvgl/src/draw/sw/lv_draw_sw_arc.d ./Third/Lvgl/src/draw/sw/lv_draw_sw_arc.o ./Third/Lvgl/src/draw/sw/lv_draw_sw_arc.su ./Third/Lvgl/src/draw/sw/lv_draw_sw_border.cyclo ./Third/Lvgl/src/draw/sw/lv_draw_sw_border.d ./Third/Lvgl/src/draw/sw/lv_draw_sw_border.o ./Third/Lvgl/src/draw/sw/lv_draw_sw_border.su ./Third/Lvgl/src/draw/sw/lv_draw_sw_box_shadow.cyclo ./Third/Lvgl/src/draw/sw/lv_draw_sw_box_shadow.d ./Third/Lvgl/src/draw/sw/lv_draw_sw_box_shadow.o ./Third/Lvgl/src/draw/sw/lv_draw_sw_box_shadow.su ./Third/Lvgl/src/draw/sw/lv_draw_sw_fill.cyclo ./Third/Lvgl/src/draw/sw/lv_draw_sw_fill.d ./Third/Lvgl/src/draw/sw/lv_draw_sw_fill.o ./Third/Lvgl/src/draw/sw/lv_draw_sw_fill.su ./Third/Lvgl/src/draw/sw/lv_draw_sw_gradient.cyclo ./Third/Lvgl/src/draw/sw/lv_draw_sw_gradient.d ./Third/Lvgl/src/draw/sw/lv_draw_sw_gradient.o ./Third/Lvgl/src/draw/sw/lv_draw_sw_gradient.su ./Third/Lvgl/src/draw/sw/lv_draw_sw_img.cyclo ./Third/Lvgl/src/draw/sw/lv_draw_sw_img.d ./Third/Lvgl/src/draw/sw/lv_draw_sw_img.o ./Third/Lvgl/src/draw/sw/lv_draw_sw_img.su ./Third/Lvgl/src/draw/sw/lv_draw_sw_letter.cyclo ./Third/Lvgl/src/draw/sw/lv_draw_sw_letter.d ./Third/Lvgl/src/draw/sw/lv_draw_sw_letter.o ./Third/Lvgl/src/draw/sw/lv_draw_sw_letter.su ./Third/Lvgl/src/draw/sw/lv_draw_sw_line.cyclo ./Third/Lvgl/src/draw/sw/lv_draw_sw_line.d ./Third/Lvgl/src/draw/sw/lv_draw_sw_line.o ./Third/Lvgl/src/draw/sw/lv_draw_sw_line.su ./Third/Lvgl/src/draw/sw/lv_draw_sw_mask.cyclo ./Third/Lvgl/src/draw/sw/lv_draw_sw_mask.d ./Third/Lvgl/src/draw/sw/lv_draw_sw_mask.o ./Third/Lvgl/src/draw/sw/lv_draw_sw_mask.su ./Third/Lvgl/src/draw/sw/lv_draw_sw_mask_rect.cyclo ./Third/Lvgl/src/draw/sw/lv_draw_sw_mask_rect.d ./Third/Lvgl/src/draw/sw/lv_draw_sw_mask_rect.o ./Third/Lvgl/src/draw/sw/lv_draw_sw_mask_rect.su ./Third/Lvgl/src/draw/sw/lv_draw_sw_transform.cyclo ./Third/Lvgl/src/draw/sw/lv_draw_sw_transform.d ./Third/Lvgl/src/draw/sw/lv_draw_sw_transform.o ./Third/Lvgl/src/draw/sw/lv_draw_sw_transform.su ./Third/Lvgl/src/draw/sw/lv_draw_sw_triangle.cyclo ./Third/Lvgl/src/draw/sw/lv_draw_sw_triangle.d ./Third/Lvgl/src/draw/sw/lv_draw_sw_triangle.o ./Third/Lvgl/src/draw/sw/lv_draw_sw_triangle.su ./Third/Lvgl/src/draw/sw/lv_draw_sw_vector.cyclo ./Third/Lvgl/src/draw/sw/lv_draw_sw_vector.d ./Third/Lvgl/src/draw/sw/lv_draw_sw_vector.o ./Third/Lvgl/src/draw/sw/lv_draw_sw_vector.su

.PHONY: clean-Third-2f-Lvgl-2f-src-2f-draw-2f-sw

