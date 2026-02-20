.data
ArrayA: .word 1, 4, 7, 9, 12, 18, 23, 31, 45, 56
Target: .word 23    # Changed this to test non-existing elements

.text
.globl main

main:
    la   $a0, ArrayA    
    lw   $a1, Target   
    li   $t0, 0         # low index = 0
    li   $t1, 9         # high index = 9 

binary_search:
    bgt  $t0, $t1, not_found
    
    add  $t2, $t0, $t1  # $t2 = low + high
    srl  $t2, $t2, 1   
    
    # Get the value of ArrayA[mid]
    sll  $t3, $t2, 2    
    add  $t3, $t3, $a0  
    lw   $t4, 0($t3)    
    
    # Comparison logic
    beq  $t4, $a1, found       
    blt  $t4, $a1, search_right 
    
    # Else search the lower half: high = mid - 1
    addi $t1, $t2, -1
    j    binary_search

search_right:
    # low = mid + 1
    addi $t0, $t2, 1
    j    binary_search

found:
    move $v0, $t2       # Store the index where found in $v0
    j    done

not_found:
    li   $v0, -1        # Store -1 in $v0 if element is non-existing
    j    done

done:
    j    done          