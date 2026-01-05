#!/bin/bash
set -e

# Compile RTL + testbench into a simulation executable
iverilog -g2012 \
    -o alu_sim \
    ../rtl/alu.v \
    ../tb/alu_tb.v

# Run the simulation (generates VCD file)
vvp alu_sim


