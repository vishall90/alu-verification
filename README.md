# ALU Verification (SystemVerilog)

## Overview
This project verifies a 32-bit combinational ALU using SystemVerilog.
A self-checking testbench is developed with a reference model, scoreboard,
directed tests, randomized testing, and manual functional coverage.

## Features
- 32-bit ALU RTL
- Operations: ADD, SUB, AND, OR, XOR, shifts, SLT
- Self-checking scoreboard
- Reference (golden) model
- Directed + random testing
- Manual functional coverage (opcode & flags)
- Waveform debugging using GTKWave

## Directory Structure

rtl/ -> ALU RTL
tb/ -> Testbench & reference model
docs/ -> ALU specification
scripts/ -> Run script


## How to Run
```bash
sudo apt install iverilog gtkwave
./scripts/run.sh
gtkwave alu_wave.vcd


## Tools Used

SystemVerilog

Icarus Verilog

GTKWave

Ubuntu / WSL


## Author

Vishal Kumar


