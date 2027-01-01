; ==============================================
; EXPERIMENT 07(C)(ii): FIND MINIMUM OF TEN NUMBERS
; MICROCONTROLLER: 8051
; ==============================================
;
; AIM:
; Find the smallest among ten 8-bit numbers.
;
; MEMORY:
; 30H - 39H = Ten input numbers
; 40H       = Minimum value
;
; REGISTERS:
; R0 = Memory pointer
; R2 = Number counter
; A  = Current minimum
; B  = Temporary storage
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
        MOV A,@R0       ; First number is minimum
        MOV R2,#09H     ; Remaining nine numbers
        INC R0

CHECK:  MOV B,A         ; Save current minimum
        MOV A,@R0       ; Get next number
        CLR C
        SUBB A,B        ; Compare next with minimum
        JNC SKIP        ; If greater or equal, keep minimum

        MOV A,@R0       ; Load new minimum
        SJMP NEXT

SKIP:   MOV A,B         ; Restore old minimum

NEXT:   INC R0          ; Point to next number
        DJNZ R2,CHECK   ; Repeat nine times

        MOV 40H,A       ; Store minimum

STOP:   SJMP STOP       ; Stop execution