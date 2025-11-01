# Elementary-16-bit-CPU
This project implements a simple **16-bit RISC-like CPU** in **VHDL**, based on the *EN210* course at **ENSEIRB-MATMECA (Bordeaux INP)**.

## Overview
The design consists of three main units — **Control Unit**, **Processing Unit**, and **Memory Unit** — integrated in a Von Neumann architecture.  
A **bootloader** allows programs to be uploaded from a PC through a UART interface and executed directly on the FPGA.

### Main Features
- 16-bit data path  
- Minimal instruction set (Very-RISC)  
- Von Neumann unified memory model  
- UART bootloader for program loading and memory scanning  
- Simple ALU supporting addition and logical NOR  
- Carry flag for conditional jumps  
- Ready for FPGA synthesis and hardware execution  

## Architecture
The processor includes:
- **Control Unit (UC)**: program counter, instruction register, finite state machine (fetch, decode, execute, store).  
- **Processing Unit (UT)**: accumulator-based ALU with NOR and ADD operations, carry register, and data registers.  
- **Memory Unit (UM)**: 64×16-bit single-port RAM for program and data storage.  
- **Boot Loader**: handles serial loading of memory and allows program upload/scan via UART.


## Folder Structure
- `src/` — all VHDL design files  
- `simu/` — testbenches and program files
- `constraints/` — FPGA pin assignment file (`cpu_bootloader.xdc`)  


## Implementation
The project is designed for **Xilinx Vivado** and tested on a **Nexys A7 (Artix-7)** FPGA board.  
UART communication is handled via the onboard USB-UART bridge.

## How to Run
1. Create a Vivado project and add all VHDL files from `src/`.  
2. Add `cpu_bootloader.xdc` to define pin assignments.  
3. Generate the bitstream and program the FPGA.  
4. Use a serial terminal or `send_prog.sh` to load a program (e.g., PGCD algorithm).  
5. Use the `scan_memory` signal to read back memory contents.

## Tools Used
- **Xilinx Vivado 2023.1** — synthesis, behavioral simulation and implementation
- **Matlab 2021b** - program generation

## Author
**Ahmed Amir**  
