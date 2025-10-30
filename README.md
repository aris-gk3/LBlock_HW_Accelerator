# LBlock Hardware Accelerator

This repository contains the hardware implementation of the **LBlock cipher** for both encryption and decryption, along with scripts for verification and simulation using Python and ModelSim.

Detailed documentation can be found [here](./docs/Documentation.md).

---

## Quick Start

### Prerequisites
- **Python 3.x**  
- **ModelSim** (accessible in your PATH)  
- Linux or Windows environment

### Running Verification and Simulation

**Windows**

1. Add Modelsim to $PATH

```bash
set PATH=%PATH%;C:\intelFPGA\20.1\modelsim_ase\win32aloem\modelsim.exe
```

2. Run `run_test.bat` by double-clicking

**Linux**

1. Add Modelsim to $PATH

```bash
export PATH=$PATH:/home/usr/intelFPGA/20.1/modelsim_ase/bin
```

2. Make the main script executable:

```bash
chmod +x run.sh
```

3. Run the script:

```bash
./run.sh
```

Note: If Modelsim is not executed in latest ubuntu versions it might be because of 32-bit library dependencies.

```bash
sudo dpkg --add-architecture i386
sudo apt update
sudo apt install libc6:i386 libncurses6:i386 libstdc++6:i386 zlib1g:i386 libtinfo6:i386 libx11-6:i386
sudo apt install libxext6:i386 libxft2:i386 libxrender1:i386
```

The script will:

1. Check for Python and run verification.py.
2. Check for ModelSim availability.
3. Compile all VHDL files in the code/ folder.
4. Run the ModelSim testbench lblock_test.do.

Tip: Ensure you are in the project root directory when running the script.

# Hardware Implementation Documentation

## Overview

The LBlock cipher is implemented in VHDL with a modular design. The architecture is composed of:

**Key Scheduler**: Generates round keys from the initial key.

**Feistel Block**: Implements the Feistel structure for encryption rounds.

**Round Functions**: Includes the round_function_f module for non-linear operations.

**Registers and Counters**: Track intermediate states and manage control flow.

**Control Unit**: Coordinates the data flow between modules.


## Design Considerations

**Modularity**: Each module is reusable and testable independently.

**Synchronization**: State registers and counters ensure correct sequencing.

**Scalability**: Can be extended for different block sizes or key lengths.

**Testbench Support**: lblock_test.do simulates end-to-end encryption for verification.

## Verification

verification.py automates output correctness checking by generating *Golden Output Results*.

ModelSim testbench (lblock_test.do) simulates hardware design behavior. Results are verified against the golden output.

## Notes

Make sure Python and ModelSim are installed and accessible in your system PATH.

Run the run_test.bat or run_test.sh script from the project root directory.