# Greatest Common Divisor
# Computer Architecture - PUC-SP (2026)
# Calculates the GCD of two positive integers
# using the Euclidean algorithm.

.data
promptA: .asciiz "Digite o valor de A (inteiro e positivo): "
promptB: .asciiz "Digite o valor de B (inteiro e positivo): "
message: .asciiz "O MDC calculado e: "

.text

# Display the first input prompt
addi $v0, $zero, 4
la $a0, promptA
syscall

# Read the first integer
addi $v0, $zero, 5
syscall
move $t0, $v0

# Display the second input prompt
addi $v0, $zero, 4
la $a0, promptB
syscall

# Read the second integer
addi $v0, $zero, 5
syscall
move $t1, $v0

loop:
# Stop when the second value becomes zero
beq $t1, $zero, MDC

# Calculate the remainder of the division
rem $t2, $t0, $t1

# Update the values for the next iteration
move $t0, $t1
move $t1, $t2
j loop

MDC:
# Store the greatest common divisor in $t5
move $t5, $t0

# Display the output message
addi $v0, $zero, 4
la $a0, message
syscall

# Display the greatest common divisor
addi $v0, $zero, 1
add $a0, $zero, $t5
syscall
