################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Third/Lvgl/src/misc/lv_anim.c \
../Third/Lvgl/src/misc/lv_anim_timeline.c \
../Third/Lvgl/src/misc/lv_area.c \
../Third/Lvgl/src/misc/lv_array.c \
../Third/Lvgl/src/misc/lv_async.c \
../Third/Lvgl/src/misc/lv_bidi.c \
../Third/Lvgl/src/misc/lv_color.c \
../Third/Lvgl/src/misc/lv_color_op.c \
../Third/Lvgl/src/misc/lv_event.c \
../Third/Lvgl/src/misc/lv_fs.c \
../Third/Lvgl/src/misc/lv_ll.c \
../Third/Lvgl/src/misc/lv_log.c \
../Third/Lvgl/src/misc/lv_lru.c \
../Third/Lvgl/src/misc/lv_math.c \
../Third/Lvgl/src/misc/lv_palette.c \
../Third/Lvgl/src/misc/lv_profiler_builtin.c \
../Third/Lvgl/src/misc/lv_rb.c \
../Third/Lvgl/src/misc/lv_style.c \
../Third/Lvgl/src/misc/lv_style_gen.c \
../Third/Lvgl/src/misc/lv_templ.c \
../Third/Lvgl/src/misc/lv_text.c \
../Third/Lvgl/src/misc/lv_text_ap.c \
../Third/Lvgl/src/misc/lv_timer.c \
../Third/Lvgl/src/misc/lv_utils.c 

OBJS += \
./Third/Lvgl/src/misc/lv_anim.o \
./Third/Lvgl/src/misc/lv_anim_timeline.o \
./Third/Lvgl/src/misc/lv_area.o \
./Third/Lvgl/src/misc/lv_array.o \
./Third/Lvgl/src/misc/lv_async.o \
./Third/Lvgl/src/misc/lv_bidi.o \
./Third/Lvgl/src/misc/lv_color.o \
./Third/Lvgl/src/misc/lv_color_op.o \
./Third/Lvgl/src/misc/lv_event.o \
./Third/Lvgl/src/misc/lv_fs.o \
./Third/Lvgl/src/misc/lv_ll.o \
./Third/Lvgl/src/misc/lv_log.o \
./Third/Lvgl/src/misc/lv_lru.o \
./Third/Lvgl/src/misc/lv_math.o \
./Third/Lvgl/src/misc/lv_palette.o \
./Third/Lvgl/src/misc/lv_profiler_builtin.o \
./Third/Lvgl/src/misc/lv_rb.o \
./Third/Lvgl/src/misc/lv_style.o \
./Third/Lvgl/src/misc/lv_style_gen.o \
./Third/Lvgl/src/misc/lv_templ.o \
./Third/Lvgl/src/misc/lv_text.o \
./Third/Lvgl/src/misc/lv_text_ap.o \
./Third/Lvgl/src/misc/lv_timer.o \
./Third/Lvgl/src/misc/lv_utils.o 

C_DEPS += \
./Third/Lvgl/src/misc/lv_anim.d \
./Third/Lvgl/src/misc/lv_anim_timeline.d \
./Third/Lvgl/src/misc/lv_area.d \
./Third/Lvgl/src/misc/lv_array.d \
./Third/Lvgl/src/misc/lv_async.d \
./Third/Lvgl/src/misc/lv_bidi.d \
./Third/Lvgl/src/misc/lv_color.d \
./Third/Lvgl/src/misc/lv_color_op.d \
./Third/Lvgl/src/misc/lv_event.d \
./Third/Lvgl/src/misc/lv_fs.d \
./Third/Lvgl/src/misc/lv_ll.d \
./Third/Lvgl/src/misc/lv_log.d \
./Third/Lvgl/src/misc/lv_lru.d \
./Third/Lvgl/src/misc/lv_math.d \
./Third/Lvgl/src/misc/lv_palette.d \
./Third/Lvgl/src/misc/lv_profiler_builtin.d \
./Third/Lvgl/src/misc/lv_rb.d \
./Third/Lvgl/src/misc/lv_style.d \
./Third/Lvgl/src/misc/lv_style_gen.d \
./Third/Lvgl/src/misc/lv_templ.d \
./Third/Lvgl/src/misc/lv_text.d \
./Third/Lvgl/src/misc/lv_text_ap.d \
./Third/Lvgl/src/misc/lv_timer.d \
./Third/Lvgl/src/misc/lv_utils.d 


# Each subdirectory must supply rules for building sources it contributes
Third/Lvgl/src/misc/%.o Third/Lvgl/src/misc/%.su Third/Lvgl/src/misc/%.cyclo: ../Third/Lvgl/src/misc/%.c Third/Lvgl/src/misc/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m0plus -std=gnu11 -g3 -DDEBUG -DLV_CONF_INCLUDE_SIMPLE -DNUCLEO_G070RB -DSTM32G070RBTx -DSTM32 -DSTM32G0 -c -I../Inc -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third/Display" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/core" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/display" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/draw" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/drivers" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/font" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/indev" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/layouts" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/libs" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/misc" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/osal" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/others" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/stdlib" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/themes" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/tick" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/widgets" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/CMSIS/Core_M0" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third/ST7789V" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/Gpio" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/RCC" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/Spi" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/include" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/GCC" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/GCC/ARM_CM0" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/MemMang" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/CMSIS" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/ST" -Og -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfloat-abi=soft -mthumb -o "$@"

clean: clean-Third-2f-Lvgl-2f-src-2f-misc

clean-Third-2f-Lvgl-2f-src-2f-misc:
	-$(RM) ./Third/Lvgl/src/misc/lv_anim.cyclo ./Third/Lvgl/src/misc/lv_anim.d ./Third/Lvgl/src/misc/lv_anim.o ./Third/Lvgl/src/misc/lv_anim.su ./Third/Lvgl/src/misc/lv_anim_timeline.cyclo ./Third/Lvgl/src/misc/lv_anim_timeline.d ./Third/Lvgl/src/misc/lv_anim_timeline.o ./Third/Lvgl/src/misc/lv_anim_timeline.su ./Third/Lvgl/src/misc/lv_area.cyclo ./Third/Lvgl/src/misc/lv_area.d ./Third/Lvgl/src/misc/lv_area.o ./Third/Lvgl/src/misc/lv_area.su ./Third/Lvgl/src/misc/lv_array.cyclo ./Third/Lvgl/src/misc/lv_array.d ./Third/Lvgl/src/misc/lv_array.o ./Third/Lvgl/src/misc/lv_array.su ./Third/Lvgl/src/misc/lv_async.cyclo ./Third/Lvgl/src/misc/lv_async.d ./Third/Lvgl/src/misc/lv_async.o ./Third/Lvgl/src/misc/lv_async.su ./Third/Lvgl/src/misc/lv_bidi.cyclo ./Third/Lvgl/src/misc/lv_bidi.d ./Third/Lvgl/src/misc/lv_bidi.o ./Third/Lvgl/src/misc/lv_bidi.su ./Third/Lvgl/src/misc/lv_color.cyclo ./Third/Lvgl/src/misc/lv_color.d ./Third/Lvgl/src/misc/lv_color.o ./Third/Lvgl/src/misc/lv_color.su ./Third/Lvgl/src/misc/lv_color_op.cyclo ./Third/Lvgl/src/misc/lv_color_op.d ./Third/Lvgl/src/misc/lv_color_op.o ./Third/Lvgl/src/misc/lv_color_op.su ./Third/Lvgl/src/misc/lv_event.cyclo ./Third/Lvgl/src/misc/lv_event.d ./Third/Lvgl/src/misc/lv_event.o ./Third/Lvgl/src/misc/lv_event.su ./Third/Lvgl/src/misc/lv_fs.cyclo ./Third/Lvgl/src/misc/lv_fs.d ./Third/Lvgl/src/misc/lv_fs.o ./Third/Lvgl/src/misc/lv_fs.su ./Third/Lvgl/src/misc/lv_ll.cyclo ./Third/Lvgl/src/misc/lv_ll.d ./Third/Lvgl/src/misc/lv_ll.o ./Third/Lvgl/src/misc/lv_ll.su ./Third/Lvgl/src/misc/lv_log.cyclo ./Third/Lvgl/src/misc/lv_log.d ./Third/Lvgl/src/misc/lv_log.o ./Third/Lvgl/src/misc/lv_log.su ./Third/Lvgl/src/misc/lv_lru.cyclo ./Third/Lvgl/src/misc/lv_lru.d ./Third/Lvgl/src/misc/lv_lru.o ./Third/Lvgl/src/misc/lv_lru.su ./Third/Lvgl/src/misc/lv_math.cyclo ./Third/Lvgl/src/misc/lv_math.d ./Third/Lvgl/src/misc/lv_math.o ./Third/Lvgl/src/misc/lv_math.su ./Third/Lvgl/src/misc/lv_palette.cyclo ./Third/Lvgl/src/misc/lv_palette.d ./Third/Lvgl/src/misc/lv_palette.o ./Third/Lvgl/src/misc/lv_palette.su ./Third/Lvgl/src/misc/lv_profiler_builtin.cyclo ./Third/Lvgl/src/misc/lv_profiler_builtin.d ./Third/Lvgl/src/misc/lv_profiler_builtin.o ./Third/Lvgl/src/misc/lv_profiler_builtin.su ./Third/Lvgl/src/misc/lv_rb.cyclo ./Third/Lvgl/src/misc/lv_rb.d ./Third/Lvgl/src/misc/lv_rb.o ./Third/Lvgl/src/misc/lv_rb.su ./Third/Lvgl/src/misc/lv_style.cyclo ./Third/Lvgl/src/misc/lv_style.d ./Third/Lvgl/src/misc/lv_style.o ./Third/Lvgl/src/misc/lv_style.su ./Third/Lvgl/src/misc/lv_style_gen.cyclo ./Third/Lvgl/src/misc/lv_style_gen.d ./Third/Lvgl/src/misc/lv_style_gen.o ./Third/Lvgl/src/misc/lv_style_gen.su ./Third/Lvgl/src/misc/lv_templ.cyclo ./Third/Lvgl/src/misc/lv_templ.d ./Third/Lvgl/src/misc/lv_templ.o ./Third/Lvgl/src/misc/lv_templ.su ./Third/Lvgl/src/misc/lv_text.cyclo ./Third/Lvgl/src/misc/lv_text.d ./Third/Lvgl/src/misc/lv_text.o ./Third/Lvgl/src/misc/lv_text.su ./Third/Lvgl/src/misc/lv_text_ap.cyclo ./Third/Lvgl/src/misc/lv_text_ap.d ./Third/Lvgl/src/misc/lv_text_ap.o ./Third/Lvgl/src/misc/lv_text_ap.su ./Third/Lvgl/src/misc/lv_timer.cyclo ./Third/Lvgl/src/misc/lv_timer.d ./Third/Lvgl/src/misc/lv_timer.o ./Third/Lvgl/src/misc/lv_timer.su ./Third/Lvgl/src/misc/lv_utils.cyclo ./Third/Lvgl/src/misc/lv_utils.d ./Third/Lvgl/src/misc/lv_utils.o ./Third/Lvgl/src/misc/lv_utils.su

.PHONY: clean-Third-2f-Lvgl-2f-src-2f-misc

