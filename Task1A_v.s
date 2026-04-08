; --- Task 1A(v): Blink External LED2 using GPIOB_ODR ---
; Hardware: Red LED on PB0 with 220 ohm resistor to GND

; --- Register Address Definitions ---
RCC_AHB1ENR     EQU     0x40023830  ; Clock Control
GPIOB_MODER     EQU     0x40020400  ; Port B Mode Register
GPIOB_ODR       EQU     0x40020414  ; Port B Output Data Register

                AREA    main_code, CODE, READONLY
                EXPORT  __main
                ENTRY

__main          PROC
                ; 1. Enable Clock for Port B (Bit 1)
                LDR     R0, =RCC_AHB1ENR
                LDR     R1, [R0]
                ORR     R1, R1, #0x02        ; Set bit 1
                STR     R1, [R0]

                ; 2. Configure PB0 as Output (Bits 1:0 = 01)
                LDR     R0, =GPIOB_MODER
                LDR     R1, [R0]
                BIC     R1, R1, #0x03        ; Clear bits 0 and 1
                ORR     R1, R1, #0x01        ; Set bit 0 to 1
                STR     R1, [R0]

loop            ; 3. Turn PB0 ON using ODR
                LDR     R0, =GPIOB_ODR
                LDR     R1, [R0]
                ORR     R1, R1, #0x01        ; Set bit 0 High
                STR     R1, [R0]
                
                BL      delay                ; Wait

                ; 4. Turn PB0 OFF using ODR
                LDR     R0, =GPIOB_ODR
                LDR     R1, [R0]
                BIC     R1, R1, #0x01        ; Clear bit 0 Low
                STR     R1, [R0]
                
                BL      delay                ; Wait

                B       loop                 ; Repeat forever
                ENDP

; --- Delay Subroutine ---
delay           PROC
                LDR     R2, =800000          ; Delay constant
d_loop          SUBS    R2, R2, #1           ; Decrement R2
                BNE     d_loop               ; Branch if not zero
                BX      LR                   ; Return to caller
                ENDP

                ALIGN
                END