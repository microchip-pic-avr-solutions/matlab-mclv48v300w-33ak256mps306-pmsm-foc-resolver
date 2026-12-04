<picture>
    <source media="(prefers-color-scheme: dark)" srcset="images/microchip_logo_white_red.png">
	<source media="(prefers-color-scheme: light)" srcset="images/microchip_logo_black_red.png">
    <img alt="Microchip Logo." src="images/microchip_logo_black_red.png">
</picture> 

# MATLAB/Simulink Model of Resolver-based FOC for PMSM: MCLV-48V-300W Development Board and dsPIC33AK256MPS306 Motor Control DIM

## 1. INTRODUCTION

This document describes the setup requirements to drive a Permanent Magnet Synchronous Motor (PMSM) using Resolver-based Field Oriented Control (FOC) on the hardware platform [EV18H47A](https://www.microchip.com/en-us/development-tool/EV18H47A) "MCLV-48V-300W Development Board" and [EV22K90A](https://www.microchip.com/en-us/development-tool/ev22k90a) "dsPIC33AK256MPS306 Motor Control Dual In-line Module (DIM)".

The Simulink model implements resolver-based closed-loop FOC with automatic calibration, referenced from [AN1292](https://www.microchip.com/en-us/application-notes/an1292) "Sensorless Field Oriented Control of PMSM using PLL Estimator and Field Weakening". The resolver signal chain uses the dsPIC33AK256MPS306's on-chip Resolver-to-Digital Converter (RDC) and Cascaded Integrator-Comb (CIC) filter peripherals to demodulate the sine and cosine feedback signals, while the angle computation and FOC algorithm run entirely in the Simulink model.

This project provides **code generation only** and does not include a simulation component. Real-time data visualization during development is available through Simulink External Mode.

Enhance your embedded applications with Microchip's high-performance [dsPIC Digital Signal Controllers (DSCs)](https://www.microchip.com/en-us/products/microcontrollers-and-microprocessors/dspic-dscs). Visit our [Motor Control and Drive page](https://www.microchip.com/en-us/solutions/technologies/motor-control-and-drive) to stay updated on the latest motor control solutions from Microchip.

## 2. SUGGESTED DEMONSTRATION REQUIREMENTS

### 2.1 MATLAB Model Required for the Demonstration

- MATLAB model can be cloned or downloaded as a zip file from the repository([link](https://github.com/microchip-pic-avr-solutions/matlab-mclv48v300w-33ak256mps306-pmsm-foc-resolver)).

### 2.2 Software Tools Used for Testing the MATLAB/Simulink Model

- MPLAB X IDE and IPE **v6.30**
- MPLAB XC-DSC Compiler **v4.00**
- Device Family Pack (DFP): **dsPIC33AK-MP_DFP v1.6.273**
- Curiosity/Starter Kits Tool Pack: **PKOB4_TP v2.0.1881**
- MATLAB **R2026a**
- Required MATLAB add-on packages
    - Simulink (v26.1)
    - Simulink Coder (v26.1)
    - Stateflow (v26.1)
    - MATLAB Coder (v26.1)
    - Embedded Coder (v26.1)
    - MPLAB Device Blocks for Simulink (v3.63.20)

> **_NOTE:_**
> The software used for testing the model during release is listed above. It is recommended to use the version listed above or later versions for building the model.

### 2.3 Hardware Tools Required for the Demonstration

- MCLV-48V-300W Development Board ([EV18H47A](https://www.microchip.com/en-us/development-tool/ev18h47a))
- dsPIC33AK256MPS306 Motor Control Dual In-line Module ([EV22K90A](https://www.microchip.com/en-us/development-tool/ev22k90a))
- 24V Power Supply ([AC002013](https://www.microchipdirect.com/dev-tools/AC002013))
- NiLAB MBM22.4098 Servo Motor with built-in resolver
- Resolver Interface Board
- FTDI click board ([FT2232H](https://www.mikroe.com/ftdi-click?srsltid=AY6E961BzGzO_lgZeJyLkpu9iqroIXW8GGF0_ZP24xQDZr1R3btUZ0ou)) (required for External Mode at 2 Mbps connects via mikroBUS header of Resolver Interface Board)

> **_NOTE:_**
> The Resolver Interface Board is intended for Microchip internal use only and is not available for public purchase. Board schematics, layout, and PCB design files can be provided so that customers can manufacture the board independently. Hardware support will not be provided for this board.

## 3. HARDWARE SETUP

This section describes the hardware setup required for the demonstration.

> **Note:**
> In this document, hereinafter the MCLV-48V-300W Development Board is referred to as **development board**.

1. Motor currents are amplified on the MCLV-48V-300W development board; they can also be amplified by the amplifiers internal to the dsPIC33AK256MPS306 on the DIM. The Simulink model and DIM are configured to sample and convert internal amplifier outputs (**'internal op-amp configuration'**) by default to measure the motor currents needed to implement FOC. **Table-1** summarizes the resistors to be populated and removed to convert the DIM from **'internal op-amp configuration'** to **'external op-amp configuration'** or vice versa. Refer to [dsPIC33AK256MPS306 Motor Control DIM Information Sheet (DS70005612)](https://ww1.microchip.com/downloads/aemDocuments/documents/MCU16/ProductDocuments/InformationSheet/dsPIC33AK256MPS306+Motor-Control-Dual-In-Line-Module-Information-Sheet-DS70005612.pdf) for more details.
     <p align="left">
     <img  src="images/Tableopamp.png" width="500"></p>

2. Insert the **dsPIC33AK256MPS306 Motor Control DIM** into the DIM Interface **connector J8** on the development board. Make sure the DIM is placed correctly and oriented before going ahead.
     <p align="left">
     <img  src="images/dimconnected.PNG" width="500"></p>

3. Connect the **Resolver Interface Board** to the development board through the **XPRO1 connector (J11)**. Connect the resolver signals from the motor to **connector J4** on the interface board. The resolver provides three signal pairs: EXC+ / EXC- (excitation), SIN+ / SIN- (sine feedback), and COS+ / COS- (cosine feedback).
     <p align="left">
     <img  src="images/resolver_interface_board.png" width="500"></p>

4. Connect the 3-phase wires from the motor to PHC, PHB, and PHA of **connector J4** on the development board, as shown in the table below:

    | Development Board | NiLAB Servo Motor |
    |:-----------------:|:-----------------:|
    | PHA               | U                 |
    | PHB               | V                 |
    | PHC               | W                 |


5. The complete hardware setup with the Resolver Interface Board, development board, DIM, and NiLAB servo motor is shown below.
     <p align="left">
     <img  src="images/resolver_hardware_setup.png" width="500"></p>

6. Plug the 24V power supply to **connector J1** on the development board. Alternatively, the development board can also be powered through connector J3.
     <p align="left">
     <img  src="images/mclvpower.png" width="500"></p>

7. The board has an onboard programmer **PICkit On Board (PKoBv4)**, which can be used for programming or debugging the dsPIC DSC on the DIM. To use the onboard programmer, connect a micro-USB cable between the Host PC and **connector J16** on the development board.
    <p align="left">
     <img  src="images/mclvpkob4.png" width="500"></p>

    Alternatively, connect the Microchip programmer/debugger MPLAB PICkit 5 In-Circuit Debugger ([PG164150](https://www.microchip.com/en-us/development-tool/pg164150)) between the Host PC used for programming the device and the **ICSP header J9** on the development board (as shown). Ensure that PICkit 5 is oriented correctly before proceeding.
    <p align="left">
     <img  src="images/mclvprogramming.PNG" width="500"></p>

 </br>

## 4. BASIC DEMONSTRATION

Follow the instructions below step-by-step, to set up and run the motor control demo application:

1. Launch MATLAB (refer to section ["2.2 Software Tools Used for Testing the MATLAB/Simulink Model"](#22-software-tools-used-for-testing-the-matlabsimulink-model)).

2. Open the folder downloaded from the repository, in which MATLAB files are saved (refer to section ["2.1 MATLAB Model Required for the Demonstration"](#21-matlab-model-required-for-the-demonstration)).
     <p align="left">
     <img  src="images/dem1.png" width="500"></p>

3. The initialization script **pmsm_resolver_Init.m** runs automatically when the model is opened (via the model's InitFcn callback). It loads data type definitions and configuration parameters for the motor, board, resolver signal chain, and calibration sequence. If needed, you can also run it manually by double clicking the file and clicking the **"Run"** icon, then wait until all variables are loaded on the **'Workspace'** tab.
    <p align="left">
      <img  src="images/dem2.png" width="500"></p>

    <!-- PLACEHOLDER: Replace "dem2.png" with a screenshot showing
         pmsm_resolver_Init.m open in the MATLAB Editor with the Run button
         highlighted, and workspace variables loaded in the Workspace tab. -->

4. Double click on the Resolver FOC Simulink model - **pmsm_resolver.slx**.
    <p align="left">
      <img  src="images/dem3.png" width="500"></p>

    <!-- PLACEHOLDER: Replace "dem3.png" with a screenshot showing the
         pmsm_resolver.slx file highlighted in the MATLAB Current Folder browser
         or the Simulink model open at the top level. -->

5. To generate the code from the Simulink model, go to the **"MICROCHIP"** tab, and enable the tabs shown in the figure below.
    <p align="left">
      <img  src="images/dem7.png" width="500"></p>

    <!-- PLACEHOLDER: Replace "dem7.png" with a screenshot of the Simulink toolbar
         showing the "MICROCHIP" tab with the relevant options enabled for the
         resolver model. -->

6. To generate the code, click on **"Build"** option under the **"Microchip"** tab and **"Build, Deploy & Start"** drop down. This will generate the MPLAB X project from the Simulink model and program the dsPIC33AK256MPS306 device.
    <p align="left">
      <img  src="images/demo8.png" width="500"></p>

    <!-- PLACEHOLDER: Replace "demo8.png" with a screenshot showing the
         "Build, Deploy & Start" drop down menu under the Microchip tab for
         the resolver model. -->

7. After completing the process, the **'Program succeeded'** message will be displayed on the **'Diagnostics Viewer'**.
    <p align="left">
      <img  src="images/dem9.png" width="500"></p>

    <!-- PLACEHOLDER: Replace "dem9.png" with a screenshot of the Diagnostics
         Viewer showing the "Operation Succeeded" message after building the
         resolver model. -->

8. If the device is successfully programmed, **LED1 (LD2)** will begin blinking, indicating that the dsPIC DSC is enabled and operating correctly.
    <p align="left">
      <img  src="images/led.png" width="500"></p>

9. Press push button **SW1** to start the motor.
    <p align="left">
      <img  src="images/pushbutton1.png" width="500"></p>

    **Important Notes:**
    - Ensure that no mechanical load is connected to the motor during the first startup immediately after programming.
    - During the initial startup, the resolver calibration process runs automatically. The full startup sequence takes approximately 6 seconds: a 2-second ADC offset measurement, a ~2.8-second resolver calibration (rotor lock followed by low-speed rotation at 150 RPM to measure sine/cosine offsets and gains), and a ~1-second rotor re-lock during which the mechanical angle offset is measured.
    - Calibration data is **not** stored in non-volatile memory. The full calibration sequence runs again after every power reset.
    - After calibration completes, the motor transitions to closed-loop FOC operation using the resolver angle for commutation.

10. Adjust the motor speed using the onboard potentiometer (labeled **"POT"**).
    <p align="left">
      <img  src="images/potentiometer.png" width="500"></p>

11. Press push button **SW1** again to stop the motor.
    <p align="left">
      <img  src="images/pushbutton1.png" width="500"></p>

12. Press push button **SW2** to change the direction of the motor.


## 5. DATA VISUALIZATION USING SIMULINK EXTERNAL MODE

Simulink External Mode provides real-time signal monitoring and parameter tuning while the generated code runs on the target hardware. The model is pre-configured for External Mode using the XCP communication protocol over UART at 2 Mbps. An external FTDI click board is required to achieve this baud rate, as the onboard PKoBv4 USB-UART bridge does not support 2 Mbps.

> **_IMPORTANT:_**
> External Mode is intended for **development and implementation validation only**. It introduces communication overhead on the target processor and must not be used in final production applications. For production deployment, build the model without External Mode enabled.

### 5.1 Setup

1. Connect the **FTDI click board** to the mikroBUS header of Resolver Interface Board. Connect the FTDI click board to the host PC using a USB cable. This dedicated UART link is required because External Mode operates at 2 Mbps, which exceeds the capability of the onboard PKoBv4 USB-UART bridge.
    <p align="left">
     <img  src="images/ftdi_click_board.png" width="500"></p>

2. Ensure the resolver-based FOC model is programmed and running on the target as described under section ["4. Basic Demonstration"](#4-basic-demonstration) by following steps 1 through 8.

3. In the Simulink model **pmsm_resolver.slx**, verify that External Mode is enabled. Go to the **"MICROCHIP"** tab and click on the **"ExtMode settings"** and make sure that external mode is enabled. The communication parameters (2 Mbps baud rate, XCP transport) are already configured in the model settings.
    <p align="left">
      <img  src="images/extmode_setup1.png" width="500"></p>

    <p align="left">
      <img  src="images/extmode_setup2.png" width="500"></p>  


### 5.2 Connecting and Logging Signals

1. Click the **"Monitor & Tune"** button on the Simulink toolbar to connect to the running target. Simulink will establish the XCP connection over UART.
    <p align="left">
      <img  src="images/extmode_connect.png" width="500"></p>

    <!-- PLACEHOLDER: Replace "extmode_connect.png" with a screenshot of the
         Simulink toolbar showing the "Monitor & Tune" button, or the model
         in connected External Mode state. -->

2. Once connected, right-click on any signal line in the model and select **"Log Selected Signals"** to add it to the logging set. Signals marked as test points are available for logging without additional configuration. The following signals are plotted: `theta_e`, `theta_m`, `SpeedRef`, and `Speedfilt_rpm`.

3. Open the **Simulation Data Inspector** from the Simulink toolbar to view the logged signals in real time. Press push button **SW1** on the development board to start the motor and observe the calibration sequence and closed-loop operation.
    <p align="left">
      <img  src="images/extmode_data_inspector1.png" width="500"></p>

    <p align="left">
      <img  src="images/extmode_data_inspector2.png" width="500"></p>

4. To stop the External Mode session, click the **"Stop"** button on the Simulink toolbar. This stops the code execution on the target, which also stops the motor.
    <p align="left">
      <img  src="images/stop.png" width="500"></p>

## REFERENCES

For more information, refer to the following documents or links.

1. Application Note on "Sensorless Field Oriented Control of PMSM using PLL Estimator and Field Weakening" ([AN1292](https://www.microchip.com/en-us/application-notes/an1292))
2. MCLV-48V-300W Development Board User's Guide ([DS50003297](https://ww1.microchip.com/downloads/aemDocuments/documents/MCU16/ProductDocuments/UserGuides/Motor-Control-Low-Voltage-48V-300W-Inverter-Board-Users-Guide-DS50003297.pdf))
3. dsPIC33AK256MPS306 Motor Control Dual In-Line Module (DIM) Information Sheet ([DS70005612](https://ww1.microchip.com/downloads/aemDocuments/documents/MCU16/ProductDocuments/InformationSheet/dsPIC33AK256MPS306+Motor-Control-Dual-In-Line-Module-Information-Sheet-DS70005612.pdf))
4. dsPIC33AK256MPS306 Family Datasheet ([DS70005629](https://ww1.microchip.com/downloads/aemDocuments/documents/MCU16/ProductDocuments/DataSheets/dsPIC33AK256MPS306-Family-Data-Sheet-DS70005629.pdf))
5. MPLAB X IDE User's Guide ([DS50002027](https://ww1.microchip.com/downloads/en/DeviceDoc/50002027E.pdf)) or [MPLAB X IDE help](https://microchipdeveloper.com/xwiki/bin/view/software-tools/x/)
6. [MPLAB X IDE installation](http://microchipdeveloper.com/mplabx:installation)
7. [MPLAB XC-DSC Compiler installation](https://developerhelp.microchip.com/xwiki/bin/view/software-tools/xc-dsc/install/)
8. [MPLAB Device Blocks for Simulink: dsPIC, PIC32 and SAM mcu](https://in.mathworks.com/matlabcentral/fileexchange/71892-mplab-device-blocks-for-simulink-dspic-pic32-and-sam-mcu)



