.text
.globl main
main:
    ori $s1, $zero, 5
    li $v0, 10
    syscall
