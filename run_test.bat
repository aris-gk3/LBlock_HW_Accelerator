@echo off
REM ----------------------------
REM Check for py or python commands
REM ----------------------------
python --version >nul 2>&1
if %ERRORLEVEL% neq 0 (
	py -3 --version >nul 2>&1
	if %ERRORLEVEL% neq 0 (
		echo Python not found. Check installation or PATH.
		pause
	) else (
		set PYTHON_CMD=py -3
	)
) else (
	set PYTHON_CMD=python
)
cd tb
%PYTHON_CMD% verification.py
cd ..
REM ----------------------------
REM Check for Modelsim commands
REM ----------------------------
vsim -version >nul 2>&1
if %ERRORLEVEL% neq 0 (
	echo ModelSim not found. Check installation or PATH.
	pause
)
cd src
vlib work >nul 2>&1
vcom subkey_reg_file_1.vhd >nul 2>&1
vcom round_function_f.vhd >nul 2>&1
vcom modified_counter.vhd >nul 2>&1
vcom lblock_final.vhd >nul 2>&1
vcom lblock_main.vhd >nul 2>&1
vcom key_data_state.vhd >nul 2>&1
vcom key_scheduler.vhd >nul 2>&1
vcom feistel_block.vhd >nul 2>&1
vcom control_unit.vhd >nul 2>&1
vsim -do lblock_test.do