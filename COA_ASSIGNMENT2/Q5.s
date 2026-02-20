.data
MatrixA: .word 1, 2, 3, 4, 5, 1, 2, 3, 4, 5, 1, 2, 3, 4, 5, 1, 2, 3, 4, 5, 1, 2, 3, 4, 5
MatrixB: .word 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1
MatrixC: .space 100   
.globl main
main:
    la $s0, MatrixA   
    la $s1, MatrixB    
    la $s2, MatrixC    
    li $s3, 5          # N = 5

    li $t0, 0          # i = 0 (outer loop)
loop_i:
    beq $t0, $s3, done
    li $t1, 0          # j = 0 (middle loop)
loop_j:
    beq $t1, $s3, next_i
    li $t2, 0          # k = 0 (inner loop)
    li $t3, 0          # sum = 0 

loop_k:
    beq $t2, $s3, store_c
    
    mul $t4, $t0, $s3
    add $t4, $t4, $t2
    sll $t4, $t4, 2
    add $t4, $t4, $s0
    lw  $t5, 0($t4)   

    mul $t6, $t2, $s3
    add $t6, $t6, $t1
    sll $t6, $t6, 2
    add $t6, $t6, $s1
    lw  $t7, 0($t6)    

    mul $t8, $t5, $t7  # A[i][k] * B[k][j]
    add $t3, $t3, $t8  # sum += result
    
    addi $t2, $t2, 1   # k++
    j loop_k

store_c:
    mul $t4, $t0, $s3
    add $t4, $t4, $t1
    sll $t4, $t4, 2
    add $t4, $t4, $s2
    sw  $t3, 0($t4)    # Store final sum in C[i][j]
    
    addi $t1, $t1, 1   # j++
    j loop_j

next_i:
    addi $t0, $t0, 1   # i++
    j loop_i

done:
    j done             