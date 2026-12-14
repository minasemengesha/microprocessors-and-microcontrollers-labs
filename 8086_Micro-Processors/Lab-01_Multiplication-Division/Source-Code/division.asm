; Lab 1 – Exercise 01: 
; 8-bit Multiplication and Division
; Experiment 01 contains two sections:
; Experiment 01(a): Assembly Language Program to Multiply Two 8-bit Signed/Unsigned Numbers.
; Experiment 01(b): Assembly Language Program for Signed/Unsigned Division of Two Numbers.

; Let's begin with Experiment 01(b):
; Register roles
; A: Holds the current dividend/remainder.
; B: Holds the divisor.
; C: Counts the quotient.

;trial code for division
; DATA

; CODE
        JMP START

START:  NOP
        LXI H, 2050H
        MOV B, M       ; B = Divisor
        INX H
        MOV A, M       ; A = Dividend
        MVI C, 00H     ; C = Quotient

LOOP:   CMP B          ; Compare A with B
        JC DONE        ; If A < B, division ends
        SUB B          ; A = A - B
        INR C          ; Quotient = Quotient + 1
        JMP LOOP

DONE:   MOV A, C       ; Move quotient to A
        STA 2052H      ; Store quotient
        HLT
        
; for example, 10H ÷ 02H = 05H

; Main Instructions
; Instruction	  Meaning
; CMP B	         Compare A with B
; JC DONE	 Jump if A is smaller than B
; SUB B	         Subtract B from A
; INR C	         Increase quotient by 1
; JMP LOOP	 Repeat subtraction
; STA 2052H	 Store quotient in memory