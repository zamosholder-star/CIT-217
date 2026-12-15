# ProceduresPractice.asm
# Zane Mosholder
# MARS: delayed branching must be unchecked.
.data
resultLabel: .asciiz "Result: "
newline:     .asciiz "\n"
.text
.globl main
main:
    li $a0, 9              # Argument: integer to triple (also tested with 6).
    jal TripleValue
    move $t0, $v0          # Save the returned value before $v0 becomes a syscall code.
    la $a0, resultLabel
    li $v0, 4
    syscall
    move $a0, $t0
    li $v0, 1
    syscall
    la $a0, newline
    li $v0, 4
    syscall
    li $v0, 10
    syscall
TripleValue:
    add $t1, $a0, $a0      # $t1 = twice the argument.
    add $v0, $t1, $a0      # Return value: $v0 = three times the argument.
    jr $ra
