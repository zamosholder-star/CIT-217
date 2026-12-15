# CIT-217 MIPS Portfolio

CIT-217 is my Computer Organization course at CCAC. This repository contains MIPS assembly programs I worked on during the semester using the MARS simulator. The programs cover basic arithmetic, bitwise operations, procedures, and memory.

## Program Overview

- [MemoryPractice.asm](MemoryPractice.asm) loads a score and a bonus from memory, adds them, and stores and prints the updated score.
- [ProceduresPractice.asm](ProceduresPractice.asm) calls a procedure that triples an integer and returns the result for the main program to print.
- [Q3a_Polynomial.asm](Q3a_Polynomial.asm) reads an integer and evaluates a cubic polynomial. [Q3b_Integer_Division.asm](Q3b_Integer_Division.asm) reads two integers and calculates a quotient using integer division.
- [Q4_Twos_Complement.asm](Q4_Twos_Complement.asm) flips the bits of an integer and adds one to get its two’s complement. [Q5_Multiply_By_15.asm](Q5_Multiply_By_15.asm) multiplies an integer by 15 using shifts and addition, then checks it with MIPS multiplication.
- The Q6 files are short exercises in translating machine code to MIPS instructions.

## What I Learned

I learned how to use load and store instructions to move values between memory and registers. I also practiced passing an argument in `$a0`, returning a result in `$v0`, and using `$ra` to return from a procedure.

## Reflection

One challenge was keeping track of which registers held values I still needed. In the procedure exercise, I had to save the result before reusing `$v0` for a syscall. That helped me see why the order of instructions matters in assembly.
