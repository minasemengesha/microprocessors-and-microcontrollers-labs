; Lab 1 – Exercise 01: 
; 8-bit multiplication and division
; Experiment 01 contains two sections:
; Experiment 01(a): Assembly Language Program to Multiply Two 8-bit Signed/Unsigned Numbers.
; Experiment 01(b): Assembly Language Program for Signed/Unsigned Division of Two Numbers.

;Let's begin with Experiment 01(a)

JMP START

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

;Register	Purpose
;  A	     Accumulator (low byte)
;  B	     First input number
;  C	     Loop counter (second input)
;  D	     High byte / carry counter