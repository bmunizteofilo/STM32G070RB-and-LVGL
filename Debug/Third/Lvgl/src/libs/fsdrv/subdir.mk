################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../Third/Lvgl/src/libs/fsdrv/lv_fs_cbfs.c \
../Third/Lvgl/src/libs/fsdrv/lv_fs_fatfs.c \
../Third/Lvgl/src/libs/fsdrv/lv_fs_memfs.c \
../Third/Lvgl/src/libs/fsdrv/lv_fs_posix.c \
../Third/Lvgl/src/libs/fsdrv/lv_fs_stdio.c \
../Third/Lvgl/src/libs/fsdrv/lv_fs_win32.c 

OBJS += \
./Third/Lvgl/src/libs/fsdrv/lv_fs_cbfs.o \
./Third/Lvgl/src/libs/fsdrv/lv_fs_fatfs.o \
./Third/Lvgl/src/libs/fsdrv/lv_fs_memfs.o \
./Third/Lvgl/src/libs/fsdrv/lv_fs_posix.o \
./Third/Lvgl/src/libs/fsdrv/lv_fs_stdio.o \
./Third/Lvgl/src/libs/fsdrv/lv_fs_win32.o 

C_DEPS += \
./Third/Lvgl/src/libs/fsdrv/lv_fs_cbfs.d \
./Third/Lvgl/src/libs/fsdrv/lv_fs_fatfs.d \
./Third/Lvgl/src/libs/fsdrv/lv_fs_memfs.d \
./Third/Lvgl/src/libs/fsdrv/lv_fs_posix.d \
./Third/Lvgl/src/libs/fsdrv/lv_fs_stdio.d \
./Third/Lvgl/src/libs/fsdrv/lv_fs_win32.d 


# Each subdirectory must supply rules for building sources it contributes
Third/Lvgl/src/libs/fsdrv/%.o Third/Lvgl/src/libs/fsdrv/%.su Third/Lvgl/src/libs/fsdrv/%.cyclo: ../Third/Lvgl/src/libs/fsdrv/%.c Third/Lvgl/src/libs/fsdrv/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m0plus -std=gnu11 -g3 -DDEBUG -DLV_CONF_INCLUDE_SIMPLE -DNUCLEO_G070RB -DSTM32G070RBTx -DSTM32 -DSTM32G0 -c -I../Inc -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third/Display" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/core" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/display" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/draw" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/drivers" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/font" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/indev" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/layouts" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/libs" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/misc" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/osal" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/others" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/stdlib" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/themes" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/tick" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/Lvgl/src/widgets" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/CMSIS/Core_M0" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Third/ST7789V" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/Gpio" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/RCC" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals/Spi" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/include" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/GCC" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/GCC/ARM_CM0" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Third/FreeRTOS/portable/MemMang" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/CMSIS" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/Peripherals" -I"C:/Users/Bruno/STM32CubeIDE/Workspace_drivers_f070/stm32g0_display/Drivers/ST" -Og -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfloat-abi=soft -mthumb -o "$@"

clean: clean-Third-2f-Lvgl-2f-src-2f-libs-2f-fsdrv

clean-Third-2f-Lvgl-2f-src-2f-libs-2f-fsdrv:
	-$(RM) ./Third/Lvgl/src/libs/fsdrv/lv_fs_cbfs.cyclo ./Third/Lvgl/src/libs/fsdrv/lv_fs_cbfs.d ./Third/Lvgl/src/libs/fsdrv/lv_fs_cbfs.o ./Third/Lvgl/src/libs/fsdrv/lv_fs_cbfs.su ./Third/Lvgl/src/libs/fsdrv/lv_fs_fatfs.cyclo ./Third/Lvgl/src/libs/fsdrv/lv_fs_fatfs.d ./Third/Lvgl/src/libs/fsdrv/lv_fs_fatfs.o ./Third/Lvgl/src/libs/fsdrv/lv_fs_fatfs.su ./Third/Lvgl/src/libs/fsdrv/lv_fs_memfs.cyclo ./Third/Lvgl/src/libs/fsdrv/lv_fs_memfs.d ./Third/Lvgl/src/libs/fsdrv/lv_fs_memfs.o ./Third/Lvgl/src/libs/fsdrv/lv_fs_memfs.su ./Third/Lvgl/src/libs/fsdrv/lv_fs_posix.cyclo ./Third/Lvgl/src/libs/fsdrv/lv_fs_posix.d ./Third/Lvgl/src/libs/fsdrv/lv_fs_posix.o ./Third/Lvgl/src/libs/fsdrv/lv_fs_posix.su ./Third/Lvgl/src/libs/fsdrv/lv_fs_stdio.cyclo ./Third/Lvgl/src/libs/fsdrv/lv_fs_stdio.d ./Third/Lvgl/src/libs/fsdrv/lv_fs_stdio.o ./Third/Lvgl/src/libs/fsdrv/lv_fs_stdio.su ./Third/Lvgl/src/libs/fsdrv/lv_fs_win32.cyclo ./Third/Lvgl/src/libs/fsdrv/lv_fs_win32.d ./Third/Lvgl/src/libs/fsdrv/lv_fs_win32.o ./Third/Lvgl/src/libs/fsdrv/lv_fs_win32.su

.PHONY: clean-Third-2f-Lvgl-2f-src-2f-libs-2f-fsdrv

