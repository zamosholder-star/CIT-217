.data
promptX: .asciiz "Enter x: "
promptY: .asciiz "Enter y: "
result: .asciiz "(4x * y) / 3 = "
newline: .asciiz "\n"

.text
.globl main
main:
    li $v0, 4
    la $a0, promptX
    syscall
    li $v0, 5
    syscall
    move $t0, $v0
    li $v0, 4
    la $a0, promptY
    syscall
    li $v0, 5
    syscall
    move $t1, $v0
    # Multiply before dividing to reduce truncation.
    sll $t2, $t0, 2       # 4x
    mul $t3, $t2, $t1     # 4xy
    li $t4, 3
    div $t3, $t4
    mflo $t5             # quotient, truncated toward zero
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
