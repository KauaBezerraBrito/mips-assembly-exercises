# Minimum and Maximum
# Computer Architecture - PUC-SP (2026)
# Determines the minimum and maximum of two integers.

# Initialize the values
li $t0, 5
li $t1, 1

# Check whether $t0 is less than $t1
slt $s1, $t0, $t1
li $s2, 1
beq $s1, $s2, t0_menor

# Store the minimum and maximum when $t0 >= $t1
add $t5, $t1, 0
add $t6, $t0, 0
j fim

t0_menor:
# Store the minimum and maximum when $t0 < $t1
add $t5, $t0, 0
add $t6, $t1, 0

fim:
# Expected results: $t5 = 1, $t6 = 5
