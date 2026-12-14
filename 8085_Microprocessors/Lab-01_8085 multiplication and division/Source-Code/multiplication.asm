; Lab 1 – Exercise 01: 
; 8-bit Multiplication and Division
; Experiment 01 contains two sections:
; Experiment 01(a): Assembly Language Program to Multiply Two 8-bit Signed/Unsigned Numbers.
; Experiment 01(b): Assembly Language Program for Signed/Unsigned Division of Two Numbers.

;Let's begin with Experiment 01(a):
; Register roles
; A: HAccumulator (low byte)
; B: First input number
; C: Loop counter (second input)
; D: High byte / carry counter

;trial code for multiplication
; DATA

; CODE
START:  NOP
        MVI D, 00H
        MVI A, 00H

        LXI H, 4150H
        MOV B, M
        INX H
        MOV C, M

LOOP:   ADD B
        JNC NEXT
        INR D

NEXT:   DCR C
        JNZ LOOP

        STA 4152H
        MOV A, D
        STA 4153H

        HLT

; For example, 80H × 02H = 0100H

; Main Instructions
; Instruction	  Meaning
; MVI D,00H	Clear D register
; MVI A,00H	Clear accumulator
; LXI H,4150H	Load input memory address
; MOV B,M	Load first number into B
; INX H	        Move to next memory address
; MOV C,M	Load second number into C
; ADD B	        Add B to accumulator
; JNC NEXT	Jump if no carry
; INR D	        Increment high-byte register if carry occurs
; DCR C	        Decrease multiplication counter
; JNZ LOOP	Repeat until counter becomes zero
; STA 4152H	Store lower result
; MOV A,D	Move higher result into accumulator
; STA 4153H	Store higher result
; HLT	        Stop execution