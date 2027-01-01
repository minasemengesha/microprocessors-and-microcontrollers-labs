; =====================================================
; EXPERIMENT 05(C): SQUARE WAVE GENERATION
; PROCESSOR: 8085
; =====================================================
; AIM:
; Generate a square waveform using 8255 and DAC.
;
; I/O MAP (ASSUMED - VERIFY WITH TRAINER KIT):
; Port A       = 00H
; Control Port = 03H
;
; CONTROL WORD:
; 80H = All ports output, Mode 0.
;
; REGISTER:
; A = Digital output value
; DE = Delay counter

        MVI A,80H       ; Configure 8255
        OUT 03H         ; Send control word

REPEAT: XRA A           ; Load zero
        OUT 00H         ; Output LOW level
        CALL DELAY      ; Wait

        MVI A,FFH       ; Load maximum value
        OUT 00H         ; Output HIGH level
        CALL DELAY      ; Wait

        JMP REPEAT      ; Repeat continuously

; ---------------------------------
; DELAY SUBROUTINE
; ---------------------------------
DELAY:  LXI D,FFFFH     ; Load delay count

WAIT:   DCX D           ; Decrease counter
        MOV A,D         ; Copy high byte
        ORA E           ; Check both bytes
        JNZ WAIT        ; Continue until zero

        RET             ; Return to main program

; NOTE:
; Port A address (00H) and control register address (03H)
; are assumed for this program.
; Verify these addresses with the actual 8085 trainer kit
; before hardware execution.