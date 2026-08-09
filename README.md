# Simple Verilog Calculator

A simple 8-bit calculator designed using Verilog HDL.

## Features

* Addition
* Subtraction
* Multiplication
* Division
* Division-by-zero handling
* 16-bit output

## Operation Codes

| Operation      | `op` |
| -------------- | ---- |
| Addition       | `00` |
| Subtraction    | `01` |
| Multiplication | `10` |
| Division       | `11` |

## Files

* `calculator.v` - Main calculator module
* `calculator_tb.v` - Testbench for simulation

## Requirements

* Visual Studio Code
* Icarus Verilog
* Verilog-compatible simulator

## Simulation

Open the VS Code terminal in the project folder.

Compile:

```bash
iverilog -o calculator_sim calculator.v calculator_tb.v
```

Run:

```bash
vvp calculator_sim
```

## Example Output

```text
=================================
       VERILOG CALCULATOR
=================================
Addition       :  20 +  10 =    30
Subtraction    :  20 -  10 =    10
Multiplication :  20 *  10 =   200
Division       :  20 /  10 =     2
Division by 0  :  20 /   0 =     0
=================================
```

## Author

Simple Verilog HDL project for learning and simulation.

