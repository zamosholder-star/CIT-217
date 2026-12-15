# MemoryPractice.asm
# Zane Mosholder
.data
.align 2
score:       .word 10
bonus:       .word 7
resultLabel: .asciiz "Updated score: "
newline:     .asciiz "\n"
.text
.globl main
main:
    la $t0, score         # $t0 holds the address of score.
    lw $t1, 0($t0)        # Load the score from memory.
    lw $t3, 4($t0)        # bonus is the next word, 4 bytes after score.
    add $t1, $t1, $t3     # Add bonus in a register; memory is still unchanged.
    sw $t1, 0($t0)        # Store the updated score back into memory.
    lw $t2, 0($t0)        # Reload the stored value for display.
    la $a0, resultLabel
    li $v0, 4
    syscall
    move $a0, $t2
    li $v0, 1
    syscall
    la $a0, newline
    li $v0, 4
    syscall
    li $v0, 10
    syscall
