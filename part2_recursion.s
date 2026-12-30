# MEDS Lab - Module 3 Grand Assignment
# Part 2: Recursive Fibonacci with Memoization
# Simulator: RARS (RV32)

.data
.align 2
memo: .space 84

prompt: .asciz "Enter N (0-20): "
result: .asciz "Fibonacci result: "
error:  .asciz "Invalid input!"

.text
.globl main

main:
    andi sp, sp, -16

    # Initialize memo array with -1
    la t0, memo
    li t1, 21
    li t2, -1

init_loop:
    sw t2, 0(t0)
    addi t0, t0, 4
    addi t1, t1, -1
    bnez t1, init_loop

    # Read input
    la a0, prompt
    li a7, 4
    ecall

    li a7, 5
    ecall

    # Validate input
    blt a0, zero, invalid
    li t0, 20
    bgt a0, t0, invalid

    # Call recursive Fibonacci
    jal ra, fib
    mv s0, a0

    # Print result
    la a0, result
    li a7, 4
    ecall

    mv a0, s0
    li a7, 1
    ecall

    j exit

invalid:
    la a0, error
    li a7, 4
    ecall

exit:
    li a7, 10
    ecall


# Recursive Fibonacci function
# a0 = n
# Return: a0 = Fibonacci(n)

fib:
    # Base case: n <= 1
    li t0, 1
    ble a0, t0, base

    # Check previously stored result
    la t0, memo
    slli t1, a0, 2
    add t0, t0, t1
    lw t2, 0(t0)

    li t3, -1
    bne t2, t3, cached

    # Save registers on stack
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)

    mv s0, a0

    # Calculate fib(n-1)
    addi a0, s0, -1
    jal ra, fib
    mv s1, a0

    # Calculate fib(n-2)
    addi a0, s0, -2
    jal ra, fib

    # Combine results
    add a0, a0, s1

    # Store result in memo array
    la t0, memo
    slli t1, s0, 2
    add t0, t0, t1
    sw a0, 0(t0)

    # Restore registers
    lw s1, 4(sp)
    lw s0, 8(sp)
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

cached:
    mv a0, t2
    ret

base:
    ret