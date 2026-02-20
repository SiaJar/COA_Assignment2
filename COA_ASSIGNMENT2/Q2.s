.data
# Initializing 4x4 Matrices (16 elements each)
MatrixA: .word 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16
MatrixB: .word 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
MatrixC: .space 64    

.text
.globl main

main:
    la $a0, MatrixA    
    la $a1, MatrixB    
    la $a2, MatrixC   
    
    li $t0, 0          # Loop counter (i = 0)
    li $t1, 16         

matrix_loop:
    beq $t0, $t1, done 
    
    # Calculate offset: i * 4
    sll $t2, $t0, 2    
    
    # Load from A and B
    add $t3, $a0, $t2  # Address of A[i]
    lw  $t4, 0($t3)    # Load A[i]
    
    add $t5, $a1, $t2  # Address of B[i]
    lw  $t6, 0($t5)    # Load B[i]
    
    # Add elements
    add $t7, $t4, $t6  # $t7 = A[i] + B[i]
    
    # Store result in C
    add $t8, $a2, $t2  # Address of C[i]
    sw  $t7, 0($t8)    
    
    addi $t0, $t0, 1   # i++
    j matrix_loop

done:
    j done            