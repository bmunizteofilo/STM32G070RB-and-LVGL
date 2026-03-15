################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Third/Lvgl/src/draw/vg_lite/lv_draw_buf_vg_lite.c \
../Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite.c \
../Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_arc.c \
../Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_border.c \
../Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_box_shadow.c \
../Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_fill.c \
../Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_img.c \
../Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_label.c \
../Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_layer.c \
../Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_line.c \
../Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_mask_rect.c \
../Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_triangle.c \
../Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_vector.c \
../Third/Lvgl/src/draw/vg_lite/lv_vg_lite_decoder.c \
../Third/Lvgl/src/draw/vg_lite/lv_vg_lite_math.c \
../Third/Lvgl/src/draw/vg_lite/lv_vg_lite_path.c \
../Third/Lvgl/src/draw/vg_lite/lv_vg_lite_utils.c 

OBJS += \
./Third/Lvgl/src/draw/vg_lite/lv_draw_buf_vg_lite.o \
./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite.o \
./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_arc.o \
./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_border.o \
./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_box_shadow.o \
./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_fill.o \
./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_img.o \
./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_label.o \
./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_layer.o \
./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_line.o \
./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_mask_rect.o \
./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_triangle.o \
./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_vector.o \
./Third/Lvgl/src/draw/vg_lite/lv_vg_lite_decoder.o \
./Third/Lvgl/src/draw/vg_lite/lv_vg_lite_math.o \
./Third/Lvgl/src/draw/vg_lite/lv_vg_lite_path.o \
./Third/Lvgl/src/draw/vg_lite/lv_vg_lite_utils.o 

C_DEPS += \
./Third/Lvgl/src/draw/vg_lite/lv_draw_buf_vg_lite.d \
./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite.d \
./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_arc.d \
./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_border.d \
./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_box_shadow.d \
./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_fill.d \
./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_img.d \
./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_label.d \
./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_layer.d \
./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_line.d \
./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_mask_rect.d \
./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_triangle.d \
./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_vector.d \
./Third/Lvgl/src/draw/vg_lite/lv_vg_lite_decoder.d \
./Third/Lvgl/src/draw/vg_lite/lv_vg_lite_math.d \
./Third/Lvgl/src/draw/vg_lite/lv_vg_lite_path.d \
./Third/Lvgl/src/draw/vg_lite/lv_vg_lite_utils.d 


# Each subdirectory must supply rules for building sources it contributes
Third/Lvgl/src/draw/vg_lite/%.o Third/Lvgl/src/draw/vg_lite/%.su Third/Lvgl/src/draw/vg_lite/%.cyclo: ../Third/Lvgl/src/draw/vg_lite/%.c Third/Lvgl/src/draw/vg_lite/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m0plus -std=gnu11 -g3 -DDEBUG -DLV_CONF_INCLUDE_SIMPLE -DNUCLEO_G070RB -DSTM32G070RBTx -DSTM32 -DSTM32G0 -c -I../Inc -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third/Display" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/core" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/display" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/draw" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/drivers" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/font" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/indev" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/layouts" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/libs" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/misc" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/osal" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/others" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/stdlib" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/themes" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/tick" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/widgets" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/CMSIS/Core_M0" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third/ST7789V" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/Gpio" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/RCC" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/Spi" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/include" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/GCC" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/GCC/ARM_CM0" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/MemMang" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/CMSIS" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/ST" -Og -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfloat-abi=soft -mthumb -o "$@"

clean: clean-Third-2f-Lvgl-2f-src-2f-draw-2f-vg_lite

clean-Third-2f-Lvgl-2f-src-2f-draw-2f-vg_lite:
	-$(RM) ./Third/Lvgl/src/draw/vg_lite/lv_draw_buf_vg_lite.cyclo ./Third/Lvgl/src/draw/vg_lite/lv_draw_buf_vg_lite.d ./Third/Lvgl/src/draw/vg_lite/lv_draw_buf_vg_lite.o ./Third/Lvgl/src/draw/vg_lite/lv_draw_buf_vg_lite.su ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite.cyclo ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite.d ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite.o ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite.su ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_arc.cyclo ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_arc.d ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_arc.o ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_arc.su ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_border.cyclo ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_border.d ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_border.o ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_border.su ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_box_shadow.cyclo ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_box_shadow.d ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_box_shadow.o ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_box_shadow.su ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_fill.cyclo ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_fill.d ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_fill.o ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_fill.su ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_img.cyclo ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_img.d ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_img.o ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_img.su ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_label.cyclo ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_label.d ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_label.o ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_label.su ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_layer.cyclo ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_layer.d ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_layer.o ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_layer.su ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_line.cyclo ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_line.d ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_line.o ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_line.su ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_mask_rect.cyclo ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_mask_rect.d ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_mask_rect.o ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_mask_rect.su ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_triangle.cyclo ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_triangle.d ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_triangle.o ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_triangle.su ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_vector.cyclo ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_vector.d ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_vector.o ./Third/Lvgl/src/draw/vg_lite/lv_draw_vg_lite_vector.su ./Third/Lvgl/src/draw/vg_lite/lv_vg_lite_decoder.cyclo ./Third/Lvgl/src/draw/vg_lite/lv_vg_lite_decoder.d ./Third/Lvgl/src/draw/vg_lite/lv_vg_lite_decoder.o ./Third/Lvgl/src/draw/vg_lite/lv_vg_lite_decoder.su ./Third/Lvgl/src/draw/vg_lite/lv_vg_lite_math.cyclo ./Third/Lvgl/src/draw/vg_lite/lv_vg_lite_math.d ./Third/Lvgl/src/draw/vg_lite/lv_vg_lite_math.o ./Third/Lvgl/src/draw/vg_lite/lv_vg_lite_math.su ./Third/Lvgl/src/draw/vg_lite/lv_vg_lite_path.cyclo ./Third/Lvgl/src/draw/vg_lite/lv_vg_lite_path.d ./Third/Lvgl/src/draw/vg_lite/lv_vg_lite_path.o ./Third/Lvgl/src/draw/vg_lite/lv_vg_lite_path.su ./Third/Lvgl/src/draw/vg_lite/lv_vg_lite_utils.cyclo ./Third/Lvgl/src/draw/vg_lite/lv_vg_lite_utils.d ./Third/Lvgl/src/draw/vg_lite/lv_vg_lite_utils.o ./Third/Lvgl/src/draw/vg_lite/lv_vg_lite_utils.su

.PHONY: clean-Third-2f-Lvgl-2f-src-2f-draw-2f-vg_lite

