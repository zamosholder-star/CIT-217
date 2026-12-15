.data
prompt: .asciiz "Enter x: "
result: .asciiz "x^3 + 2x^2 + 3x + 4 = "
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
    # Compute x^2 and x^3.
    mul $t1, $t0, $t0
    mul $t2, $t1, $t0
    sll $t3, $t1, 1       # 2x^2
    sll $t4, $t0, 1       # 2x
    addu $t4, $t4, $t0    # 3x
    addu $t5, $t2, $t3
    addu $t5, $t5, $t4
    addiu $t5, $t5, 4
    li $v0, 4
    la $a0, result
    syscall
    li $v0, 1
    move $a0, $t5
    syscall
    li $v0, 4
    la $a0, newline
    syscall
    li $v0, 10
    syscall
