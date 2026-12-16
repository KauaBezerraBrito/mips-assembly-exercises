# While Loop
# Computer Architecture - PUC-SP (2026)
# Implements a loop with a counter and arithmetic operations.

# Initialize values, counter, and loop limit
li $t0, 8
li $t1, 4
li $t2, 0
li $t3, 3

loop:
# Exit when the counter reaches the limit
beq $t2, $t3, fim

# Update the accumulated value
add $t1, $t1, $t0

# Increment the counter
addi $t2, $t2, 1

# Return to the beginning of the loop
j loop

fim:
# Calculate the final result
add $t5, $t0, $t1

# Expected result: $t5 = 36
