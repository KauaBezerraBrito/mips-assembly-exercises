# Sum of Digits
# Computer Architecture - PUC-SP (2026)
# Computes the sum of eight digits using MIPS registers.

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

# Accumulate the digits
add $s0, $s0, $t0
add $s0, $s0, $t1
add $s0, $s0, $t2
add $s0, $s0, $t3
add $s0, $s0, $t4
add $s0, $s0, $t5
add $s0, $s0, $t6
add $s0, $s0, $t7

# Expected result: $s0 = 36
