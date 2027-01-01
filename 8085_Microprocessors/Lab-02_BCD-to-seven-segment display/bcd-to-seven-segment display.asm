; ============================================================
; MICROPROCESSORS AND MICROCONTROLLERS LAB
; EXPERIMENT NO. 04
; ============================================================
;
; TITLE:
; BCD TO SEVEN-SEGMENT DISPLAY USING 8085
;
; 1. AIM
; To convert a BCD digit into its corresponding
; seven-segment display code using a lookup table.
;
; 2. APPARATUS
; 1. GNU Simulator
; 2. Personal Computer
; 3. 8085 Microprocessor Trainer Kit (if available)
;
; 3. ALGORITHM
; 1. Start the program.
; 2. Store the common-anode lookup table in memory.
; 3. Read the BCD input from 6020H.
; 4. Check whether the input is between 00H and 09H.
; 5. If invalid, store FFH at 6050H.
; 6. Otherwise, add the input digit to the table address.
; 7. Read the corresponding seven-segment pattern.
; 8. Store the pattern at 6050H.
; 9. Stop execution.
;
; 4. MEMORY LOCATIONS
; 6000H-6009H = Lookup table
; 6020H       = Input BCD digit
; 6050H       = Output display pattern
;
; 5. ASSEMBLY PROGRAM
;
        JMP START

START:  NOP

; INITIALIZE COMMON-ANODE LOOKUP TABLE

        MVI A, 40H
        STA 6000H

        MVI A, 79H
        STA 6001H

        MVI A, 24H
        STA 6002H

        MVI A, 30H
        STA 6003H

        MVI A, 19H
        STA 6004H

        MVI A, 12H
        STA 6005H

        MVI A, 02H
        STA 6006H

        MVI A, 78H
        STA 6007H

        MVI A, 00H
        STA 6008H

        MVI A, 10H
        STA 6009H

; READ AND VALIDATE BCD INPUT

        LDA 6020H
        CPI 0AH
        JNC INVALID

; FIND CORRESPONDING TABLE ENTRY

        MOV C, A
        MVI B, 00H
        LXI H, 6000H
        DAD B

; STORE DISPLAY PATTERN

        MOV A, M
        STA 6050H
        HLT

; INVALID INPUT HANDLING

INVALID: MVI A, FFH
        STA 6050H
        HLT

; 6. REGISTER ROLES
;
; A  - Holds input and display pattern.
; B  - Holds zero for 16-bit address calculation.
; C  - Holds the input digit as table offset.
; HL - Points to the lookup table entry.
;
; 7. TEST CASES
;
; TEST 1:
; 6020H = 00H
; Expected 6050H = 40H
;
; TEST 2:
; 6020H = 05H
; Expected 6050H = 12H
;
; TEST 3:
; 6020H = 09H
; Expected 6050H = 10H
;
; TEST 4:
; 6020H = 0AH
; Expected 6050H = FFH
;
; 8. RESULT
; The program converts a valid BCD digit into its
; corresponding common-anode seven-segment code
; using a lookup table.
;
; ============================================================
; END OF EXPERIMENT NO. 04
; ============================================================