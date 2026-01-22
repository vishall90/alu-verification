#!/bin/bash

echo "Compiling ALU verification..."
iverilog -g2012 -o alu_sim rtl/alu.sv tb/ref_model.sv tb/alu_tb.sv

if [ $? -ne 0 ]; then
    echo "Compilation failed!"
    exit 1
fi

echo "Running simulation..."
vvp alu_sim

echo "Simulation completed."
echo "Waveform generated: alu_wave.vcd"
