.data
    # filename: .asciiz "/home/faris/Desktop/Academic/5th-1st/architecture/project1/equations.txt"
    #/home/faris/Desktop/Academic/5th-1st/architecture/project1/equations.txt
    
    #/home/faris/Desktop/Academic/5th-1st/architecture/project1/equations2.txt



    big_buffer: .space 1024
    line_buffer: .space 64
    coeff_x: .word 0
    coeff_y: .word 0
    coeff_z: .word 0
    constant: .word 0
    print_syscall: .word 4
    newline: .asciiz "\n"
    separator: .asciiz "----------------\n"
    coeff_x_label: .asciiz "Coefficient of x: "
    coeff_y_label: .asciiz "Coefficient of y: "
    coeff_z_label: .asciiz "Coefficient of z: "
    exit_message: .asciiz "EXITING\n"
    constant_label: .asciiz "Constant: "
    open_file_service_number: .word 13
    read_only_mode: .word 0

    # Strings for printing
        x_string: .asciiz "x: "
        y_string: .asciiz "y: "
        z_string: .asciiz "z: "
        division_symbol: .asciiz "/"


    CREAMER_MESSAGE: .asciiz "CREAMER IS STARTING:\n"

    TEST_PROMPT: .asciiz "TESING ARRAY AAAA:"
    TEST_A2_PROMPT: .asciiz "A2[2][2]:\n"


    SELECTION_PROMPT_PART1: .asciiz "Enter your selection:\n"
    SELECTION_PROMPT_PART2: .asciiz " 1. Enter 'f' or 'F' to save into output file\n"
    SELECTION_PROMPT_PART3: .asciiz " 2. Enter 's' or 'S' to print the output on Screen\n"

    INPUT_FILE_PROMPT: .asciiz "Enter the name of the input file:\n"
    WELCOME_MSG: .asciiz "Welcome to the Determinant Calculator\n"
    LINE_SEPARATOR: .asciiz "----------------------\n"

    PROMPT_VALID_INPUT: .asciiz "YOUR SELECTION IS VALID!\n"
    SELECTED_FILE_NAME: .space 128

    SELECTED_OUTPUT_OPTION: .asciiz ""
    selected_way_to_save_output: .asciiz ""
    DIVIDE_BY_ZERO_ERROR_MESSAGE: .asciiz "SYSTEM HAS NO SOLUTION DET(A) = 0"


    # 0x10010520

    #0x1001052c
    A:     .word 0,0,0
            .word 0,0,0
            .word 0,0,0


    A0:   .word 0,0,0
            .word 0,0,0
            .word 0,0,0

    A1:    .word 0,0,0
            .word 0,0,0
            .word 0,0,0

    A2:    .word 0,0,0
            .word 0,0,0
            .word 0,0,0


    b: .word 0,0,0

    
    

.text
.globl main

main:





    jal print_welcome_msg  # Print welcome message

    jal print_selection_prompt

    # Get input file name
    jal get_input_file_name

    jal file_input_loop # TESTING READING WHOLE FILE 


    continue_program:

    # Load the open file syscall number and mode from constants
    lw $t0, open_file_service_number      # Load the syscall number for opening a file
    lw $t1, read_only_mode                # Load the read-only mode constant

    # Open the file
    move $v0, $t0                         # Syscall for opening file
    la $a0, SELECTED_FILE_NAME                      # Filename
    move $a1, $t1                         # Read-only mode
    syscall                               # Open the file

    move $s0, $v0                         # Store the file descriptor
    blt $s0, $zero, exit                  # Exit if the file could not be opened

    # Read the entire file into the big buffer
    li $v0, 14                            # Syscall for reading from file
    move $a0, $s0                         # File descriptor
    la $a1, big_buffer                    # Address of the big buffer
    li $a2, 1024                          # Max characters to read (entire file)
    syscall
    move $s1, $v0                         # Store the number of characters read

    # Close the file as it’s no longer needed
    li $v0, 16                            # Syscall for closing file
    move $a0, $s0                         # File descriptor
    syscall

    # Initialize pointer for buffer processing
    la $t2, big_buffer                    # Pointer to the start of big buffer
    add $t3, $t2, $s1                     # End of the data in big buffer


    la $s2, A # counter to count current number of coffients 
    la $s1, b
    li $s7, 0 # counter for number of lines

    # li $s3, 0 # counter to count current number of constants
    # li $s4, 0 # counter to count current number of equations


process_line:
    # Copy one line from big_buffer to line_buffer
    la $a0, line_buffer                   # Pointer to line buffer
    li $t5, 0                             # Reset line length counter

line_copy_loop:

    lb $t6, 0($t2)                        # Load byte from big_buffer
    beq $t2, $t3, done_parsing            # End of big buffer

    # Check for newline as the line delimiter
    li $v1, 10                            # ASCII for newline '\n'
    beq $t6, $v1, line_parsed             # End of line detected

    sb $t6, 0($a0)                        # Store byte in line_buffer
    addiu $a0, $a0, 1                     # Move to next position in line buffer
    addiu $t2, $t2, 1                     # Move to next character in big buffer
    addiu $t5, $t5, 1                     # Increase line length
    j line_copy_loop

line_parsed:

    #increment number of lines
    addi $s7, $s7, 1

    sb $zero, 0($a0)                      # Null-terminate the line in line_buffer
    addiu $t2, $t2, 1                     # Move to the next character after newline

    # Clear coefficients and constant memory for each new equation
    sw $zero, coeff_x
    sw $zero, coeff_y
    sw $zero, coeff_z
    sw $zero, constant

    # Parse the line in line_buffer
    jal parse_line

    # Display parsed data for this equation
    jal display_parsed_data

    # Check for more data
    blt $t2, $t3, process_line            # If not at end, process next line

done_parsing:

    # Finished parsing
    
    # lw $v0, print_syscall                 # Syscall for print string
    # la $a0, CREAMER_MESSAGE
    # syscall


    # print $s7

    # subtract $t5 by 14 to get number of lines

    # subi $t5, $t5, 14
    # li $v0, 1
    # move $a0, $t5
    # syscall



    la $t0, A      # Load the base address of array A into $t0
    la $t1, A0     # Load the base address of array A0 into $t1
    li $t2, 9      # Number of words to copy (3x3 matrix)


 # COPIES A TO A0
copy_loop0:
    lw $t3, 0($t0) # Load word from A

    # #print $t3
    # li $v0, 1
    # move $a0, $t3
    # syscall #works fine

    sw $t3, 0($t1) # Store word into A0

    addi $t0, $t0, 4 # Move to the next word in A
    addi $t1, $t1, 4 # Move to the next word in A0
    subi $t2, $t2, 1 # Decrement the counter
    bnez $t2, copy_loop0 # If counter is not zero, repeat the loop

#    # print a0[0]
#     la $t1, A0
#     lw $t0, 4($t1) # Load the first word from A0
#     li $v0, 1 # print integer
#     move $a0, $t0 # value of x
#     syscall

    la $t0, A      # Load the base address of array A into $t0
    la $t1, A0     # Load the base address of array A0 into $t1
    li $t2, 9      # Number of words to copy (3x3 matrix)


    la $t0, A      # Load the base address of array A into $t0
    la $t1, A1     # Load the base address of array A0 into $t1
    li $t2, 9      # Number of words to copy (3x3 matrix)


# COPIES A TO A1
copy_loop1:
    lw $t3, 0($t0) # Load word from A

    # #print $t3
    # li $v0, 1
    # move $a0, $t3
    # syscall #works fine

    sw $t3, 0($t1) # Store word into A0

    addi $t0, $t0, 4 # Move to the next word in A
    addi $t1, $t1, 4 # Move to the next word in A0
    subi $t2, $t2, 1 # Decrement the counter
    bnez $t2, copy_loop1 # If counter is not zero, repeat the loop

#    # print a0[0]
#     la $t1, A0
#     lw $t0, 4($t1) # Load the first word from A0
#     li $v0, 1 # print integer
#     move $a0, $t0 # value of x
#     syscall

    la $t0, A      # Load the base address of array A into $t0
    la $t1, A1     # Load the base address of array A0 into $t1
    li $t2, 9      # Number of words to copy (3x3 matrix)



    la $t0, A      # Load the base address of array A into $t0
    la $t1, A2     # Load the base address of array A0 into $t1
    li $t2, 9      # Number of words to copy (3x3 matrix)

# COPIES A TO A2
copy_loop2:
    lw $t3, 0($t0) # Load word from A

    # #print $t3
    # li $v0, 1
    # move $a0, $t3
    # syscall #works fine

    sw $t3, 0($t1) # Store word into A0

    addi $t0, $t0, 4 # Move to the next word in A
    addi $t1, $t1, 4 # Move to the next word in A0
    subi $t2, $t2, 1 # Decrement the counter
    bnez $t2, copy_loop2 # If counter is not zero, repeat the loop

#    # print a0[0]
#     la $t1, A2
#     lw $t0, 0($t1) # Load the first word from A0
#     li $v0, 1 # print integer
#     move $a0, $t0 # value of x
#     syscall

    # make the first column of A0 = b 
    
    la $t0, A0
    
    la $t1, b
    
    lw $t2, 0($t1)  # b[0]
    lw $t3, 4($t1) # b[1]
    lw $t4, 8($t1) # b[2]


    sw  $t2, 0($t0) # A0[0][0] = b[0]
    sw  $t3, 12($t0) # A0[1][0] = b[1]
    sw  $t4, 24($t0) # A0[2][0] = b[2]

    # make the first column of A1 = b

    la $t0, A1
    sw  $t2, 4($t0) # A1[0][1] = b[0]
    sw  $t3, 16($t0) # A1[1][1] = b[1]
    sw  $t4, 28($t0) # A1[2][1] = b[2]


    # make the first column of A2 = b

    la $t0, A2
    sw  $t2, 8($t0) # A2[0][2] = b[0]
    sw  $t3, 20($t0) # A2[1][2] = b[1]
    sw  $t4, 32($t0) # A2[2][2] = b[2]


    # beq $t5, 2, solve_2x2


    #print $s7

    # li $v0, 1
    # move $a0, $s7
    # syscall


    jal solve_3x3


    j exit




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

    # # print newline 
    # li $v0, 4
    # la $a0, newline
    # syscall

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
    
    # li $v0, 1
    # move $a0, $t0
    # syscall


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
    beq $s6, $zero, divide_by_zero_error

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
    





exit:
    # Load the print syscall number and print the exit message
    lw $v0, print_syscall                 # Syscall for print string
    la $a0, exit_message
    syscall

    li $v0, 10                            # Exit syscall
    syscall

#-----------------------------------------------------
# Parse Line - Extracts coefficients for x, y, z, and constant
parse_line:
    la $a3, line_buffer                   # Start parsing line_buffer
    li $t7, 0                             # Temporary storage for coefficients or constant
    li $t4, 1                             # Sign multiplier (1 for positive, -1 for negative)
    li $t9, 1                             # Flag: 1 for coefficients, 0 for constant





parse_char:
    lb $t6, 0($a3)                        # Load byte from line buffer
    beqz $t6, end_parse_line              # End of line (null terminator)

    # Handle spaces
    li $v1, 32                            # ASCII for space
    beq $t6, $v1, skip_char

    # Detect '=' indicating start of constant
    li $v1, 61                            # ASCII '='
    beq $t6, $v1, switch_to_constant

    # Detect variable symbols
    li $v1, 120                           # ASCII 'x'
    beq $t6, $v1, store_coeff_x
    li $v1, 121                           # ASCII 'y'
    beq $t6, $v1, store_coeff_y
    li $v1, 122                           # ASCII 'z'
    beq $t6, $v1, store_coeff_z

    # Handle '-' sign
    li $v1, 45                            # ASCII '-'
    beq $t6, $v1, handle_negative

    # Handle '+' sign (optional)
    li $v1, 43                            # ASCII '+'
    beq $t6, $v1, skip_char

    # Convert ASCII digit to integer and accumulate
    li $v1, 48                            # ASCII '0'
    li $t8, 57                            # ASCII '9'
    blt $t6, $v1, skip_char               # Skip if non-digit
    bgt $t6, $t8, skip_char               # Skip if non-digit
    sub $t6, $t6, $v1                     # Convert ASCII to integer

    # Accumulate coefficient or constant
    mul $t7, $t7, 10                      # Shift previous digits
    add $t7, $t7, $t6                     # Add new digit
    j next_parse_char

store_coeff_x:


    #append to array A  

    # la $t0, A

    mul $t7, $t7, $t4 # Apply sign to coefficient


    sw $t7, 0($s2) # Store coefficient

    # addi $s2, $s2, 4 # Increment coefficient counter
    addi $s2,$s2, 4


    li $t7, 0
    li $t4, 1
    j next_parse_char

store_coeff_y:


    #append to array A  

    mul $t7, $t7, $t4

    sw $t7, 0($s2) # Store coefficient

    # sw $t7, coeff_y
    
    # addi $s2, $s2, 4 # Increment coefficient counter

    addi $s2,$s2, 4
    
    li $t7, 0
    li $t4, 1
    j next_parse_char

store_coeff_z:
   
   
    # la $t0, A

    #append to array A  

    mul $t7, $t7, $t4

    sw $t7, 0($s2) # Store coefficient

    
    # sw $t7, coeff_z
    # addi $s2, $s2, 4 # Increment coefficient counter

    addi $s2,$s2, 4

    li $t7, 0
    li $t4, 1
    j next_parse_char


handle_negative:
    li $t4, -1                            # Set sign to negative
    j next_parse_char



switch_to_constant:
    li $t9, 0                             # Switch to parsing constant
    li $t4, 1                             # Reset sign multiplier for constant
    j next_parse_char

skip_char:
    addiu $a3, $a3, 1                     # Move to the next character
    j parse_char

next_parse_char:
    addiu $a3, $a3, 1                     # Move to the next character
    j parse_char

end_parse_line:
    # Apply sign multiplier and store constant if parsing constant
    beq $t9, $zero, store_constant
    jr $ra                                # Return to caller

store_constant:

    # append to b arary 


    mul $t7, $t7, $t4                     # Apply sign to constant
    
    # sw $t7, constant                      # Store constant
    sw $t7, 0($s1)
    addi $s1, $s1, 4   # to save the offset of the next element in the array
    jr $ra                                # Return to caller

#-----------------------------------------------------
# Display Parsed Data



display_parsed_data:

    # #print  coff_x_label

    # li $v0, 4
    # la $a0, TEST_PROMPT
    # syscall
    

    # store all elements of array A in $t0, then print them
    # Load the matrix A


    la $s7, A
    lw $t0 , 28($s7)
    
    la $s7, b
    lw $t0 , 4($s7)

    
#  # Print $t0
#     li $v0, 1
#     move $a0, $t0
#     syscall

    # Print newline
    li $v0, 4
    la $a0, newline
    syscall

    # Print newline
    li $v0, 4
    la $a0, newline
    syscall

   


    jr $ra                                # Return to caller







file_input_loop:



    # addi $sp, $sp, -4     # Save $ra for main
    # sw $ra, 0($sp)

    # Prompt user to enter the file name or path
    li $v0, 4               # System call code for print_string
    la $a0, INPUT_FILE_PROMPT     # Load address of file prompt message
    syscall                 # Print file prompt

    # Read the file path into line_buffer
    li $v0, 8               # System call code for read_string
    la $a0, SELECTED_FILE_NAME     # Load address of buffer to store file path
    li $a1, 256             # Set maximum buffer size
    syscall                 # Read file path string into line_buffer

    # Remove newline character if present at the end of line_buffer
    la $t0, SELECTED_FILE_NAME     # Load address of line_buffer into $t0
    li $t1, 0               # Initialize index to 0
remove_newline:
    lb $t2, 0($t0)          # Load byte from line_buffer at index
    beq $t2, 0, try_open_file # If null terminator, go to try_open_file
    addi $t0, $t0, 1        # Increment pointer to next character
    addi $t1, $t1, 1        # Increment index
    j remove_newline        # Loop until end of string

try_open_file:
    subi $t0, $t0, 1        # Move pointer back to last character
    li $t2, 10              # ASCII code for newline
    beq $t2, 10, null_terminate # If newline, replace with null
    j open_file             # Otherwise, proceed to open the file

null_terminate:
    sb $zero, 0($t0)        # Replace newline with null terminator

open_file:


    j continue_program



print_selection_prompt:

    addi $sp, $sp, -4     # Save $ra for main
    sw $ra, 0($sp)

    loop_here:

    li $v0, 4
    la $a0, SELECTION_PROMPT_PART1
    syscall
    
    li $v0, 4
    la $a0, SELECTION_PROMPT_PART2
    syscall
    
    li $v0, 4
    la $a0, SELECTION_PROMPT_PART3
    syscall


    # Get input (first character only)
    li $v0, 8
    la $a0, SELECTED_OUTPUT_OPTION
    li $a1, 64  # Allow for a maximum of 64 characters
    syscall

    # Load the first character of the input

    lb $t0, SELECTED_OUTPUT_OPTION
    # lb $t0, 0(SELECTED_OUTPUT_OPTION)  # $t0 = first character

    # Check if input is 's'
    li $t1, 's'
    beq $t0, $t1, valid_input

    # Check if input is 'S'
    li $t1, 'S'
    beq $t0, $t1, valid_input

    # Check if input is 'f'
    li $t1, 'f'
    beq $t0, $t1, valid_input

    # Check if input is 'F'
    li $t1, 'F'
    beq $t0, $t1, valid_input


    # Invalid input
    j loop_here


    #### 
    lw $ra, 0($sp)
    addi $sp, $sp, 4
    ####

    jr $ra


valid_input:
    # Print confirmation message (optional)

    li $v0, 4
    la $a0, PROMPT_VALID_INPUT
    syscall


    li $v0, 4
    la $a0, selected_way_to_save_output
    syscall

    #### 
    lw $ra, 0($sp)
    addi $sp, $sp, 4
    ####

    jr $ra








get_input_file_name:


    # Print input file prompt
    li $v0, 4
    la $a0, INPUT_FILE_PROMPT
    syscall


    # Get input file name
    li $v0, 8
    la $a0, SELECTED_FILE_NAME
    li $a1, 128
    syscall

    jr $ra


print_welcome_msg:

    #PRINT LINE SEPARATOR

    li $v0, 4
    la $a0, LINE_SEPARATOR
    syscall


    li $v0, 4
    la $a0, WELCOME_MSG
    syscall



    #PRINT LINE SEPARATOR
    li $v0, 4
    la $a0, LINE_SEPARATOR
    syscall

    jr $ra


divide_by_zero_error:
    
    li $v0, 4
    la $a0, DIVIDE_BY_ZERO_ERROR_MESSAGE
    syscall

    j exit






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
