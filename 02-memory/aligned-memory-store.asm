# Aligned Memory Store
# Computer Architecture - PUC-SP (2026)
# Calculates an aligned memory address and stores a value.

# Load sample digits into temporary registers
li $t0, 1
li $t1, 2
li $t2, 3
li $t3, 4
li $t4, 5
li $t5, 6
li $t6, 7
li $t7, 8

# Initialize the accumulator
li $s0, 0

# Calculate the sum of the digits
add $s0, $s0, $t0
add $s0, $s0, $t1
add $s0, $s0, $t2
add $s0, $s0, $t3
add $s0, $s0, $t4
add $s0, $s0, $t5
add $s0, $s0, $t6
add $s0, $s0, $t7

# Calculate the value to be stored
add $t8, $t6, $t7

# Initialize the base memory address and offset
li $s1, 268500992
li $t9, 0

loop:
# Find a four-byte aligned offset
addi $t9, $t9, 4
blt $t9, $s0, loop

# Calculate the final memory address
add $s1, $t9, $s1

# Store the value in memory
sw $t8, ($s1)
