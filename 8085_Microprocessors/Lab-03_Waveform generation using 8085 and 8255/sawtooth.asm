; =====================================================
; EXPERIMENT 05(A): SAWTOOTH WAVE GENERATION
; PROCESSOR: 8085
; =====================================================
; AIM:
; Generate a sawtooth waveform using 8255 and DAC.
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

        XRA A           ; Clear accumulator

SAW:    OUT 00H         ; Send digital value to DAC
        INR A           ; Increase value
        JNZ SAW         ; Repeat until overflow
        JMP SAW         ; Continue from 00H

        HLT             ; Not normally reached

; NOTE:
; Port A address (00H) and control register address (03H)
; are assumed for this program.
; Verify these addresses with the actual 8085 trainer kit
; before hardware execution.