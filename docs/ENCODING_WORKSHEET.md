# RISC-V Instruction Encoding Worksheet

## MEDS Lab – Module 3 Grand Assignment

**Part 3:** Instruction Encoding and Decoding  
**Architecture:** RV32I  
**Simulator:** RARS  
**Development Environment:** VS Code and Ubuntu Linux

---

## 1. R-Type Instruction

Instruction: `add x4, x5, x10`

Operation: x4 = x5 + x10

| Field  | Decimal | Binary  |
|--------|---------|---------|
| funct7 | 0       | 0000000 |
| rs2    | 10      | 01010   |
| rs1    | 5       | 00101   |
| funct3 | 0       | 000     |
| rd     | 4       | 00100   |
| opcode | 51      | 0110011 |

Field arrangement:

    0000000 01010 00101 000 00100 0110011

32-bit binary:

    0000 0000 1010 0010 1000 0010 0011 0011

Hexadecimal: **0x00A28233**

---

## 2. I-Type Instruction

Instruction: `addi x2, x0, 5`

Operation: x2 = x0 + 5

| Field     | Decimal | Binary       |
|-----------|---------|--------------|
| Immediate | 5       | 000000000101 |
| rs1       | 0       | 00000        |
| funct3    | 0       | 000          |
| rd        | 2       | 00010        |
| opcode    | 19      | 0010011      |

Field arrangement:

    000000000101 00000 000 00010 0010011

32-bit binary:

    0000 0000 0101 0000 0000 0001 0001 0011

Hexadecimal: **0x00500113**

---

## 3. S-Type Instruction

Instruction: `sw x7, 8(x8)`

Operation: Memory[x8 + 8] = x7

12-bit immediate:

    000000001000

The immediate is divided into imm[11:5]
and imm[4:0].

| Field     | Binary  |
|-----------|---------|
| imm[11:5] | 0000000 |
| rs2       | 00111   |
| rs1       | 01000   |
| funct3    | 010     |
| imm[4:0]  | 01000   |
| opcode    | 0100011 |

Field arrangement:

    0000000 00111 01000 010 01000 0100011

32-bit binary:

    0000 0000 0111 0100 0010 0100 0010 0011

Hexadecimal: **0x00742423**

---

## 4. B-Type Instruction

Instruction: `beq x1, x2, +16`

Operation: Branch to PC + 16 if x1 = x2.

13-bit immediate:

    0000000010000

| Field     | Binary  |
|-----------|---------|
| imm[12]   | 0       |
| imm[10:5] | 000000  |
| rs2       | 00010   |
| rs1       | 00001   |
| funct3    | 000     |
| imm[4:1]  | 1000    |
| imm[11]   | 0       |
| opcode    | 1100011 |

Field arrangement:

    0 000000 00010 00001 000 1000 0 1100011

32-bit binary:

    0000 0000 0010 0000 1000 1000 0110 0011

Hexadecimal: **0x00208863**

---

## 5. U-Type Instruction

Instruction: `lui x5, 0x12345`

Operation: x5 = 0x12345000

| Field     | Binary               |
|-----------|----------------------|
| imm[31:12]| 00010010001101000101 |
| rd        | 00101                |
| opcode    | 0110111              |

Field arrangement:

    00010010001101000101 00101 0110111

32-bit binary:

    0001 0010 0011 0100 0101 0010 1011 0111

Hexadecimal: **0x123452B7**

---

## 6. J-Type Instruction

Instruction: `jal x1, +16`

Operation:

- x1 = PC + 4
- PC = PC + 16

| Field     | Binary     |
|-----------|------------|
| imm[20]   | 0          |
| imm[10:1] | 0000001000 |
| imm[11]   | 0          |
| imm[19:12]| 00000000   |
| rd        | 00001      |
| opcode    | 1101111    |

Field arrangement:

    0 0000001000 0 00000000 00001 1101111

32-bit binary:

    0000 0001 0000 0000 0000 0000 1110 1111

Hexadecimal: **0x010000EF**

---

## 7. Instruction Encoding Summary

| Format | Instruction        | Machine Code |
|--------|--------------------|--------------|
| R-Type | add x4,x5,x10      | 0x00A28233   |
| I-Type | addi x2,x0,5       | 0x00500113   |
| S-Type | sw x7,8(x8)        | 0x00742423   |
| B-Type | beq x1,x2,+16      | 0x00208863   |
| U-Type | lui x5,0x12345     | 0x123452B7   |
| J-Type | jal x1,+16         | 0x010000EF   |

## 8. Field Extraction Method

The following shift-and-mask operations were used
to extract instruction fields:

    Opcode = instruction & 0x7F
    rd     = (instruction >> 7) & 0x1F
    funct3 = (instruction >> 12) & 0x07
    rs1    = (instruction >> 15) & 0x1F

## 9. RARS Decoding Results

| Instruction | Opcode | rd bits | rs1 bits | funct3 bits |
|-------------|--------|---------|----------|-------------|
| ADD         | 51     | 4       | 5        | 0           |
| ADDI        | 19     | 2       | 0        | 0           |
| SW          | 35     | 8       | 8        | 2           |
| BEQ         | 99     | 16      | 1        | 0           |
| LUI         | 55     | 5       | 8        | 5           |
| JAL         | 111    | 1       | 0        | 0           |

Note: The extracted values represent raw bit fields.
S-Type and B-Type instructions do not contain an rd
operand. U-Type and J-Type instructions do not
contain rs1 or funct3 operands.

## 10. Bonus: Mini Disassembler

The mini disassembler identifies six supported
instruction mnemonics using opcode, funct3 and
funct7 where applicable.

Supported instructions:

- ADD
- ADDI
- SW
- BEQ
- LUI
- JAL

Unsupported instructions are reported as Unknown.

## 11. Conclusion

All six RV32I instruction formats were manually
encoded into 32-bit machine codes. The assembly
program successfully extracted the required bit
fields and identified all six supported instruction
mnemonics in RARS.

The program terminated successfully with exit code 0.