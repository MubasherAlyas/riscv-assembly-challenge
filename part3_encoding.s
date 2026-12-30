# MEDS Lab - Module 3 Grand Assignment
# Part 3: Instruction Encoding and Mini Disassembler
# Simulator: RARS (RV32)

.data
.align 2
codes: .word 0x00A28233, 0x00500113
       .word 0x00742423, 0x00208863
       .word 0x123452B7, 0x010000EF

msg1: .asciz "\nMachine Code: "
msg2: .asciz "\nOpcode: "
msg3: .asciz "\nrd: "
msg4: .asciz "\nrs1: "
msg5: .asciz "\nfunct3: "
msg6: .asciz "\nInstruction: "
line: .asciz "\n------------------------\n"

name1: .asciz "ADD"
name2: .asciz "ADDI"
name3: .asciz "SW"
name4: .asciz "BEQ"
name5: .asciz "LUI"
name6: .asciz "JAL"
unknown: .asciz "Unknown"

.text
.globl main

main:
    la s0, codes
    li s1, 6

loop:
    beqz s1, exit
    lw s2, 0(s0)

    # Print machine code
    la a0, msg1
    li a7, 4
    ecall

    mv a0, s2
    li a7, 34
    ecall

    # Extract opcode
    andi s3, s2, 0x7F
    mv a1, s3
    la a0, msg2
    jal ra, print_field

    # Extract rd bits
    srli a1, s2, 7
    andi a1, a1, 0x1F
    la a0, msg3
    jal ra, print_field

    # Extract rs1 bits
    srli a1, s2, 15
    andi a1, a1, 0x1F
    la a0, msg4
    jal ra, print_field

    # Extract funct3 bits
    srli a1, s2, 12
    andi a1, a1, 7
    la a0, msg5
    jal ra, print_field

    # Bonus: Print instruction mnemonic
    la a0, msg6
    li a7, 4
    ecall

    mv a0, s2
    jal ra, decode
    li a7, 4
    ecall

    la a0, line
    li a7, 4
    ecall

    # Move to next machine code
    addi s0, s0, 4
    addi s1, s1, -1
    j loop

exit:
    li a7, 10
    ecall


# Print label and integer
print_field:
    li a7, 4
    ecall
    mv a0, a1
    li a7, 1
    ecall
    ret


# Decode the six supported instructions
decode:
    andi t0, a0, 0x7F
    srli t2, a0, 12
    andi t2, t2, 7
    srli t3, a0, 25

    li t1, 0x33
    beq t0, t1, check_add

    li t1, 0x13
    beq t0, t1, check_addi

    li t1, 0x23
    beq t0, t1, check_sw

    li t1, 0x63
    beq t0, t1, check_beq

    li t1, 0x37
    beq t0, t1, is_lui

    li t1, 0x6F
    beq t0, t1, is_jal

    j not_known

check_add:
    bnez t2, not_known
    bnez t3, not_known
    la a0, name1
    ret

check_addi:
    bnez t2, not_known
    la a0, name2
    ret

check_sw:
    li t1, 2
    bne t2, t1, not_known
    la a0, name3
    ret

check_beq:
    bnez t2, not_known
    la a0, name4
    ret

is_lui:
    la a0, name5
    ret

is_jal:
    la a0, name6
    ret

not_known:
    la a0, unknown
    ret