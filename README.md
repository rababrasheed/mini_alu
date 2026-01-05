# Mini 4-bit ALU

**Author:** Rabab Rasheed  
**Project:** Mini 4-bit ALU (Verilog)  
**Date:** 2026-01-05  

---

## Overview

This project implements a **4-bit Arithmetic Logic Unit (ALU)** in Verilog. The ALU supports arithmetic, logic, and comparison operations while generating standard status flags. A comprehensive self-checking testbench verifies correctness through testing of all input combinations.

This project demonstrates **RTL design, functional verification, and scripted simulation workflows**

---

## Supported Operations

### Arithmetic
- **ADD** — Unsigned addition
- **SUB** — Unsigned subtraction

### Logic
- **AND** — Bitwise AND
- **OR** — Bitwise OR
- **XOR** — Bitwise XOR

### Comparison
- **SLT** — Set Less Than (signed comparison)

### Status Flags
- `carry_out` — Unsigned carry / no borrow (ADD/SUB)
- `overflow` — Signed arithmetic overflow
- `zero` — Asserted when the result is zero

---

## Opcode Map

| Operation | Opcode | Description              |
|-----------|--------|--------------------------|
| ADD       | 000    | Unsigned addition        |
| SUB       | 001    | Unsigned subtraction     |
| AND       | 010    | Bitwise AND              |
| OR        | 011    | Bitwise OR               |
| XOR       | 100    | Bitwise XOR              |
| SLT       | 101    | Set if A < B (signed)    |

---

## Folder Structure
```text
mini_alu/
├── rtl/
│   └── alu.v          # ALU RTL implementation
├── tb/
│   └── alu_tb.v       # Self-checking testbench
├── sim/
│   └── run.sh         # Compile + simulate script
├── results/
│   └── alu_tb.vcd     # Waveform output
└── README.md
```

---

## Running the Simulation

### Prerequisites

Make the simulation script executable:
```bash
chmod +x sim/run.sh
```

---

### 1. Console Output Verification (VS Code on macOS)

1. Open the project in VS Code
2. Navigate to the simulation directory:
```bash
   cd mini_alu/sim
```
3. Run the simulation script:
```bash
   ./run.sh
```

**Expected Output:**
```
Addition tests PASSED
Subtraction tests PASSED
Logic tests PASSED
SLT tests PASSED
All tests PASSED
```

This verifies that all test cases passed successfully. Any failures will be reported with specific error details.

---

### 2. Waveform Viewing (Ubuntu VM via UTM)

Due to GTKWave compatibility issues on macOS, waveform visualization is performed in Ubuntu running on UTM.

1. Launch the Ubuntu VM in UTM
2. Navigate to the simulation directory:
```bash
   cd mini_alu/sim
```
3. Run the simulation script:
```bash
   ./run.sh
```

GTKWave will automatically open displaying the waveform file `results/alu_tb.vcd`.

**Waveform Screenshot:**
![Waveform Image](image.png)

---
## Tools Used

- **Verilog** — RTL design and testbench
- **Icarus Verilog** (`iverilog`, `vvp`) — Simulation
- **GTKWave** — Waveform viewer
- **VS Code** — Development environment (macOS)
- **Ubuntu (UTM)** — GTKWave visualization environment
- **Git/GitHub** — Version control

---

