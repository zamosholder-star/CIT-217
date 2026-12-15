.text
.globl main
main:
    and $s2, $t8, $t7
    li $v0, 10
    syscall
