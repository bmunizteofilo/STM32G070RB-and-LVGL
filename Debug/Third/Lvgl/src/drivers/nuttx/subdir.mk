################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Third/Lvgl/src/drivers/nuttx/lv_nuttx_cache.c \
../Third/Lvgl/src/drivers/nuttx/lv_nuttx_entry.c \
../Third/Lvgl/src/drivers/nuttx/lv_nuttx_fbdev.c \
../Third/Lvgl/src/drivers/nuttx/lv_nuttx_lcd.c \
../Third/Lvgl/src/drivers/nuttx/lv_nuttx_libuv.c \
../Third/Lvgl/src/drivers/nuttx/lv_nuttx_profiler.c \
../Third/Lvgl/src/drivers/nuttx/lv_nuttx_touchscreen.c 

OBJS += \
./Third/Lvgl/src/drivers/nuttx/lv_nuttx_cache.o \
./Third/Lvgl/src/drivers/nuttx/lv_nuttx_entry.o \
./Third/Lvgl/src/drivers/nuttx/lv_nuttx_fbdev.o \
./Third/Lvgl/src/drivers/nuttx/lv_nuttx_lcd.o \
./Third/Lvgl/src/drivers/nuttx/lv_nuttx_libuv.o \
./Third/Lvgl/src/drivers/nuttx/lv_nuttx_profiler.o \
./Third/Lvgl/src/drivers/nuttx/lv_nuttx_touchscreen.o 

C_DEPS += \
./Third/Lvgl/src/drivers/nuttx/lv_nuttx_cache.d \
./Third/Lvgl/src/drivers/nuttx/lv_nuttx_entry.d \
./Third/Lvgl/src/drivers/nuttx/lv_nuttx_fbdev.d \
./Third/Lvgl/src/drivers/nuttx/lv_nuttx_lcd.d \
./Third/Lvgl/src/drivers/nuttx/lv_nuttx_libuv.d \
./Third/Lvgl/src/drivers/nuttx/lv_nuttx_profiler.d \
./Third/Lvgl/src/drivers/nuttx/lv_nuttx_touchscreen.d 


# Each subdirectory must supply rules for building sources it contributes
Third/Lvgl/src/drivers/nuttx/%.o Third/Lvgl/src/drivers/nuttx/%.su Third/Lvgl/src/drivers/nuttx/%.cyclo: ../Third/Lvgl/src/drivers/nuttx/%.c Third/Lvgl/src/drivers/nuttx/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m0plus -std=gnu11 -g3 -DDEBUG -DLV_CONF_INCLUDE_SIMPLE -DNUCLEO_G070RB -DSTM32G070RBTx -DSTM32 -DSTM32G0 -c -I../Inc -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third/Display" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/core" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/display" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/draw" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/drivers" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/font" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/indev" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/layouts" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/libs" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/misc" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/osal" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/others" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/stdlib" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/themes" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/tick" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/widgets" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/CMSIS/Core_M0" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third/ST7789V" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/Gpio" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/RCC" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/Spi" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/include" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/GCC" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/GCC/ARM_CM0" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/MemMang" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/CMSIS" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/ST" -Og -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfloat-abi=soft -mthumb -o "$@"

clean: clean-Third-2f-Lvgl-2f-src-2f-drivers-2f-nuttx

clean-Third-2f-Lvgl-2f-src-2f-drivers-2f-nuttx:
	-$(RM) ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_cache.cyclo ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_cache.d ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_cache.o ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_cache.su ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_entry.cyclo ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_entry.d ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_entry.o ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_entry.su ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_fbdev.cyclo ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_fbdev.d ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_fbdev.o ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_fbdev.su ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_lcd.cyclo ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_lcd.d ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_lcd.o ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_lcd.su ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_libuv.cyclo ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_libuv.d ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_libuv.o ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_libuv.su ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_profiler.cyclo ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_profiler.d ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_profiler.o ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_profiler.su ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_touchscreen.cyclo ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_touchscreen.d ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_touchscreen.o ./Third/Lvgl/src/drivers/nuttx/lv_nuttx_touchscreen.su

.PHONY: clean-Third-2f-Lvgl-2f-src-2f-drivers-2f-nuttx

