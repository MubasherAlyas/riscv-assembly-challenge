# RISC-V Compressed Instruction Extension (C)

**MEDS Lab – Module 3 Grand Assignment**
**Self-Study Task 2**

## 1. Introduction

The RISC-V Compressed Instruction Extension (C) improves
code density by providing 16-bit encodings for frequently
used instructions that normally require 32 bits.

It allows 16-bit and 32-bit instructions to coexist within
the same program without changing their fundamental
computational behaviour.

## 2. Compressed Instruction Examples

| Standard Instruction | Compressed Instruction |
|----------------------|------------------------|
| addi x5, x5, 1       | c.addi x5, 1          |
| add x9, x9, x10      | c.add x9, x10         |
| lw x9, 0(x10)        | c.lw x9, 0(x10)       |
| sw x9, 0(x10)        | c.sw x9, 0(x10)       |
| jalr x0, x1, 0       | c.jr x1               |

Compressed instructions have specific register and
immediate restrictions.

## 3. Advantages

- Reduced program memory requirements.
- Improved instruction cache utilization.
- Reduced instruction-fetch bandwidth.
- Potential improvement in energy efficiency.
- Increased code density in embedded systems.

## 4. Applications

The C extension is particularly useful in microcontrollers,
embedded systems, IoT devices, and resource-constrained
processors where memory capacity and power consumption
are important design considerations.

## 5. Conclusion

The RISC-V C extension improves code density through
16-bit instruction encodings while preserving compatibility
with standard instructions. It is particularly valuable
for memory-constrained embedded applications.

## Reference

RISC-V International, The RISC-V Instruction Set Manual,
Volume I: Unprivileged Architecture, C Extension.

https://docs.riscv.org/reference/isa/unpriv/c-st-ext.html