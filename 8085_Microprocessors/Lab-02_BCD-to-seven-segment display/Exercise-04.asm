
; ============================================================
;
; LAB 2 - EXERCISE 04
; BCD TO SEVEN-SEGMENT DISPLAY USING 8085
;
; ============================================================
; 1. AIM
; To write an 8085 assembly language program that converts
; a BCD digit into its corresponding seven-segment display
; code using a lookup table.
;
; This program uses the COMMON-ANODE seven-segment code table.
;
; ============================================================
; 2. APPARATUS
; - Computer
; - GNUSim8085 simulator
; - 8085 microprocessor instruction set
; - Seven-segment display (for hardware implementation)
;
; ============================================================
; 3. ALGORITHM
;
; 1. Store the common-anode seven-segment codes in memory
;    locations 6000H through 6009H.
; 2. Read the input digit from memory location 6020H.
; 3. Check whether the input is between 00H and 09H.
; 4. If the input is valid, use it as an index into the
;    lookup table.
; 5. Read the corresponding seven-segment code.
; 6. Store the converted code at memory location 6050H.
; 7. If the input is invalid, store FFH at 6050H.
; 8. Stop execution.
;
; ============================================================
; 4. MEMORY MAP
;
; 6000H - 6009H : Common-anode lookup table
; 6020H         : Input BCD digit (00H - 09H)
; 6050H         : Seven-segment output code
;
; COMMON-ANODE LOOKUP TABLE:
;
; Digit     Segment Code
;   0          40H
;   1          79H
;   2          24H
;   3          30H
;   4          19H
;   5          12H
;   6          02H
;   7          78H
;   8          00H
;   9          10H
;
; ============================================================
; 5. PROGRAM
;
        JMP START

START:  NOP

; ------------------------------------------------------------
; STEP 1: STORE THE LOOKUP TABLE
; ------------------------------------------------------------

        LXI H, 6000H

        MVI A, 40H
        MOV M, A
        INX H

        MVI A, 79H
        MOV M, A
        INX H

        MVI A, 24H
        MOV M, A
        INX H

        MVI A, 30H
        MOV M, A
        INX H

        MVI A, 19H
        MOV M, A
        INX H

        MVI A, 12H
        MOV M, A
        INX H

        MVI A, 02H
        MOV M, A
        INX H

        MVI A, 78H
        MOV M, A
        INX H

        MVI A, 00H
        MOV M, A
        INX H

        MVI A, 10H
        MOV M, A

; ------------------------------------------------------------
; STEP 2: READ THE INPUT DIGIT
; ------------------------------------------------------------

        LDA 6020H
        CPI 0AH
        JNC INVALID

; ------------------------------------------------------------
; STEP 3: FIND THE CORRESPONDING TABLE ENTRY
; ------------------------------------------------------------

        MOV C, A
        MVI B, 00H

        LXI H, 6000H
        DAD B

; ------------------------------------------------------------
; STEP 4: READ AND STORE THE RESULT
; ------------------------------------------------------------

        MOV A, M
        STA 6050H

        HLT

; ------------------------------------------------------------
; STEP 5: HANDLE INVALID INPUT
; ------------------------------------------------------------

INVALID:
        MVI A, FFH
        STA 6050H

        HLT

; ============================================================
; 6. EXPLANATION OF IMPORTANT INSTRUCTIONS
;
; JMP START
; Transfers program execution to START.
;
; NOP
; Performs no operation.
;
; LXI H, 6000H
; Loads 6000H into the HL register pair.
;
; MVI A, 40H
; Loads immediate data 40H into accumulator A.
;
; MOV M, A
; Stores accumulator A into the memory location pointed
; to by HL.
;
; INX H
; Increments the HL register pair by one.
;
; LDA 6020H
; Loads the accumulator with the value stored at 6020H.
;
; CPI 0AH
; Compares accumulator A with immediate value 0AH.
;
; JNC INVALID
; Jumps to INVALID if the input is 0AH or greater.
;
; MOV C, A
; Copies the input digit into register C.
;
; MVI B, 00H
; Clears register B.
;
; DAD B
; Adds register pair BC to HL.
; This calculates the address of the selected table entry.
;
; MOV A, M
; Loads the selected lookup-table value into A.
;
; STA 6050H
; Stores the converted seven-segment code at 6050H.
;
; HLT
; Stops program execution.
;
; ============================================================
; 7. REGISTER USAGE
;
; A  : Accumulator; stores table values and output code.
; B  : High byte of the table index (00H).
; C  : Input digit and low byte of the table index.
; HL : Memory pointer used to access the lookup table.
;
; ============================================================
; 8. TEST CASES
;
; Input at 6020H       Expected output at 6050H
;
;     00H                       40H
;     01H                       79H
;     02H                       24H
;     03H                       30H
;     04H                       19H
;     05H                       12H
;     06H                       02H
;     07H                       78H
;     08H                       00H
;     09H                       10H
;
; Invalid input:
;     0AH or greater           FFH
;
; Example:
; Input  = 05H
; Output = 12H
;
; ============================================================
; 9. RESULT
;
; The 8085 assembly language program successfully converts
; a valid BCD digit into its corresponding common-anode
; seven-segment display code using a lookup table.
;
; ============================================================
; 10. CONCLUSION
;
; This experiment demonstrates how lookup tables and
; memory addressing can be used to convert BCD digits
; into seven-segment display codes.
;
; ============================================================