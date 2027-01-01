; ==============================================
; EXPERIMENT 07(C)(i): FIND MAXIMUM OF TEN NUMBERS
; MICROCONTROLLER: 8051
; ==============================================
;
; AIM:
; Find the largest among ten 8-bit numbers.
;
; MEMORY:
; 30H - 39H = Ten input numbers
; 40H       = Maximum value
;
; REGISTERS:
; R0 = Memory pointer
; R2 = Number counter
; A  = Current maximum
;
; DATA:
; 12H,45H,23H,67H,34H
; 89H,56H,78H,11H,50H

        MOV 30H,#12H
        MOV 31H,#45H
        MOV 32H,#23H
        MOV 33H,#67H
        MOV 34H,#34H
        MOV 35H,#89H
        MOV 36H,#56H
        MOV 37H,#78H
        MOV 38H,#11H
        MOV 39H,#50H

        MOV R0,#30H     ; Point to first number
        MOV A,@R0       ; First number is maximum
        MOV R2,#09H     ; Remaining nine numbers
        INC R0

CHECK:  MOV B,A         ; Save current maximum
        MOV A,@R0       ; Get next number
        CLR C
        SUBB A,B        ; Compare next with maximum
        JC SKIP         ; If smaller, keep maximum
        JZ SKIP         ; If equal, keep maximum

        MOV A,@R0       ; Load new maximum
        SJMP NEXT

SKIP:   MOV A,B         ; Restore old maximum

NEXT:   INC R0          ; Point to next number
        DJNZ R2,CHECK   ; Repeat nine times

        MOV 40H,A       ; Store maximum

STOP:   SJMP STOP       ; Stop execution