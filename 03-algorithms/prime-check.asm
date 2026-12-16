# Prime Number Check
# Computer Architecture - PUC-SP (2026)
# Checks whether an integer greater than 1 is prime.

.data
prompt: .asciiz "Digite um numero: "
messageP: .asciiz "\nPrimo"
messageNP: .asciiz "\nNao e primo"

.text

# Display the input prompt
addi $v0, $zero, 4
la $a0, prompt
syscall

# Read an integer from the user
addi $v0, $zero, 5
syscall
move $t0, $v0

# Initialize the first possible divisor
li $t6, 2

for:
# If the divisor reaches the input value, the number is prime
beq $t6, $t0, Primo

# Calculate the remainder of the division
rem $t3, $t0, $t6

# If the remainder is zero, the number is not prime
beq $t3, $zero, NP

# Increment the divisor
addi $t6, $t6, 1

# Continue testing possible divisors
j for

NP:
# Display the message for a non-prime number
addi $v0, $zero, 4
la $a0, messageNP
syscall
j fim

Primo:
# Display the message for a prime number
addi $v0, $zero, 4
la $a0, messageP
syscall

fim:
