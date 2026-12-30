# MEDS Lab - Module 3 Grand Assignment
# Part 1: Array Processing
# Simulator: RARS (RV32)
.data
array: .word 12, -5, 30, -18, 7, 0, 45, -9, 22, -3, 16, -11
msg1: .asciz "Sum: "
msg2: .asciz "\nMinimum: "
msg3: .asciz "\nMaximum: "
msg4: .asciz "\nNegative Count: "
msg5: .asciz "\nSorted Array: "
.text
.globl main
main:
    # 1. Calculate sum
    la a0, array
    li a1, 12
    jal ra, sum_array
    mv a1, a0
    la a0, msg1
    jal ra, print_result
    # 2. Find minimum
    la a0, array
    li a1, 12
    jal ra, find_min
    mv a1, a0
    la a0, msg2
    jal ra, print_result
    # 3. Find maximum
    la a0, array
    li a1, 12
    jal ra, find_max
    mv a1, a0
    la a0, msg3
    jal ra, print_result
    # 4. Count negative elements
    la a0, array
    li a1, 12
    jal ra, count_negative
    mv a1, a0
    la a0, msg4
    jal ra, print_result
    # 5. Bonus: Selection sort
    la a0, array
    li a1, 12
    jal ra, selection_sort
    la a0, msg5
    li a7, 4
    ecall
    la a0, array
    li a1, 12
    jal ra, print_array
    # Exit program
    li a7, 10
    ecall
# Function 1: Sum of array
sum_array:
    li t0, 0
sum_loop:
    beqz a1, sum_done
    lw t1, 0(a0)
    add t0, t0, t1
    addi a0, a0, 4
    addi a1, a1, -1
    j sum_loop
sum_done:
    mv a0, t0
    ret


# Function 2: Find minimum
# Requires a non-empty array
find_min:
    lw t0, 0(a0)

min_loop:
    beqz a1, min_done
    lw t1, 0(a0)
    bge t1, t0, min_skip
    mv t0, t1

min_skip:
    addi a0, a0, 4
    addi a1, a1, -1
    j min_loop

min_done:
    mv a0, t0
    ret


# Function 3: Find maximum
# Requires a non-empty array
find_max:
    lw t0, 0(a0)

max_loop:
    beqz a1, max_done
    lw t1, 0(a0)
    bge t0, t1, max_skip
    mv t0, t1

max_skip:
    addi a0, a0, 4
    addi a1, a1, -1
    j max_loop

max_done:
    mv a0, t0
    ret


# Function 4: Count negative elements
count_negative:
    li t0, 0

neg_loop:
    beqz a1, neg_done
    lw t1, 0(a0)
    bge t1, zero, neg_skip
    addi t0, t0, 1

neg_skip:
    addi a0, a0, 4
    addi a1, a1, -1
    j neg_loop

neg_done:
    mv a0, t0
    ret


# Function 5: Selection sort (Bonus)
# Sort array in ascending order
selection_sort:
    li t0, 0
    addi t1, a1, -1

outer_loop:
    bge t0, t1, sort_done

    mv t2, t0
    addi t3, t0, 1

inner_loop:
    bge t3, a1, swap

    slli t4, t3, 2
    add t4, a0, t4
    lw t5, 0(t4)

    slli t4, t2, 2
    add t4, a0, t4
    lw t6, 0(t4)

    bge t5, t6, next_element
    mv t2, t3

next_element:
    addi t3, t3, 1
    j inner_loop

swap:
    slli t4, t0, 2
    add t4, a0, t4

    slli t5, t2, 2
    add t5, a0, t5

    lw t3, 0(t4)
    lw t6, 0(t5)

    sw t6, 0(t4)
    sw t3, 0(t5)

    addi t0, t0, 1
    j outer_loop

sort_done:
    ret


# Helper: Print label and integer
# a0 = label address, a1 = result
print_result:
    li a7, 4
    ecall

    mv a0, a1
    li a7, 1
    ecall
    ret


# Helper: Print all array elements
print_array:
    mv t0, a0
    mv t1, a1

print_loop:
    beqz t1, print_done

    lw a0, 0(t0)
    li a7, 1
    ecall

    li a0, 32
    li a7, 11
    ecall

    addi t0, t0, 4
    addi t1, t1, -1
    j print_loop

print_done:
    li a0, 10
    li a7, 11
    ecall
    ret
