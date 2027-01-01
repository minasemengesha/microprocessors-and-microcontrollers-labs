; ==============================================
; EXPERIMENT 09(A): ADDITION USING JUMP
; MICROCONTROLLER: 8051
; ==============================================
;
; AIM:
; Add three 8-bit numbers and store the
; 16-bit result.
;
; INPUT:
; 79H, F5H, E2H
;
; RESULT:
; R0 = Lower byte
; R6 = Higher byte
;
; EXPECTED RESULT:
; 79H + F5H + E2H = 0250H
;
; REGISTERS:
; A  = Accumulator
; R0 = Lower result
; R6 = Higher result

START:  MOV A,#79H      ; Load first number
        ADD A,#0F5H     ; Add second number
        MOV R0,A        ; Save lower partial result

        MOV A,#00H
        ADDC A,#00H     ; Capture first carry
        MOV R6,A        ; Save higher byte

        MOV A,R0        ; Restore partial result
        ADD A,#0E2H     ; Add third number
        MOV R0,A        ; Save final lower byte

        MOV A,R6        ; Load higher byte
        ADDC A,#00H     ; Add final carry
        MOV R6,A        ; Save final higher byte

STOP:   SJMP STOP       ; Stop execution

; NOTE:
; ADD and ADDC instructions perform the three-number addition.
; SJMP STOP is used to keep the program running after completion.
; The jump instruction is not used in the addition calculation.