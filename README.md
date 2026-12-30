# RISC-V Assembly Programming Challenge

## MEDS Lab – Module 3 Grand Assignment

### Student Information

- Name: Mubasher Alyas
- Registration Number: 2026.MS.EE.32
- Department: Electrical Engineering

## 1. Project Overview

This repository presents the implementation of the
RISC-V Assembly Programming Grand Assignment using
the RV32 architecture.

The project covers array processing, recursive
algorithms, instruction encoding, instruction
decoding, and RISC-V architectural concepts.

## 2. Development Environment

| Tool | Purpose |
|------|---------|
| RARS | Assembly simulation and debugging |
| Ubuntu Linux (WSL) | Development environment |
| Visual Studio Code | Source code editing |
| Git | Version control |
| GitHub | Project submission |

## 3. Repository Structure

```text
riscv-assembly-challenge/
├── README.md
├── .gitignore
├── part1_array_ops.s
├── part2_recursion.s
├── part3_encoding.s
├── screenshots/
└── docs/
    ├── ENCODING_WORKSHEET.md
    ├── PRIVILEGED_SUMMARY.md
    └── EXTENSION_SUMMARY.md
```

## 4. Part 1 – Array Processing

The program processes an array of 12 signed integers
using separate functions that follow the RISC-V
calling convention.

### Implemented Functions

- sum_array
- find_min
- find_max
- count_negative
- selection_sort (Bonus)

### Input Array

    12, -5, 30, -18, 7, 0, 45, -9, 22, -3, 16, -11

### Simulation Results

| Operation | Result |
|-----------|--------|
| Sum | 86 |
| Minimum | -18 |
| Maximum | 45 |
| Negative Count | 5 |

### Sorted Array

    -18 -11 -9 -5 -3 0 7 12 16 22 30 45

The selection sort algorithm arranges the array
in ascending order.

## 5. Part 2 – Recursive Fibonacci

The Fibonacci sequence is implemented using
recursion with memoization.

Previously calculated results are stored in memory
to avoid redundant recursive computations.

The implementation uses proper stack management,
return address preservation, and callee-saved
register restoration.

### Test Cases

| Input | Expected Fibonacci Result |
|-------|---------------------------|
| 7 | 13 |
| 10 | 55 |
| 20 | 6765 |

### Computational Complexity

| Method | Time Complexity |
|--------|-----------------|
| Conventional Recursion | O(2^n) upper bound |
| Memoized Recursion | O(n) |

The supported input range is 0 to 20.

## 6. Part 3 – Instruction Encoding and Decoding

Six RV32I instruction formats were manually encoded
into their corresponding 32-bit machine codes.

| Format | Instruction | Machine Code |
|--------|-------------|--------------|
| R-Type | ADD | 0x00A28233 |
| I-Type | ADDI | 0x00500113 |
| S-Type | SW | 0x00742423 |
| B-Type | BEQ | 0x00208863 |
| U-Type | LUI | 0x123452B7 |
| J-Type | JAL | 0x010000EF |

The assembly program extracts the opcode, rd bits,
rs1 bits, and funct3 bits using shift-and-mask
operations.

A mini disassembler is also implemented as a bonus
task to identify the six supported instruction
mnemonics.

[Manual Encoding Worksheet](docs/ENCODING_WORKSHEET.md)

## 7. Self-Study Documentation

The following documents summarize important
RISC-V architectural concepts:

- [Privileged Architecture](docs/PRIVILEGED_SUMMARY.md)
- [Compressed Instruction Extension](docs/EXTENSION_SUMMARY.md)

## 8. Execution Instructions

1. Open the RARS simulator.
2. Open the required assembly source file.
3. Press F3 to assemble the program.
4. Press F5 to execute the program.
5. Enter an input value when required.
6. Observe the results in the Run I/O panel.

Execute each assembly source file independently.

## 9. Simulation Screenshots

Simulation screenshots are available in the
[screenshots directory](screenshots/).

## 10. Assignment Completion

| Task | Status | Maximum Marks |
|------|--------|---------------|
| Array Processing | Completed | 30 |
| Recursive Algorithm | Completed | 35 |
| Instruction Encoding | Completed | 15 |
| Privileged Architecture | Completed | 10 |
| Extension Summary | Completed | 10 |
| Bonus: Selection Sort | Completed | 2 |
| Bonus: Mini Disassembler | Completed | 3 |
| Bonus: Second Recursive Algorithm | Not attempted | 5 |

**Total marks targeted: 105/110**

## 11. Conclusion

This assignment demonstrates the practical
implementation of RISC-V assembly programming,
including memory operations, control flow,
function calling conventions, recursion, stack
management, and machine instruction encoding.

## 12. References

- MEDS Lab – Module 3 RISC-V ISA Training Manual.
- RISC-V International: https://docs.riscv.org/
- RARS: https://github.com/TheThirdOne/rars