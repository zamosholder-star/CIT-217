.text
.globl main
main:
    srl $t0, $t8, 2
    li $v0, 10
    syscall
