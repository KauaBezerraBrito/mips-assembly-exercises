# Threshold Classification
# Computer Architecture - PUC-SP (2026)
# Classifies an input value according to predefined thresholds.

.data
prompt: .asciiz "Digite o valor de radiacao: "
message: .asciiz "\nRadiacao Tipo: "

.text

# Display the input prompt
addi $v0, $zero, 4
la $a0, prompt
syscall

# Read an integer from the user
addi $v0, $zero, 5
syscall
move $t0, $v0

# Check whether the value is greater than or equal to 80
slti $s1, $t0, 80
beq $s1, $zero, tipo3

# Check whether the value is greater than or equal to 31
slti $s1, $t0, 31
beq $s1, $zero, tipo2

tipo1:
# Assign category 1
li $t5, 1
j saida

tipo2:
# Assign category 2
li $t5, 2
j saida

tipo3:
# Assign category 3
li $t5, 3
j saida

saida:
# Display the output message
addi $v0, $zero, 4
la $a0, message
syscall

# Display the resulting category
addi $v0, $zero, 1
add $a0, $zero, $t5
syscall
