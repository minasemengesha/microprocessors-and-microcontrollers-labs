; ==============================================
; EXPERIMENT 09(B): FACTORIAL USING CALL
; MICROCONTROLLER: 8051
; ==============================================
;
; AIM:
; Calculate factorial using CALL and RETURN.
;
; INPUT:
; 05H
;
; OUTPUT:
; 30H = Factorial result
;
; EXPECTED:
; 5! = 120 = 78H
;
; REGISTERS:
; A  = Accumulator
; B  = Multiplication register
; R0 = Counter
; R7 = Result

START:  MOV A,#05H      ; Load input number
        MOV R0,A        ; Initialize counter
        MOV R7,#01H     ; Initialize result

        LCALL FACT      ; Call factorial routine

        MOV 30H,R7      ; Store result

STOP:   SJMP STOP       ; Stop execution

; ----------------------------------
; FACTORIAL SUBROUTINE
; ----------------------------------
FACT:   MOV A,R7        ; Load current result
        MOV B,R0        ; Load multiplier
        MUL AB          ; Multiply A by B
        MOV R7,A        ; Save lower result

        DJNZ R0,FACT    ; Repeat until counter zero

        RET             ; Return to main program