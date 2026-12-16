# Grade Statistics
# Computer Architecture - PUC-SP (2026)
# Finds the maximum, minimum, and number of grades below five.

# Initialize the base memory address and loop counter
li $s0, 268500992
li $s1, 0

# Initialize sample grades
li $t0, 1
li $t1, 2
li $t2, 3
li $t3, 4
li $t4, 5
li $t5, 6
li $t6, 7
li $t7, 8
li $t8, 9
li $t9, 10

# Store grades in consecutive memory addresses
sw $t0, ($s0)
sw $t1, 4($s0)
sw $t2, 8($s0)
sw $t3, 12($s0)
sw $t4, 16($s0)
sw $t5, 20($s0)
sw $t6, 24($s0)
sw $t7, 28($s0)
sw $t8, 32($s0)
sw $t9, 36($s0)

# Initialize maximum and minimum with the first grade
lw $t5, ($s0)
lw $t6, ($s0)

# Initialize the counter for grades below five
sub $t7, $t7, $t7

loop:
# Exit after processing all ten grades
beq $s1, 10, fim

# Load the current grade
lw $s2, ($s0)

# Update the maximum if the current grade is greater
slt $s3, $t5, $s2
beq $s3, 0, nao_maior
addi $t5, $s2, 0

nao_maior:
# Update the minimum if the current grade is smaller
slt $s3, $s2, $t6
beq $s3, 0, nao_menor
addi $t6, $s2, 0

nao_menor:
# Increment the counter if the current grade is below five
slti $s3, $s2, 5
beq $s3, 0, continua
addi $t7, $t7, 1

continua:
# Advance to the next memory address
addi $s0, $s0, 4

# Increment the loop counter
addi $s1, $s1, 1
j loop

fim:
# Expected results: $t5 = 10, $t6 = 1, $t7 = 4
