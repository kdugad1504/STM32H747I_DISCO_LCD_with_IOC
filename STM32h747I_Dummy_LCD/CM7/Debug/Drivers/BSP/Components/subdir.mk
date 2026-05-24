################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/LCD_DSI_VideoMode_SingleBuffer/Drivers/BSP/Components/adv7533/adv7533.c \
C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/LCD_DSI_VideoMode_SingleBuffer/Drivers/BSP/Components/adv7533/adv7533_reg.c \
C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/LCD_DSI_VideoMode_SingleBuffer/Drivers/BSP/Components/is42s32800j/is42s32800j.c \
C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/LCD_DSI_VideoMode_SingleBuffer/Drivers/BSP/Components/nt35510/nt35510.c \
C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/LCD_DSI_VideoMode_SingleBuffer/Drivers/BSP/Components/nt35510/nt35510_reg.c \
C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/LCD_DSI_VideoMode_SingleBuffer/Drivers/BSP/Components/otm8009a/otm8009a.c \
C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/LCD_DSI_VideoMode_SingleBuffer/Drivers/BSP/Components/otm8009a/otm8009a_reg.c 

OBJS += \
./Drivers/BSP/Components/adv7533.o \
./Drivers/BSP/Components/adv7533_reg.o \
./Drivers/BSP/Components/is42s32800j.o \
./Drivers/BSP/Components/nt35510.o \
./Drivers/BSP/Components/nt35510_reg.o \
./Drivers/BSP/Components/otm8009a.o \
./Drivers/BSP/Components/otm8009a_reg.o 

C_DEPS += \
./Drivers/BSP/Components/adv7533.d \
./Drivers/BSP/Components/adv7533_reg.d \
./Drivers/BSP/Components/is42s32800j.d \
./Drivers/BSP/Components/nt35510.d \
./Drivers/BSP/Components/nt35510_reg.d \
./Drivers/BSP/Components/otm8009a.d \
./Drivers/BSP/Components/otm8009a_reg.d 


# Each subdirectory must supply rules for building sources it contributes
Drivers/BSP/Components/adv7533.o: C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/LCD_DSI_VideoMode_SingleBuffer/Drivers/BSP/Components/adv7533/adv7533.c Drivers/BSP/Components/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m7 -std=gnu11 -g3 -DDEBUG -DCORE_CM7 -DUSE_HAL_DRIVER -DSTM32H747xx -DUSE_PWR_DIRECT_SMPS_SUPPLY -c -I"C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/STM32h747I_Dummy_LCD/CM7/Drivers/BSP/STM32H747I_DISCO" -I"C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/STM32h747I_Dummy_LCD/CM7/Drivers/BSP/Components" -I../../Drivers/STM32H7xx_HAL_Driver/Inc -I../../Drivers/CMSIS/Device/ST/STM32H7xx/Include -I../../Drivers/CMSIS/Include -I../Core/Inc -I../../Drivers/STM32H7xx_HAL_Driver/Inc/Legacy -I../X-CUBE-AI/App -I../X-CUBE-AI -I../../Middlewares/ST/AI/Inc -I../../Drivers/BSP/Components/is42s32800j -I../../Drivers/BSP/STM32H747I-DISCO -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@"
Drivers/BSP/Components/adv7533_reg.o: C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/LCD_DSI_VideoMode_SingleBuffer/Drivers/BSP/Components/adv7533/adv7533_reg.c Drivers/BSP/Components/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m7 -std=gnu11 -g3 -DDEBUG -DCORE_CM7 -DUSE_HAL_DRIVER -DSTM32H747xx -DUSE_PWR_DIRECT_SMPS_SUPPLY -c -I"C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/STM32h747I_Dummy_LCD/CM7/Drivers/BSP/STM32H747I_DISCO" -I"C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/STM32h747I_Dummy_LCD/CM7/Drivers/BSP/Components" -I../../Drivers/STM32H7xx_HAL_Driver/Inc -I../../Drivers/CMSIS/Device/ST/STM32H7xx/Include -I../../Drivers/CMSIS/Include -I../Core/Inc -I../../Drivers/STM32H7xx_HAL_Driver/Inc/Legacy -I../X-CUBE-AI/App -I../X-CUBE-AI -I../../Middlewares/ST/AI/Inc -I../../Drivers/BSP/Components/is42s32800j -I../../Drivers/BSP/STM32H747I-DISCO -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@"
Drivers/BSP/Components/is42s32800j.o: C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/LCD_DSI_VideoMode_SingleBuffer/Drivers/BSP/Components/is42s32800j/is42s32800j.c Drivers/BSP/Components/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m7 -std=gnu11 -g3 -DDEBUG -DCORE_CM7 -DUSE_HAL_DRIVER -DSTM32H747xx -DUSE_PWR_DIRECT_SMPS_SUPPLY -c -I"C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/STM32h747I_Dummy_LCD/CM7/Drivers/BSP/STM32H747I_DISCO" -I"C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/STM32h747I_Dummy_LCD/CM7/Drivers/BSP/Components" -I../../Drivers/STM32H7xx_HAL_Driver/Inc -I../../Drivers/CMSIS/Device/ST/STM32H7xx/Include -I../../Drivers/CMSIS/Include -I../Core/Inc -I../../Drivers/STM32H7xx_HAL_Driver/Inc/Legacy -I../X-CUBE-AI/App -I../X-CUBE-AI -I../../Middlewares/ST/AI/Inc -I../../Drivers/BSP/Components/is42s32800j -I../../Drivers/BSP/STM32H747I-DISCO -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@"
Drivers/BSP/Components/nt35510.o: C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/LCD_DSI_VideoMode_SingleBuffer/Drivers/BSP/Components/nt35510/nt35510.c Drivers/BSP/Components/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m7 -std=gnu11 -g3 -DDEBUG -DCORE_CM7 -DUSE_HAL_DRIVER -DSTM32H747xx -DUSE_PWR_DIRECT_SMPS_SUPPLY -c -I"C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/STM32h747I_Dummy_LCD/CM7/Drivers/BSP/STM32H747I_DISCO" -I"C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/STM32h747I_Dummy_LCD/CM7/Drivers/BSP/Components" -I../../Drivers/STM32H7xx_HAL_Driver/Inc -I../../Drivers/CMSIS/Device/ST/STM32H7xx/Include -I../../Drivers/CMSIS/Include -I../Core/Inc -I../../Drivers/STM32H7xx_HAL_Driver/Inc/Legacy -I../X-CUBE-AI/App -I../X-CUBE-AI -I../../Middlewares/ST/AI/Inc -I../../Drivers/BSP/Components/is42s32800j -I../../Drivers/BSP/STM32H747I-DISCO -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@"
Drivers/BSP/Components/nt35510_reg.o: C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/LCD_DSI_VideoMode_SingleBuffer/Drivers/BSP/Components/nt35510/nt35510_reg.c Drivers/BSP/Components/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m7 -std=gnu11 -g3 -DDEBUG -DCORE_CM7 -DUSE_HAL_DRIVER -DSTM32H747xx -DUSE_PWR_DIRECT_SMPS_SUPPLY -c -I"C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/STM32h747I_Dummy_LCD/CM7/Drivers/BSP/STM32H747I_DISCO" -I"C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/STM32h747I_Dummy_LCD/CM7/Drivers/BSP/Components" -I../../Drivers/STM32H7xx_HAL_Driver/Inc -I../../Drivers/CMSIS/Device/ST/STM32H7xx/Include -I../../Drivers/CMSIS/Include -I../Core/Inc -I../../Drivers/STM32H7xx_HAL_Driver/Inc/Legacy -I../X-CUBE-AI/App -I../X-CUBE-AI -I../../Middlewares/ST/AI/Inc -I../../Drivers/BSP/Components/is42s32800j -I../../Drivers/BSP/STM32H747I-DISCO -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@"
Drivers/BSP/Components/otm8009a.o: C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/LCD_DSI_VideoMode_SingleBuffer/Drivers/BSP/Components/otm8009a/otm8009a.c Drivers/BSP/Components/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m7 -std=gnu11 -g3 -DDEBUG -DCORE_CM7 -DUSE_HAL_DRIVER -DSTM32H747xx -DUSE_PWR_DIRECT_SMPS_SUPPLY -c -I"C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/STM32h747I_Dummy_LCD/CM7/Drivers/BSP/STM32H747I_DISCO" -I"C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/STM32h747I_Dummy_LCD/CM7/Drivers/BSP/Components" -I../../Drivers/STM32H7xx_HAL_Driver/Inc -I../../Drivers/CMSIS/Device/ST/STM32H7xx/Include -I../../Drivers/CMSIS/Include -I../Core/Inc -I../../Drivers/STM32H7xx_HAL_Driver/Inc/Legacy -I../X-CUBE-AI/App -I../X-CUBE-AI -I../../Middlewares/ST/AI/Inc -I../../Drivers/BSP/Components/is42s32800j -I../../Drivers/BSP/STM32H747I-DISCO -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@"
Drivers/BSP/Components/otm8009a_reg.o: C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/LCD_DSI_VideoMode_SingleBuffer/Drivers/BSP/Components/otm8009a/otm8009a_reg.c Drivers/BSP/Components/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m7 -std=gnu11 -g3 -DDEBUG -DCORE_CM7 -DUSE_HAL_DRIVER -DSTM32H747xx -DUSE_PWR_DIRECT_SMPS_SUPPLY -c -I"C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/STM32h747I_Dummy_LCD/CM7/Drivers/BSP/STM32H747I_DISCO" -I"C:/Users/ayush/STM32CubeIDE/workspace_1.17.0/STM32h747I_Dummy_LCD/CM7/Drivers/BSP/Components" -I../../Drivers/STM32H7xx_HAL_Driver/Inc -I../../Drivers/CMSIS/Device/ST/STM32H7xx/Include -I../../Drivers/CMSIS/Include -I../Core/Inc -I../../Drivers/STM32H7xx_HAL_Driver/Inc/Legacy -I../X-CUBE-AI/App -I../X-CUBE-AI -I../../Middlewares/ST/AI/Inc -I../../Drivers/BSP/Components/is42s32800j -I../../Drivers/BSP/STM32H747I-DISCO -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv5-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-Drivers-2f-BSP-2f-Components

clean-Drivers-2f-BSP-2f-Components:
	-$(RM) ./Drivers/BSP/Components/adv7533.cyclo ./Drivers/BSP/Components/adv7533.d ./Drivers/BSP/Components/adv7533.o ./Drivers/BSP/Components/adv7533.su ./Drivers/BSP/Components/adv7533_reg.cyclo ./Drivers/BSP/Components/adv7533_reg.d ./Drivers/BSP/Components/adv7533_reg.o ./Drivers/BSP/Components/adv7533_reg.su ./Drivers/BSP/Components/is42s32800j.cyclo ./Drivers/BSP/Components/is42s32800j.d ./Drivers/BSP/Components/is42s32800j.o ./Drivers/BSP/Components/is42s32800j.su ./Drivers/BSP/Components/nt35510.cyclo ./Drivers/BSP/Components/nt35510.d ./Drivers/BSP/Components/nt35510.o ./Drivers/BSP/Components/nt35510.su ./Drivers/BSP/Components/nt35510_reg.cyclo ./Drivers/BSP/Components/nt35510_reg.d ./Drivers/BSP/Components/nt35510_reg.o ./Drivers/BSP/Components/nt35510_reg.su ./Drivers/BSP/Components/otm8009a.cyclo ./Drivers/BSP/Components/otm8009a.d ./Drivers/BSP/Components/otm8009a.o ./Drivers/BSP/Components/otm8009a.su ./Drivers/BSP/Components/otm8009a_reg.cyclo ./Drivers/BSP/Components/otm8009a_reg.d ./Drivers/BSP/Components/otm8009a_reg.o ./Drivers/BSP/Components/otm8009a_reg.su

.PHONY: clean-Drivers-2f-BSP-2f-Components

