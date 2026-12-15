.data
prompt: .asciiz "Enter an integer: "
result: .asciiz "15 times input (shifts/addition) = "
verify: .asciiz "\n15 times input (mult/mflo) = "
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
    # Required calculation: 15n = 8n + 4n + 2n + n.
    sll $t1, $t0, 3
    sll $t2, $t0, 2
    sll $t3, $t0, 1
    addu $t4, $t1, $t2
    addu $t4, $t4, $t3
    addu $t4, $t4, $t0

    # Separate verification using multiplication.
    li $t5, 15
    mult $t0, $t5
    mflo $t6
    li $v0, 4
    la $a0, result
    syscall
    li $v0, 1
    move $a0, $t4
    syscall
    li $v0, 4
    la $a0, verify
    syscall
    li $v0, 1
    move $a0, $t6
    syscall
    li $v0, 4
    la $a0, newline
    syscall
    li $v0, 10
    syscall
