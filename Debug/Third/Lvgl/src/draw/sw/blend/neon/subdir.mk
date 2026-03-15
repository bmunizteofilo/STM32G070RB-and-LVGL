################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
S_UPPER_SRCS += \
../Third/Lvgl/src/draw/sw/blend/neon/lv_blend_neon.S 

OBJS += \
./Third/Lvgl/src/draw/sw/blend/neon/lv_blend_neon.o 

S_UPPER_DEPS += \
./Third/Lvgl/src/draw/sw/blend/neon/lv_blend_neon.d 


# Each subdirectory must supply rules for building sources it contributes
Third/Lvgl/src/draw/sw/blend/neon/%.o: ../Third/Lvgl/src/draw/sw/blend/neon/%.S Third/Lvgl/src/draw/sw/blend/neon/subdir.mk
	arm-none-eabi-gcc -mcpu=cortex-m0plus -g3 -DDEBUG -c -x assembler-with-cpp -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfloat-abi=soft -mthumb -o "$@" "$<"

clean: clean-Third-2f-Lvgl-2f-src-2f-draw-2f-sw-2f-blend-2f-neon

clean-Third-2f-Lvgl-2f-src-2f-draw-2f-sw-2f-blend-2f-neon:
	-$(RM) ./Third/Lvgl/src/draw/sw/blend/neon/lv_blend_neon.d ./Third/Lvgl/src/draw/sw/blend/neon/lv_blend_neon.o

.PHONY: clean-Third-2f-Lvgl-2f-src-2f-draw-2f-sw-2f-blend-2f-neon

