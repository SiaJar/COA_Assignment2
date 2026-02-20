.data
# This defines Array A with 100 elements. 
# I've put 10 sample numbers here so we can test. 
# The rest (90 elements) are initialized to 0.
A: .word 25, 12, 88, 43, 5, 67, 91, 30, 14, 55
   .space 360 

.text
.globl main

main:
    la $gp, A          
    
    li $t0, 0          # loop counter (i = 0)
    li $t1, 100        # loop limit
    li $t2, 0          # byte offset (i * 4)
    
    lw $v0, 0($gp)     # Initialize Highest value with A[0]
    li $v1, 0          # Initialize Highest index
    lw $s0, 0($gp)     # Initialize Lowest value with A[0]
    li $s1, 0          # Initialize Lowest index
    li $t3, 0          # Sum = 0

loop:
    beq $t0, $t1, end_loop
    
    add $t4, $gp, $t2  # Address of A[i]
    lw $t5, 0($t4)     # Load value of A[i]

    add $t3, $t3, $t5  # Sum = Sum + A[i]

    # Check for Highest
    ble $t5, $v0, check_min
    move $v0, $t5      
    move $v1, $t0      
    j continue_loop

check_min:
    # Check for Lowest
    bge $t5, $s0, continue_loop
    move $s0, $t5      
    move $s1, $t0      

continue_loop:
    addi $t0, $t0, 1   
    addi $t2, $t2, 4   
    j loop             

end_loop:
    # Calculate Average
    li $t6, 100        
    div $t3, $t6       
    mflo $s2           # $s2 = Average
    
done: 
    j done             # This is an infinite loop. 
                    