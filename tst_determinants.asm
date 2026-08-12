    # S7 = A
    # S6 = DET(A)
    # S5 = DET(A0)
    # S4 = DET(A1)
    # S3 = DET(A2)

    .data


        # Testing matrix for 2x2 system
        # A: .word 2, 3       # First row of 2x2 matrix [2, 3]
        #    .word 1, -1      # Second row of 2x2 matrix [1, -1]
            
        # A: .word 0, 0, 0
        #     .word 0, 0, 0
        #     .word 0, 0, 0



        # A:  .word 2, 3, 1
        #     .word 4, 2, 2
        #     .word 1, 1, 2
        
        A0:    .word 5, 3, 1
            .word 8, 2, 2
            .word 6, 1, 2
        
        A1:    .word 2, 5, 1
            .word 4, 8, 2
            .word 1, 6, 2

        A2:    .word 2, 3, 5
            .word 4, 2, 8
            .word 1, 1, 6

        b: .word 5          # b vector element 1
        .word 8         # b vector element 2
            .word 6
        
        determinant_of_A: .word 0
                            .word 0
                            .word 0    
            



        X:	.asciiz "x"
            .asciiz "y"
            .ascii  "z"
        # Testing vector for 2x2 system

        
        # Strings for printing
        x_string: .asciiz "x: "
        y_string: .asciiz "y: "
        z_string: .asciiz "z: "
        newline: .asciiz "\n"
        division_symbol: .asciiz "/"

    .text
    .globl main

    main:

        addi $sp, $sp, -4     # Save $ra for main
        sw $ra, 0($sp)

        jal solve_3x3

        
        # jal determinant_3x3

        
        # GET BACK HERE
        
        lw $ra, 0($sp)        # Restore $ra for main
        addi $sp, $sp, 4      # Reclaim stack space
        
        # Exit program
        li $v0, 10          # Exit syscall
        syscall

    # -----------------------------------------------------
    # solve_2x2 - Solves a 2x2 linear system of equations



    solve_2x2:

        # Load the matrix A
        la $t0, A
        lw $t1, 0($t0)
        lw $t2, 4($t0)
        lw $t3, 8($t0)
        lw $t4, 12($t0)

        # Load the vector b
        la $t5, b
        lw $t6, 0($t5)
        lw $t7, 4($t5)

        # Calculate the determinant of A
        mul $t8, $t1, $t4
        mul $t9, $t2, $t3
        sub $t8, $t8, $t9

        # Calculate the determinant of A0
        mul $t9, $t6, $t4
        mul $t5, $t7, $t2 ## was $t3
        sub $t9, $t9, $t5

        # Calculate the determinant of A1
        mul $t5, $t1, $t7
        mul $t6, $t3, $t6
        sub $t5, $t5, $t6

        # Calculate the values of x and y

        #divide floats
        

        div $t6, $t9, $t8
        div $t7, $t5, $t8

        #print the values of x and y but using the / sympol to represent division


        # print x_string
        li $v0, 4
        la $a0, x_string
        syscall

        # print t9 
        li $v0, 1
        move $a0, $t9
        syscall

        # print division symbol
        li $v0, 4
        la $a0, division_symbol
        syscall

        # print t8
        li $v0, 1
        move $a0, $t8
        syscall

        # print newline
        li $v0, 4
        la $a0, newline
        syscall


        # print y_String
        li $v0, 4 # print string
        la $a0, y_string # print y_string
        syscall # print y_string

        # print t5
        li $v0, 1
        move $a0, $t5
        syscall

        # print division symbol
        li $v0, 4
        la $a0, division_symbol
        syscall

        # print t8
        li $v0, 1
        move $a0, $t8
        syscall

        # print newline
        li $v0, 4
        la $a0, newline
        syscall
        


        # Print the value of x, and Y

        # print x_string

        li $v0, 4
        la $a0, x_string
        syscall


        li $v0, 1 # print integer
        move $a0, $t6 # value of x
        syscall # print x



        # Print a newline
        li $v0, 4 # print string
        la $a0, newline # newline
        syscall # print newline

        # print y_String

        li $v0, 4 # print string
        la $a0, y_string # print y_string
        syscall # print y_string



        # Print the value of y
        li $v0, 1 # print integer
        move $a0, $t7 # value of y
        syscall # print y

        # Print a newline
        li $v0, 4
        la $a0, newline
        syscall



    solve_3x3:

        ####
        addi $sp, $sp, -4 # Save $ra for procedure_B
        sw $ra, 0($sp) # Save $ra for procedure_B
        ####

        
        move $s2, $zero # counter for  which determinant we are calculating, det(a), det(a0), det(a1), det(a2)

        # Load the matrix A
        la $s7, A
        lw $t0 , 0($s7)
        lw $t1 , 4($s7)
        lw $t2 , 8($s7)
        lw $t3 , 12($s7)
        lw $t4 , 16($s7)
        lw $t5 , 20($s7)
        lw $t6 , 24($s7)
        lw $t7 , 28($s7)
        lw $t8 , 32($s7)

        # call the determinant_3x3 function, and come back here
        jal determinant_3x3
        

        addi $s2, $s2, 1    #  = 1  # increment the counter

        #load the matrix A0
        la $s7, A0
        lw $t0 , 0($s7)
        lw $t1 , 4($s7)
        lw $t2 , 8($s7)
        lw $t3 , 12($s7)
        lw $t4 , 16($s7)
        lw $t5 , 20($s7)
        lw $t6 , 24($s7)
        lw $t7 , 28($s7)
        lw $t8 , 32($s7)
        
        jal determinant_3x3

        addi $s2, $s2, 1 # = 2 increment the counter

        
        #load the matrix A1
        la $s7, A1
        lw $t0 , 0($s7)
        lw $t1 , 4($s7)
        lw $t2 , 8($s7)
        lw $t3 , 12($s7)
        lw $t4 , 16($s7)
        lw $t5 , 20($s7)
        lw $t6 , 24($s7)
        lw $t7 , 28($s7)
        lw $t8 , 32($s7)
        jal determinant_3x3

        addi $s2, $s2, 1 # 3  increment the counter
        #load the matrix A2
        la $s7, A2
        lw $t0 , 0($s7)
        lw $t1 , 4($s7)
        lw $t2 , 8($s7)
        lw $t3 , 12($s7)
        lw $t4 , 16($s7)
        lw $t5 , 20($s7)
        lw $t6 , 24($s7)
        lw $t7 , 28($s7)
        lw $t8 , 32($s7)
        jal determinant_3x3

        # print newline 
        li $v0, 4
        la $a0, newline
        syscall

        # print x_string
        li $v0, 4
        la $a0, x_string
        syscall

        # x = det(A0) / det(A)
        #PRINT DET(A0)
        li $v0, 1
        move $a0, $s5
        syscall

        # print division symbol
        li $v0, 4
        la $a0, division_symbol
        syscall

        # print det(A)
        li $v0, 1
        move $a0, $s6
        syscall


        # print newline 
        li $v0, 4
        la $a0, newline
        syscall
        
        # y = det(A1) / det(A)
        # print y_string
        li $v0, 4
        la $a0, y_string
        syscall



        # y = det(A1) / det(A)
        #PRINT DET(A1)
        li $v0, 1
        move $a0, $s4
        syscall

        # print division symbol
        li $v0, 4
        la $a0, division_symbol
        syscall

        # print det(A)
        li $v0, 1
        move $a0, $s6
        syscall



        # z = det(A2) / det(A)

        # print newline
        li $v0, 4
        la $a0, newline
        syscall
        
        # print z_string
        li $v0, 4
        la $a0, z_string
        syscall

        # z = det(A2) / det(A)
        #PRINT DET(A2)
        li $v0, 1
        move $a0, $s3 #  HERE $S3 IS NOT DEFINED 
        syscall

        # print division symbol 
        li $v0, 4
        la $a0, division_symbol
        syscall

        # print det(A)
        li $v0, 1
        move $a0, $s6
        syscall

        # print newline
        li $v0, 4
        la $a0, newline
        syscall
        
        ######
        lw $ra, 0($sp)
        addi $sp, $sp, 4
        # ######
        
        jr $ra

        



    determinant_3x3: # works absolutely fine tested with different matrices
        ####
        addi $sp, $sp, -4     # Save $ra for procedure_B
        sw $ra, 0($sp)
        ##
        # first 2x2 determinant

        


        mul $t4, $t4, $t8
        mul $t5, $t5, $t7
        sub $t4, $t4, $t5
        mul $t0, $t0, $t4
        # reset t5, t4 from memory
        lw $t4, 16($s7)
        lw $t5, 20($s7)

        # second 2x2 determinant
        mul $t3, $t3, $t8
        mul $t5, $t5, $t6
        sub $t3, $t3, $t5
        mul $t1, $t1, $t3
        #negate t1, because of the negative sign, in the original equation
        neg $t1, $t1  

        # reset t3, t5 from memory
        lw $t3, 12($s7)
        lw $t5, 20($s7)

        # third 2x2 determinant
        mul $t3, $t3, $t7
        mul $t4, $t4, $t6
        sub $t3, $t3, $t4
        mul $t2, $t2, $t3

        # reset t3, t4 from memory
        lw $t3, 12($s7)
        lw $t4, 16($s7)

        # add the $t0, $t1, $t2
        add $t0, $t0, $t1
        add $t0, $t0, $t2


        # print t0
        
        li $v0, 1
        move $a0, $t0
        syscall


        ## move $s6, $t0

        beq $s2, 0, store_in_s6
        beq $s2, 1, store_in_s5
        beq $s2, 2, store_in_s4
        beq $s2, 3, store_in_s3
        # ADD ONE MORE 

        ####
        lw $ra, 0($sp)        # Restore $ra for procedure_B
        addi $sp, $sp, 4      # Reclaim stack space
        ####

        # Return to caller
        jr $ra




    store_in_s6:
        move $s6, $t0 # DET(A)


        #### 
        lw $ra, 0($sp)
        addi $sp, $sp, 4
        ####
        jr $ra


    store_in_s5:
        move $s5, $t0 # DET(A0)
        #### 
        lw $ra, 0($sp)
        addi $sp, $sp, 4
        ####
        jr $ra

    store_in_s4:
        move $s4, $t0 # DET(A1)
        #### 
        lw $ra, 0($sp)
        addi $sp, $sp, 4
        ####
        jr $ra

    store_in_s3:
        move $s3, $t0 # DET(A2)


        #### 
        lw $ra, 0($sp)
        addi $sp, $sp, 4
        ####
        
        jr $ra
        
