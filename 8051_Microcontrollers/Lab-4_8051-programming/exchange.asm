; ============================================
; EXPERIMENT 07(A): EXCHANGE TWO DATA VALUES
; MICROCONTROLLER: 8051
; ============================================
;
; AIM:
; Exchange two 8-bit data values in internal RAM.
;
; MEMORY LOCATIONS:
; 30H = First data
; 31H = Second data
;
; REGISTER:
; A = Accumulator used for exchanging data.
;
; ALGORITHM:
; 1. Load two values into memory.
; 2. Move the first value into A.
; 3. Exchange A with the second memory value.
; 4. Store A in the first memory location.
; 5. Stop.

        MOV 30H,#25H    ; Store first value
        MOV 31H,#45H    ; Store second value

        MOV A,30H       ; Load first value into A
        XCH A,31H       ; Exchange A with memory 31H
        MOV 30H,A       ; Store exchanged value

STOP:   SJMP STOP       ; Stop execution here