# S7 = A
# S6 = DET(A)
# S5 = DET(A0)
# S4 = DET(A1)
# S3 = DET(A2)

.data
    # Testing matrix for 2x2 system
    # A: .word 2, 3       # First row of 2x2 matrix [2, 3]
    #    .word 1, -1      # Second row of 2x2 matrix [1, -1]
    

   

    A:     .word 2, 3, 1
           .word 4, 2, 2
           .word 1, 1, 2
    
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
    selected_way_to_save_output: .asciiz ""



    SELECTION_PROMPT_PART1: .asciiz "Enter your selection:\n"
    SELECTION_PROMPT_PART2: .asciiz " 1. Enter 'f' or 'F' to save into output file\n"
    SELECTION_PROMPT_PART3: .asciiz " 2. Enter 's' or 'S' to print the output on Screen\n"

    INPUT_FILE_PROMPT: .asciiz "Enter the name of the input file:\n"
    WELCOME_MSG: .asciiz "Welcome to the Determinant Calculator\n"
    LINE_SEPARATOR: .asciiz "----------------------\n"

    PROMPT_VALID_INPUT: .asciiz "YOUR SELECTION IS VALID!\n"
    SELECTED_FILE_NAME: .space 128
    SELECTED_OUTPUT_OPTION: .asciiz ""


    # SELECTION_PROMPT: .asciiz "Enter your selection:\n 1. Enter 'f' or 'F' to save the into output file\n
    # 2. Enter 's' or 'S' to print  the output on Screen \n "

.text
.globl main

main:

    
    
    # addi $sp, $sp, -4     # Save $ra for main
    # sw $ra, 0($sp)

    # Print welcome message
    jal print_welcome_msg  # Print welcome message

    # Get input file name
    jal get_input_file_name


    jal print_selection_prompt





    # lw $ra, 0($sp)        # Restore $ra for main
    # addi $sp, $sp, 4      # Reclaim stack space
    

    #print back to main
    
    li $v0, 4
    la $a0, x_string

    syscall

    # Exit program
    li $v0, 10          # Exit syscall
    syscall


    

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


    # Print selected file name
    li $v0, 4
    la $a0, SELECTED_FILE_NAME
    syscall


    # this is fine prints the file name that has been provided

    jr $ra



# get_selection:
#     li $v0, 5
#     syscall
#     jr $ra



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


# ask_for_input:
#     li $v0, 4
#     la $a0, input_prompt
#     syscall

#     li $v0, 5
#     syscall
    


#     jr $ra









