################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Third/Lvgl/src/core/lv_group.c \
../Third/Lvgl/src/core/lv_obj.c \
../Third/Lvgl/src/core/lv_obj_class.c \
../Third/Lvgl/src/core/lv_obj_draw.c \
../Third/Lvgl/src/core/lv_obj_event.c \
../Third/Lvgl/src/core/lv_obj_id_builtin.c \
../Third/Lvgl/src/core/lv_obj_pos.c \
../Third/Lvgl/src/core/lv_obj_property.c \
../Third/Lvgl/src/core/lv_obj_scroll.c \
../Third/Lvgl/src/core/lv_obj_style.c \
../Third/Lvgl/src/core/lv_obj_style_gen.c \
../Third/Lvgl/src/core/lv_obj_tree.c \
../Third/Lvgl/src/core/lv_refr.c 

OBJS += \
./Third/Lvgl/src/core/lv_group.o \
./Third/Lvgl/src/core/lv_obj.o \
./Third/Lvgl/src/core/lv_obj_class.o \
./Third/Lvgl/src/core/lv_obj_draw.o \
./Third/Lvgl/src/core/lv_obj_event.o \
./Third/Lvgl/src/core/lv_obj_id_builtin.o \
./Third/Lvgl/src/core/lv_obj_pos.o \
./Third/Lvgl/src/core/lv_obj_property.o \
./Third/Lvgl/src/core/lv_obj_scroll.o \
./Third/Lvgl/src/core/lv_obj_style.o \
./Third/Lvgl/src/core/lv_obj_style_gen.o \
./Third/Lvgl/src/core/lv_obj_tree.o \
./Third/Lvgl/src/core/lv_refr.o 

C_DEPS += \
./Third/Lvgl/src/core/lv_group.d \
./Third/Lvgl/src/core/lv_obj.d \
./Third/Lvgl/src/core/lv_obj_class.d \
./Third/Lvgl/src/core/lv_obj_draw.d \
./Third/Lvgl/src/core/lv_obj_event.d \
./Third/Lvgl/src/core/lv_obj_id_builtin.d \
./Third/Lvgl/src/core/lv_obj_pos.d \
./Third/Lvgl/src/core/lv_obj_property.d \
./Third/Lvgl/src/core/lv_obj_scroll.d \
./Third/Lvgl/src/core/lv_obj_style.d \
./Third/Lvgl/src/core/lv_obj_style_gen.d \
./Third/Lvgl/src/core/lv_obj_tree.d \
./Third/Lvgl/src/core/lv_refr.d 


# Each subdirectory must supply rules for building sources it contributes
Third/Lvgl/src/core/%.o Third/Lvgl/src/core/%.su Third/Lvgl/src/core/%.cyclo: ../Third/Lvgl/src/core/%.c Third/Lvgl/src/core/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m0plus -std=gnu11 -g3 -DDEBUG -DLV_CONF_INCLUDE_SIMPLE -DNUCLEO_G070RB -DSTM32G070RBTx -DSTM32 -DSTM32G0 -c -I../Inc -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third/Display" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/core" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/display" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/draw" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/drivers" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/font" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/indev" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/layouts" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/libs" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/misc" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/osal" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/others" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/stdlib" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/themes" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/tick" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/widgets" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/CMSIS/Core_M0" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third/ST7789V" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/Gpio" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/RCC" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/Spi" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/include" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/GCC" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/GCC/ARM_CM0" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/MemMang" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/CMSIS" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/ST" -Og -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfloat-abi=soft -mthumb -o "$@"

clean: clean-Third-2f-Lvgl-2f-src-2f-core

clean-Third-2f-Lvgl-2f-src-2f-core:
	-$(RM) ./Third/Lvgl/src/core/lv_group.cyclo ./Third/Lvgl/src/core/lv_group.d ./Third/Lvgl/src/core/lv_group.o ./Third/Lvgl/src/core/lv_group.su ./Third/Lvgl/src/core/lv_obj.cyclo ./Third/Lvgl/src/core/lv_obj.d ./Third/Lvgl/src/core/lv_obj.o ./Third/Lvgl/src/core/lv_obj.su ./Third/Lvgl/src/core/lv_obj_class.cyclo ./Third/Lvgl/src/core/lv_obj_class.d ./Third/Lvgl/src/core/lv_obj_class.o ./Third/Lvgl/src/core/lv_obj_class.su ./Third/Lvgl/src/core/lv_obj_draw.cyclo ./Third/Lvgl/src/core/lv_obj_draw.d ./Third/Lvgl/src/core/lv_obj_draw.o ./Third/Lvgl/src/core/lv_obj_draw.su ./Third/Lvgl/src/core/lv_obj_event.cyclo ./Third/Lvgl/src/core/lv_obj_event.d ./Third/Lvgl/src/core/lv_obj_event.o ./Third/Lvgl/src/core/lv_obj_event.su ./Third/Lvgl/src/core/lv_obj_id_builtin.cyclo ./Third/Lvgl/src/core/lv_obj_id_builtin.d ./Third/Lvgl/src/core/lv_obj_id_builtin.o ./Third/Lvgl/src/core/lv_obj_id_builtin.su ./Third/Lvgl/src/core/lv_obj_pos.cyclo ./Third/Lvgl/src/core/lv_obj_pos.d ./Third/Lvgl/src/core/lv_obj_pos.o ./Third/Lvgl/src/core/lv_obj_pos.su ./Third/Lvgl/src/core/lv_obj_property.cyclo ./Third/Lvgl/src/core/lv_obj_property.d ./Third/Lvgl/src/core/lv_obj_property.o ./Third/Lvgl/src/core/lv_obj_property.su ./Third/Lvgl/src/core/lv_obj_scroll.cyclo ./Third/Lvgl/src/core/lv_obj_scroll.d ./Third/Lvgl/src/core/lv_obj_scroll.o ./Third/Lvgl/src/core/lv_obj_scroll.su ./Third/Lvgl/src/core/lv_obj_style.cyclo ./Third/Lvgl/src/core/lv_obj_style.d ./Third/Lvgl/src/core/lv_obj_style.o ./Third/Lvgl/src/core/lv_obj_style.su ./Third/Lvgl/src/core/lv_obj_style_gen.cyclo ./Third/Lvgl/src/core/lv_obj_style_gen.d ./Third/Lvgl/src/core/lv_obj_style_gen.o ./Third/Lvgl/src/core/lv_obj_style_gen.su ./Third/Lvgl/src/core/lv_obj_tree.cyclo ./Third/Lvgl/src/core/lv_obj_tree.d ./Third/Lvgl/src/core/lv_obj_tree.o ./Third/Lvgl/src/core/lv_obj_tree.su ./Third/Lvgl/src/core/lv_refr.cyclo ./Third/Lvgl/src/core/lv_refr.d ./Third/Lvgl/src/core/lv_refr.o ./Third/Lvgl/src/core/lv_refr.su

.PHONY: clean-Third-2f-Lvgl-2f-src-2f-core

