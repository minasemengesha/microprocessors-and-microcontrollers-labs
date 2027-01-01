; =====================================================
; EXPERIMENT 05(B): TRIANGULAR WAVE GENERATION
; PROCESSOR: 8085
; =====================================================
; AIM:
; Generate a triangular waveform using 8255 and DAC.
;
; I/O MAP (ASSUMED - VERIFY WITH TRAINER KIT):
; Port A       = 00H
; Control Port = 03H
;
; CONTROL WORD:
; 80H = All ports output, Mode 0.
;
; REGISTER:
; A = Digital value sent to DAC.

        MVI A,80H       ; Configure 8255
        OUT 03H         ; Send control word

        XRA A           ; Start from zero

UP:     OUT 00H         ; Output increasing value
        INR A           ; Increment accumulator
        JNZ UP          ; Continue increasing

        MVI A,FFH       ; Start decreasing from FFH

DOWN:   DCR A           ; Decrement accumulator
        OUT 00H         ; Output decreasing value
        JNZ DOWN       ; Continue until zero

        JMP UP          ; Repeat waveform

        HLT             ; Not normally reached


; NOTE:
; Port A address (00H) and control register address (03H)
; are assumed for this program.
; Verify these addresses with the actual 8085 trainer kit
; before hardware execution.