# Conditional Branching
# Computer Architecture - PUC-SP (2026)
# Implements an if/else conditional using MIPS instructions.

# Initialize the values
li $t0, 2
li $t1, 1

# Branch if the values are different
bne $t0, $t1, diferente

# Execute when the values are equal
li $t5, 6
j fim

diferente:
# Execute when the values are different
li $t5, 5

fim:
# Expected result: $t5 = 5
