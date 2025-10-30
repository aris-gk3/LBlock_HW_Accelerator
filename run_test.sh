#!/bin/bash

# ----------------------------
# Check for python commands
# ----------------------------
if command -v python &> /dev/null; then
    PYTHON_CMD="python"
elif command -v python3 &> /dev/null; then
    PYTHON_CMD="python3"
else
    echo "Python not found. Check installation or PATH."
    read -p "Press enter to continue..."
    exit 1
fi

cd tb
$PYTHON_CMD verification.py
cd ..
# ----------------------------
# Check for ModelSim commands
# ----------------------------
if ! command -v vsim &> /dev/null; then
    echo "ModelSim not found. Check installation or PATH."
    read -p "Press enter to continue..."
    exit 1
fi

cd src || exit 1

vlib work &> /dev/null
vcom subkey_reg_file_1.vhd &> /dev/null
vcom round_function_f.vhd &> /dev/null
vcom modified_counter.vhd &> /dev/null
vcom lblock_final.vhd &> /dev/null
vcom lblock_main.vhd &> /dev/null
vcom key_data_state.vhd &> /dev/null
vcom key_scheduler.vhd &> /dev/null
vcom feistel_block.vhd &> /dev/null
vcom control_unit.vhd &> /dev/null

vsim -do lblock_test.do