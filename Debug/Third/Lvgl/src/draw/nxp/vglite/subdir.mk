################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Third/Lvgl/src/draw/nxp/vglite/lv_draw_buf_vglite.c \
../Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite.c \
../Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_arc.c \
../Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_border.c \
../Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_fill.c \
../Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_img.c \
../Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_label.c \
../Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_layer.c \
../Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_line.c \
../Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_triangle.c \
../Third/Lvgl/src/draw/nxp/vglite/lv_vglite_buf.c \
../Third/Lvgl/src/draw/nxp/vglite/lv_vglite_matrix.c \
../Third/Lvgl/src/draw/nxp/vglite/lv_vglite_path.c \
../Third/Lvgl/src/draw/nxp/vglite/lv_vglite_utils.c 

OBJS += \
./Third/Lvgl/src/draw/nxp/vglite/lv_draw_buf_vglite.o \
./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite.o \
./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_arc.o \
./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_border.o \
./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_fill.o \
./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_img.o \
./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_label.o \
./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_layer.o \
./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_line.o \
./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_triangle.o \
./Third/Lvgl/src/draw/nxp/vglite/lv_vglite_buf.o \
./Third/Lvgl/src/draw/nxp/vglite/lv_vglite_matrix.o \
./Third/Lvgl/src/draw/nxp/vglite/lv_vglite_path.o \
./Third/Lvgl/src/draw/nxp/vglite/lv_vglite_utils.o 

C_DEPS += \
./Third/Lvgl/src/draw/nxp/vglite/lv_draw_buf_vglite.d \
./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite.d \
./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_arc.d \
./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_border.d \
./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_fill.d \
./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_img.d \
./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_label.d \
./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_layer.d \
./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_line.d \
./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_triangle.d \
./Third/Lvgl/src/draw/nxp/vglite/lv_vglite_buf.d \
./Third/Lvgl/src/draw/nxp/vglite/lv_vglite_matrix.d \
./Third/Lvgl/src/draw/nxp/vglite/lv_vglite_path.d \
./Third/Lvgl/src/draw/nxp/vglite/lv_vglite_utils.d 


# Each subdirectory must supply rules for building sources it contributes
Third/Lvgl/src/draw/nxp/vglite/%.o Third/Lvgl/src/draw/nxp/vglite/%.su Third/Lvgl/src/draw/nxp/vglite/%.cyclo: ../Third/Lvgl/src/draw/nxp/vglite/%.c Third/Lvgl/src/draw/nxp/vglite/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m0plus -std=gnu11 -g3 -DDEBUG -DLV_CONF_INCLUDE_SIMPLE -DNUCLEO_G070RB -DSTM32G070RBTx -DSTM32 -DSTM32G0 -c -I../Inc -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third/Display" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/core" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/display" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/draw" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/drivers" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/font" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/indev" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/layouts" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/libs" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/misc" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/osal" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/others" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/stdlib" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/themes" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/tick" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/widgets" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/CMSIS/Core_M0" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third/ST7789V" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/Gpio" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/RCC" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/Spi" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/include" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/GCC" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/GCC/ARM_CM0" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/MemMang" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/CMSIS" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/ST" -Og -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfloat-abi=soft -mthumb -o "$@"

clean: clean-Third-2f-Lvgl-2f-src-2f-draw-2f-nxp-2f-vglite

clean-Third-2f-Lvgl-2f-src-2f-draw-2f-nxp-2f-vglite:
	-$(RM) ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_buf_vglite.cyclo ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_buf_vglite.d ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_buf_vglite.o ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_buf_vglite.su ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite.cyclo ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite.d ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite.o ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite.su ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_arc.cyclo ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_arc.d ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_arc.o ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_arc.su ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_border.cyclo ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_border.d ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_border.o ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_border.su ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_fill.cyclo ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_fill.d ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_fill.o ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_fill.su ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_img.cyclo ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_img.d ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_img.o ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_img.su ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_label.cyclo ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_label.d ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_label.o ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_label.su ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_layer.cyclo ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_layer.d ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_layer.o ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_layer.su ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_line.cyclo ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_line.d ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_line.o ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_line.su ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_triangle.cyclo ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_triangle.d ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_triangle.o ./Third/Lvgl/src/draw/nxp/vglite/lv_draw_vglite_triangle.su ./Third/Lvgl/src/draw/nxp/vglite/lv_vglite_buf.cyclo ./Third/Lvgl/src/draw/nxp/vglite/lv_vglite_buf.d ./Third/Lvgl/src/draw/nxp/vglite/lv_vglite_buf.o ./Third/Lvgl/src/draw/nxp/vglite/lv_vglite_buf.su ./Third/Lvgl/src/draw/nxp/vglite/lv_vglite_matrix.cyclo ./Third/Lvgl/src/draw/nxp/vglite/lv_vglite_matrix.d ./Third/Lvgl/src/draw/nxp/vglite/lv_vglite_matrix.o ./Third/Lvgl/src/draw/nxp/vglite/lv_vglite_matrix.su ./Third/Lvgl/src/draw/nxp/vglite/lv_vglite_path.cyclo ./Third/Lvgl/src/draw/nxp/vglite/lv_vglite_path.d ./Third/Lvgl/src/draw/nxp/vglite/lv_vglite_path.o ./Third/Lvgl/src/draw/nxp/vglite/lv_vglite_path.su ./Third/Lvgl/src/draw/nxp/vglite/lv_vglite_utils.cyclo ./Third/Lvgl/src/draw/nxp/vglite/lv_vglite_utils.d ./Third/Lvgl/src/draw/nxp/vglite/lv_vglite_utils.o ./Third/Lvgl/src/draw/nxp/vglite/lv_vglite_utils.su

.PHONY: clean-Third-2f-Lvgl-2f-src-2f-draw-2f-nxp-2f-vglite

