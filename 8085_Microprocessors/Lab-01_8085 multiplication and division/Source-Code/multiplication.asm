
; ============================================================
; MICROPROCESSORS AND MICROCONTROLLERS LAB
; EXPERIMENT NO. 01 (a)
; ============================================================
;
; TITLE:
; ASSEMBLY LANGUAGE PROGRAM TO MULTIPLY TWO 8-BIT
; SIGNED/UNSIGNED NUMBERS
;
; ------------------------------------------------------------
; 1. AIM
; ------------------------------------------------------------
; To implement an 8085 assembly language program to multiply
; two 8-bit signed or unsigned numbers using repeated addition.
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
; 2. Initialize register D and accumulator A to zero.
; 3. Load the starting memory address 4150H into HL.
; 4. Move the first input number from memory into B.
; 5. Increment HL to point to the next memory location.
; 6. Move the second input number from memory into C.
;
; PART B: CHECK ZERO AND MULTIPLY
;
; 7. Check whether the second input number is zero.
; 8. If it is zero, skip multiplication and store zero.
; 9. Otherwise, clear the accumulator.
; 10. Add the first number (B) to accumulator A.
; 11. Check the carry flag after addition.
; 12. If carry occurs, increment register D.
; 13. Decrement register C.
; 14. Repeat addition until register C becomes zero.
;
; PART C: STORE THE RESULT
;
; 15. Store the lower byte of the product at 4152H.
; 16. Move register D into accumulator A.
; 17. Store the higher byte at 4153H.
;
; PART D: SIGNED MULTIPLICATION
;
; 18. Read the multiplication mode from memory location 4154H.
; 19. If the mode is 00H, finish as unsigned multiplication.
; 20. If the mode is 01H, check the sign bit of the first number.
; 21. If the first number is negative, subtract the second
;     number from the higher byte of the product.
; 22. Check the sign bit of the second number.
; 23. If the second number is negative, subtract the first
;     number from the higher byte of the product.
; 24. Terminate the program.
;
; ------------------------------------------------------------
; 4. MEMORY LOCATIONS
; ------------------------------------------------------------
;
; 4150H = First input number
; 4151H = Second input number
; 4152H = Lower byte of product (LSB)
; 4153H = Higher byte of product (MSB)
; 4154H = Multiplication mode
;
; MODE:
; 00H = Unsigned multiplication
; 01H = Signed multiplication
;
; ------------------------------------------------------------
; 5. ASSEMBLY LANGUAGE PROGRAM
; ------------------------------------------------------------

        JMP START          ; Jump to the START label

START:  NOP                ; No operation

; INITIALIZATION

        MVI D, 00H         ; Clear D register (higher byte)
        MVI A, 00H         ; Clear accumulator A

; LOAD INPUT NUMBERS

        LXI H, 4150H       ; Load HL with first input address
        MOV B, M           ; Load first number into B
        INX H              ; Point to the next memory location
        MOV C, M           ; Load second number into C

; CHECK WHETHER THE SECOND INPUT IS ZERO

        MOV A, C           ; Copy second number into A
        ORA A              ; Check whether A is zero
        JZ STORE           ; If zero, jump to STORE

        XRA A              ; Clear accumulator before multiplication

; UNSIGNED MULTIPLICATION USING REPEATED ADDITION

LOOP:   ADD B              ; Add first number to accumulator A
        JNC NEXT           ; Jump if no carry occurs
        INR D              ; Increment D if carry occurs

NEXT:   DCR C              ; Decrement multiplication counter
        JNZ LOOP           ; Repeat while C is not zero

; STORE THE 16-BIT PRODUCT

STORE:  STA 4152H          ; Store lower byte of product
        MOV A, D           ; Move higher byte from D into A
        STA 4153H          ; Store higher byte of product

; CHECK MULTIPLICATION MODE

        LDA 4154H          ; Load multiplication mode
        CPI 01H            ; Compare mode with 01H (signed)
        JNZ DONE           ; If not signed, jump to DONE

; SIGNED CORRECTION: CHECK FIRST INPUT

        LDA 4150H          ; Load first input number
        ANI 80H            ; Check sign bit (bit 7)
        JZ CHECK_SECOND    ; If positive, check second input

        LDA 4151H          ; Load second input number
        MOV E, A           ; Temporarily save it in E
        LDA 4153H          ; Load higher byte of product
        SUB E              ; Subtract second input from higher byte
        STA 4153H          ; Store corrected higher byte

; SIGNED CORRECTION: CHECK SECOND INPUT

CHECK_SECOND:

        LDA 4151H          ; Load second input number
        ANI 80H            ; Check sign bit (bit 7)
        JZ DONE            ; If positive, finish

        LDA 4150H          ; Load first input number
        MOV E, A           ; Temporarily save it in E
        LDA 4153H          ; Load higher byte of product
        SUB E              ; Subtract first input from higher byte
        STA 4153H          ; Store corrected higher byte

; END OF PROGRAM

DONE:   HLT                ; Stop program execution


; ------------------------------------------------------------
; 6. MAIN INSTRUCTIONS AND THEIR MEANINGS
; ------------------------------------------------------------
;
; JMP START  - Unconditionally jump to START.
; NOP        - Perform no operation.
; MVI        - Move immediate 8-bit data into a register.
; LXI        - Load immediate 16-bit data into a register pair.
; MOV        - Copy data between registers or memory and registers.
; INX H      - Increment HL register pair by one.
; ORA A      - OR accumulator with itself; checks zero.
; JZ         - Jump if zero flag is set.
; XRA A      - XOR accumulator with itself; clears A.
; ADD B      - Add register B to accumulator A.
; JNC        - Jump if carry flag is not set.
; INR D      - Increment register D by one.
; DCR C      - Decrement register C by one.
; JNZ        - Jump if zero flag is not set.
; STA        - Store accumulator directly into memory.
; LDA        - Load accumulator directly from memory.
; CPI        - Compare accumulator with immediate data.
; ANI        - AND accumulator with immediate data.
; SUB E      - Subtract register E from accumulator A.
; HLT        - Halt program execution.
;
; ------------------------------------------------------------
; 7. REGISTER ROLES
; ------------------------------------------------------------
;
; A  - Accumulator: Holds the lower byte during multiplication
;      and is also used for arithmetic and signed correction.
;
; B  - First input number.
;
; C  - Second input number and repeated-addition counter.
;
; D  - Higher byte of the product / carry counter.
;
; E  - Temporary register used during signed correction.
;
; HL - Memory pointer used to access input memory locations.
;
; ------------------------------------------------------------
; 8. OBSERVATION AND TEST CASES
; ------------------------------------------------------------
;
; A. UNSIGNED MULTIPLICATION (4154H = 00H)
;
; Test 1:
; Input:  4150H = 05H
;         4151H = 03H
; Output: 4152H = 0FH
;         4153H = 00H
; Calculation: 5 x 3 = 15 = 000FH
;
; Test 2:
; Input:  4150H = FFH
;         4151H = 02H
; Output: 4152H = FEH
;         4153H = 01H
; Calculation: 255 x 2 = 510 = 01FEH
;
; Test 3:
; Input:  4150H = FFH
;         4151H = FFH
; Output: 4152H = 01H
;         4153H = FEH
; Calculation: 255 x 255 = 65025 = FE01H
;
; Test 4:
; Input:  4150H = 00H
;         4151H = FFH
; Output: 4152H = 00H
;         4153H = 00H
; Calculation: 0 x 255 = 0
;
; B. SIGNED MULTIPLICATION (4154H = 01H)
;
; Test 1:
; Input:  4150H = 05H
;         4151H = 03H
; Output: 4152H = 0FH
;         4153H = 00H
; Calculation: 5 x 3 = 15
;
; Test 2:
; Input:  4150H = FFH
;         4151H = 02H
; Output: 4152H = FEH
;         4153H = FFH
; Calculation: -1 x 2 = -2 = FFFEH
;
; Test 3:
; Input:  4150H = FFH
;         4151H = FFH
; Output: 4152H = 01H
;         4153H = 00H
; Calculation: -1 x -1 = 1 = 0001H
;
; Test 4:
; Input:  4150H = 80H
;         4151H = 02H
; Output: 4152H = 00H
;         4153H = FFH
; Calculation: -128 x 2 = -256 = FF00H
;
; Test 5:
; Input:  4150H = 00H
;         4151H = FFH
; Output: 4152H = 00H
;         4153H = 00H
; Calculation: 0 x -1 = 0
;
; ------------------------------------------------------------
; 9. RESULT
; ------------------------------------------------------------
; Thus, the 8085 assembly language program for multiplying
; two 8-bit signed or unsigned numbers using repeated addition
; was implemented and tested successfully in GNU Simulator.
; The 16-bit product is stored in two consecutive memory
; locations: 4152H (lower byte) and 4153H (higher byte).
;
; ------------------------------------------------------------
; 10. TASK
; ------------------------------------------------------------
; Complete the unsigned multiplication of two 8-bit numbers.
; This program also includes signed multiplication as an
; additional implementation.
;
; ============================================================
; END OF EXPERIMENT NO. 01 (a)
; ============================================================