; ============================================================
; MICROPROCESSORS AND MICROCONTROLLERS LAB
; EXPERIMENT NO. 01 (b)
; ============================================================
;
; TITLE:
; ASSEMBLY LANGUAGE PROGRAM TO DIVIDE TWO 8-BIT NUMBERS
;
; ------------------------------------------------------------
; 1. AIM
; ------------------------------------------------------------
; To implement an 8085 assembly language program to divide
; two 8-bit unsigned numbers using repeated subtraction.
;
; ------------------------------------------------------------
; 2. APPARATUS
; ------------------------------------------------------------
; 1. GNU Simulator
; 2. Personal Computer (PC)
;
; ------------------------------------------------------------
; 3. ALGORITHM
; ------------------------------------------------------------
;
; PART A: INITIALIZATION AND INPUT
;
; 1. Start the program.
; 2. Load HL with the starting memory address 2050H.
; 3. Move the divisor from memory into register B.
; 4. Increment HL to point to the next memory location.
; 5. Move the dividend from memory into accumulator A.
; 6. Initialize register C to zero to store the quotient.
;
; PART B: CHECK DIVISOR
;
; 7. Save the dividend temporarily in register D.
; 8. Check whether the divisor is zero.
; 9. If the divisor is zero, skip division and indicate an
;    error using FFH as the quotient output.
; 10. Otherwise, restore the dividend into accumulator A.
;
; PART C: DIVISION USING REPEATED SUBTRACTION
;
; 11. Compare accumulator A with divisor B.
; 12. If A is smaller than B, finish the division.
; 13. Otherwise, subtract B from A.
; 14. Increment register C to count the quotient.
; 15. Repeat comparison and subtraction until A is smaller
;     than B.
;
; PART D: STORE THE RESULT
;
; 16. Save the remaining value in A as the remainder.
; 17. Store the quotient at memory location 2052H.
; 18. Store the remainder at memory location 2053H.
; 19. Store the success status at memory location 2054H.
; 20. Terminate the program.
; ------------------------------------------------------------
; 4. MEMORY LOCATIONS
; ------------------------------------------------------------
;
; 2050H = Divisor
; 2051H = Dividend
; 2052H = Quotient
; 2053H = Remainder (additional output)
; 2054H = Status (00H = success, 01H = division by zero)
;
; NOTE:
; If divisor is zero:
; 2052H = FFH (error indicator)
; 2053H = Original dividend
; 2054H = 01H (division-by-zero status)
;
; ------------------------------------------------------------
; 5. ASSEMBLY LANGUAGE PROGRAM
; ------------------------------------------------------------

        JMP START          ; Jump to START label

START:  NOP                ; No operation

; LOAD INPUT NUMBERS

        LXI H, 2050H       ; Load HL with divisor address
        MOV B, M           ; Load divisor into B
        INX H              ; Point to next memory location
        MOV A, M           ; Load dividend into accumulator A

; INITIALIZE QUOTIENT AND SAVE DIVIDEND

        MVI C, 00H         ; Initialize quotient counter to zero
        MOV D, A           ; Save original dividend in D

; CHECK WHETHER DIVISOR IS ZERO

        MOV A, B           ; Copy divisor into accumulator
        ORA A              ; Check whether divisor is zero
        JZ DIV_ZERO        ; If zero, jump to error handling

        MVI A, 00H         ; Set status to success
        STA 2054H          ; Store success status
        MOV A, D           ; Restore original dividend into A

; DIVISION USING REPEATED SUBTRACTION

LOOP:   CMP B              ; Compare dividend/remainder with divisor
        JC DONE            ; If A is smaller than B, finish

        SUB B              ; Subtract divisor from accumulator
        INR C              ; Increment quotient counter
        JMP LOOP           ; Repeat division

; STORE QUOTIENT AND REMAINDER

DONE:   MOV D, A           ; Save remainder temporarily in D
        MOV A, C           ; Move quotient into accumulator
        STA 2052H          ; Store quotient in memory

        MOV A, D           ; Move remainder into accumulator
        STA 2053H          ; Store remainder in memory

        HLT                ; Stop program execution

; DIVISION BY ZERO HANDLING

DIV_ZERO:

        MVI A, 01H         ; Set division-by-zero status
        STA 2054H          ; Store error status

        MVI A, FFH         ; FFH indicates division-by-zero error
        STA 2052H          ; Store error indicator as quotient

        MOV A, D           ; Restore original dividend
        STA 2053H          ; Store original dividend as remainder

        HLT                ; Stop program execution


; ------------------------------------------------------------
; 6. MAIN INSTRUCTIONS AND THEIR MEANINGS
; ------------------------------------------------------------
;
; JMP START - Unconditionally jump to START.
; NOP       - Perform no operation.
; LXI H     - Load immediate 16-bit data into HL.
; MOV B,M   - Copy memory data pointed to by HL into B.
; INX H     - Increment HL register pair by one.
; MOV A,M   - Copy memory data into accumulator A.
; MVI C     - Load immediate data into register C.
; MOV D,A   - Copy accumulator data into D.
; MOV A,B   - Copy register B into accumulator A.
; ORA A     - OR accumulator with itself; checks zero.
; JZ        - Jump if zero flag is set.
; CMP B     - Compare accumulator A with register B.
; JC        - Jump if carry flag is set.
; SUB B     - Subtract register B from accumulator A.
; INR C     - Increment register C by one.
; STA       - Store accumulator directly into memory.
; HLT       - Halt program execution.
;
; ------------------------------------------------------------
; 7. REGISTER ROLES
; ------------------------------------------------------------
;
; A - Accumulator:
;     Holds the dividend and the changing remainder during
;     repeated subtraction.
;
; B - Divisor:
;     Holds the number used for repeated subtraction.
;
; C - Quotient counter:
;     Counts how many times the divisor is subtracted.
;
; D - Temporary register:
;     Saves the original dividend and later holds the remainder.
;
; HL - Memory pointer:
;      Points to the input memory locations.
;
; ------------------------------------------------------------
; 8. OBSERVATION AND TEST CASES
; ------------------------------------------------------------
;
; TEST 1:
; Input:
; 2050H = 02H (Divisor)
; 2051H = 08H (Dividend)
;
; Calculation:
; 08H / 02H = 04H
;
; Output:
; 2052H = 04H (Quotient)
; 2053H = 00H (Remainder)
;
; TEST 2:
; Input:
; 2050H = 05H (Divisor)
; 2051H = 14H (Dividend)
;
; Calculation:
; 14H / 05H = 04H, remainder 00H
;
; Output:
; 2052H = 04H
; 2053H = 00H
;
; TEST 3:
; Input:
; 2050H = 05H (Divisor)
; 2051H = 17H (Dividend)
;
; Calculation:
; 17H / 05H = 04H, remainder 03H
;
; Output:
; 2052H = 04H
; 2053H = 03H
;
; TEST 4:
; Input:
; 2050H = 03H (Divisor)
; 2051H = 15H (Dividend)
;
; Calculation:
; 15H / 03H = 07H, remainder 00H
;
; Output:
; 2052H = 07H
; 2053H = 00H
;
; TEST 5:
; Input:
; 2050H = 00H (Divisor)
; 2051H = 08H (Dividend)
;
; Calculation:
; Division by zero is undefined.
;
; Output:
; 2052H = FFH (Error indicator)
; 2053H = 08H (Original dividend)
;
; ------------------------------------------------------------
; 9. RESULT
; ------------------------------------------------------------
; Thus, the 8085 assembly language program for dividing two
; 8-bit unsigned numbers using repeated subtraction was
; implemented. The quotient is stored at 2052H, the
; remainder at 2053H, and the status at 2054H.
; Simulator testing is required to verify all test cases.
;
; ------------------------------------------------------------
; 10. TASK
; ------------------------------------------------------------
; Implement division of two 8-bit numbers using repeated
; subtraction and store the quotient in memory.
;
; This program also includes remainder storage and
; division-by-zero handling as additional improvements.
;
; ============================================================
; END OF EXPERIMENT NO. 01 (b)
; ============================================================
