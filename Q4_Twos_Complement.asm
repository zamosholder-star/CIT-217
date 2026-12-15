.data
prompt: .asciiz "Enter an integer: "
result: .asciiz "Two's complement = "
newline: .asciiz "\n"

.text
.globl main
main:
    li $v0, 4
    la $a0, prompt
    syscall
    li $v0, 5
    syscall
    move $t0, $v0
    li $t1, -1           # all 32 bits are 1
    li $t2, 1
    # Calculation uses XOR and addition only.
    xor $t3, $t0, $t1     # invert every bit
    add $t3, $t3, $t2     # add 1
    li $v0, 4
    la $a0, result
    syscall
    li $v0, 1
    move $a0, $t3
    syscall
    li $v0, 4
    la $a0, newline
    syscall
    li $v0, 10
    syscall
