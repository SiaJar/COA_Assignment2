.data
# Array of 10 elements
Array: .word 12, 45, 7, 23, 9, 31, 1, 56, 18, 4

.text
.globl main

main:
    la $a0, Array     
    li $a1, 0          # $a1 = low index 
    li $a2, 9          # $a2 = high index 
    
    jal quicksort      # Quick Sort
    
done: j done

quicksort:
    addi $sp, $sp, -12    # Adjust stack for 3 items
    sw $ra, 8($sp)        # Save return address
    sw $a1, 4($sp)        # Save left index
    sw $a2, 0($sp)        # Save right index

    # if (left >= right) return
    bge $a1, $a2, qs_end

    # Partitioning logic
    move $t0, $a1         # $t0 = i = left
    move $t1, $a2         # $t1 = j = right
    
    add $t2, $a1, $a2
    srl $t2, $t2, 1       # (left + right) / 2
    sll $t2, $t2, 2       # Multiply by 4 for offset
    add $t2, $a0, $t2     # Address of pivot
    lw $t3, 0($t2)        # $t3 = pivot value

partition_loop:
find_i:
    sll $t4, $t0, 2
    add $t4, $a0, $t4
    lw $t5, 0($t4)
    blt $t5, $t3, i_inc
    j find_j
i_inc:
    addi $t0, $t0, 1
    j find_i

find_j:
    sll $t6, $t1, 2
    add $t6, $a0, $t6
    lw $t7, 0($t6)
    bgt $t7, $t3, j_dec
    j swap_check
j_dec:
    addi $t1, $t1, -1
    j find_j

swap_check:
    bgt $t0, $t1, recursive_calls
    # Swap A[i] and A[j]
    sw $t7, 0($t4)
    sw $t5, 0($t6)
    addi $t0, $t0, 1
    addi $t1, $t1, -1
    ble $t0, $t1, partition_loop

recursive_calls:
    # Quicksort(left, j)
    lw $a1, 4($sp)        # Restore original left
    move $a2, $t1         # New right = j
    jal quicksort
    
    # Quicksort(i, right)
    move $a1, $t0         # New left = i
    lw $a2, 0($sp)        # Restore original right
    jal quicksort

qs_end:
    lw $ra, 8($sp)        # Restore return address
    addi $sp, $sp, 12     # Pop stack
    jr $ra