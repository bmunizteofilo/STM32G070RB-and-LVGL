################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Third/Lvgl/src/draw/lv_draw.c \
../Third/Lvgl/src/draw/lv_draw_arc.c \
../Third/Lvgl/src/draw/lv_draw_buf.c \
../Third/Lvgl/src/draw/lv_draw_image.c \
../Third/Lvgl/src/draw/lv_draw_label.c \
../Third/Lvgl/src/draw/lv_draw_line.c \
../Third/Lvgl/src/draw/lv_draw_mask.c \
../Third/Lvgl/src/draw/lv_draw_rect.c \
../Third/Lvgl/src/draw/lv_draw_triangle.c \
../Third/Lvgl/src/draw/lv_draw_vector.c \
../Third/Lvgl/src/draw/lv_image_buf.c \
../Third/Lvgl/src/draw/lv_image_decoder.c 

OBJS += \
./Third/Lvgl/src/draw/lv_draw.o \
./Third/Lvgl/src/draw/lv_draw_arc.o \
./Third/Lvgl/src/draw/lv_draw_buf.o \
./Third/Lvgl/src/draw/lv_draw_image.o \
./Third/Lvgl/src/draw/lv_draw_label.o \
./Third/Lvgl/src/draw/lv_draw_line.o \
./Third/Lvgl/src/draw/lv_draw_mask.o \
./Third/Lvgl/src/draw/lv_draw_rect.o \
./Third/Lvgl/src/draw/lv_draw_triangle.o \
./Third/Lvgl/src/draw/lv_draw_vector.o \
./Third/Lvgl/src/draw/lv_image_buf.o \
./Third/Lvgl/src/draw/lv_image_decoder.o 

C_DEPS += \
./Third/Lvgl/src/draw/lv_draw.d \
./Third/Lvgl/src/draw/lv_draw_arc.d \
./Third/Lvgl/src/draw/lv_draw_buf.d \
./Third/Lvgl/src/draw/lv_draw_image.d \
./Third/Lvgl/src/draw/lv_draw_label.d \
./Third/Lvgl/src/draw/lv_draw_line.d \
./Third/Lvgl/src/draw/lv_draw_mask.d \
./Third/Lvgl/src/draw/lv_draw_rect.d \
./Third/Lvgl/src/draw/lv_draw_triangle.d \
./Third/Lvgl/src/draw/lv_draw_vector.d \
./Third/Lvgl/src/draw/lv_image_buf.d \
./Third/Lvgl/src/draw/lv_image_decoder.d 


# Each subdirectory must supply rules for building sources it contributes
Third/Lvgl/src/draw/%.o Third/Lvgl/src/draw/%.su Third/Lvgl/src/draw/%.cyclo: ../Third/Lvgl/src/draw/%.c Third/Lvgl/src/draw/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m0plus -std=gnu11 -g3 -DDEBUG -DLV_CONF_INCLUDE_SIMPLE -DNUCLEO_G070RB -DSTM32G070RBTx -DSTM32 -DSTM32G0 -c -I../Inc -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third/Display" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/core" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/display" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/draw" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/drivers" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/font" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/indev" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/layouts" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/libs" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/misc" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/osal" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/others" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/stdlib" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/themes" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/tick" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/widgets" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/CMSIS/Core_M0" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third/ST7789V" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/Gpio" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/RCC" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/Spi" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/include" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/GCC" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/GCC/ARM_CM0" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/MemMang" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/CMSIS" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/ST" -Og -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfloat-abi=soft -mthumb -o "$@"

clean: clean-Third-2f-Lvgl-2f-src-2f-draw

clean-Third-2f-Lvgl-2f-src-2f-draw:
	-$(RM) ./Third/Lvgl/src/draw/lv_draw.cyclo ./Third/Lvgl/src/draw/lv_draw.d ./Third/Lvgl/src/draw/lv_draw.o ./Third/Lvgl/src/draw/lv_draw.su ./Third/Lvgl/src/draw/lv_draw_arc.cyclo ./Third/Lvgl/src/draw/lv_draw_arc.d ./Third/Lvgl/src/draw/lv_draw_arc.o ./Third/Lvgl/src/draw/lv_draw_arc.su ./Third/Lvgl/src/draw/lv_draw_buf.cyclo ./Third/Lvgl/src/draw/lv_draw_buf.d ./Third/Lvgl/src/draw/lv_draw_buf.o ./Third/Lvgl/src/draw/lv_draw_buf.su ./Third/Lvgl/src/draw/lv_draw_image.cyclo ./Third/Lvgl/src/draw/lv_draw_image.d ./Third/Lvgl/src/draw/lv_draw_image.o ./Third/Lvgl/src/draw/lv_draw_image.su ./Third/Lvgl/src/draw/lv_draw_label.cyclo ./Third/Lvgl/src/draw/lv_draw_label.d ./Third/Lvgl/src/draw/lv_draw_label.o ./Third/Lvgl/src/draw/lv_draw_label.su ./Third/Lvgl/src/draw/lv_draw_line.cyclo ./Third/Lvgl/src/draw/lv_draw_line.d ./Third/Lvgl/src/draw/lv_draw_line.o ./Third/Lvgl/src/draw/lv_draw_line.su ./Third/Lvgl/src/draw/lv_draw_mask.cyclo ./Third/Lvgl/src/draw/lv_draw_mask.d ./Third/Lvgl/src/draw/lv_draw_mask.o ./Third/Lvgl/src/draw/lv_draw_mask.su ./Third/Lvgl/src/draw/lv_draw_rect.cyclo ./Third/Lvgl/src/draw/lv_draw_rect.d ./Third/Lvgl/src/draw/lv_draw_rect.o ./Third/Lvgl/src/draw/lv_draw_rect.su ./Third/Lvgl/src/draw/lv_draw_triangle.cyclo ./Third/Lvgl/src/draw/lv_draw_triangle.d ./Third/Lvgl/src/draw/lv_draw_triangle.o ./Third/Lvgl/src/draw/lv_draw_triangle.su ./Third/Lvgl/src/draw/lv_draw_vector.cyclo ./Third/Lvgl/src/draw/lv_draw_vector.d ./Third/Lvgl/src/draw/lv_draw_vector.o ./Third/Lvgl/src/draw/lv_draw_vector.su ./Third/Lvgl/src/draw/lv_image_buf.cyclo ./Third/Lvgl/src/draw/lv_image_buf.d ./Third/Lvgl/src/draw/lv_image_buf.o ./Third/Lvgl/src/draw/lv_image_buf.su ./Third/Lvgl/src/draw/lv_image_decoder.cyclo ./Third/Lvgl/src/draw/lv_image_decoder.d ./Third/Lvgl/src/draw/lv_image_decoder.o ./Third/Lvgl/src/draw/lv_image_decoder.su

.PHONY: clean-Third-2f-Lvgl-2f-src-2f-draw

