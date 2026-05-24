# STM32H747I_DISCO_LCD_with_IOC

A minimal, ready-to-use base project for initializing and testing the LCD on the **STM32H747I Discovery** board. 

Setting up the display peripherals (LTDC, FMC, SDRAM, etc.) from scratch can be time-consuming. This repository provides a fully working boilerplate, allowing you to bypass the hardware configuration phase and jump straight into application development or UI design.

## ✨ Key Features

* **Pre-Configured `.ioc` File:** The core of this repository is the STM32CubeMX `.ioc` file. It contains the exact pinouts, clock configurations, and peripheral setups required to drive the onboard LCD.
* **Dual-Core Ready:** Configured appropriately for the STM32H7 architecture.
* **Clean Slate:** Contains only the necessary initialization code to turn on the display, making it the perfect starting point for custom GUI projects (e.g., TouchGFX, LVGL, or custom bare-metal graphics).

## 🛠 Prerequisites

To use this project, you will need:
* **Hardware:** STM32H747I-DISCO Development Board.
* **Software:** [STM32CubeIDE](https://www.st.com/en/development-tools/stm32cubeide.html) (or STM32CubeMX paired with your preferred IDE like Keil/IAR).

## 🚀 How to Use the `.ioc` Template

Instead of starting a new project from scratch, you can use this repository as a template for your own display-based applications:

1. **Clone the repository:**
   ```bash
   git clone [https://github.com/kdugad1504/STM32H747I_DISCO_LCD_with_IOC.git]

2. **Open the Project:**
   Launch STM32CubeIDE and open the cloned directory as an existing workspace/project.
3. **Modify the `.ioc` file (Optional):**
   Double-click the `.ioc` file to open the STM32CubeMX perspective. You can now add additional peripherals (like I2C for touch, ADC for sensors, or UART for debugging) without losing the complex LCD configuration.
4. **Generate Code:**
   If you made changes in CubeMX, click **Save** or **Generate Code** (Alt+K) to update the project files.
5. **Build and Flash:**
   Build the project and flash it to your Discovery board to ensure the display initializes correctly before adding your custom application logic.

## 📁 Project Structure

* `Core/` - Contains the main application code (`main.c`), system setup, and interrupt handlers.
* `Drivers/` - HAL library files and CMSIS.
* `*.ioc` - The STM32CubeMX configuration file containing the hardware setup.

## 🤝 Contributing

If you find ways to optimize the clock tree or streamline the initialization sequence further, feel free to open an issue or submit a pull request!

