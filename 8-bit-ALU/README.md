# 8-bit ALU using Verilog

## Description

This project implements an 8-bit Arithmetic Logic Unit (ALU) using Verilog HDL.

The ALU performs arithmetic and logical operations based on the 3-bit selection input.

## Operations

| ALU_Sel | Operation |
|---------|-----------|
| 000     | Addition  |
| 001     | Subtraction |
| 010     | AND       |
| 011     | OR        |
| 100     | XOR       |
| 101     | NOT A     |
| 110     | Left Shift |
| 111     | Right Shift |

## Files

- `8bit_alu.v` - Main ALU design
- `8bit_alu_tb.v` - Testbench for simulation
- `README.md` - Project documentation

## Inputs

- `A` - 8-bit input
- `B` - 8-bit input
- `ALU_Sel` - 3-bit operation selector

## Outputs

- `ALU_Out` - 8-bit result
- `Carry` - Carry output for addition

## Tools

- Visual Studio Code
- Verilog HDL
- Icarus Verilog / ModelSim / Vivado

## Simulation using Icarus Verilog

Open the VS Code terminal and run:

```bash
iverilog -o alu_sim 8bit_alu.v 8bit_alu_tb.v