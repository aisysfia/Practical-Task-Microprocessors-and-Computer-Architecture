; --- Register Addresses (STM32F401RE) ---
RCC_AHB1ENR     EQU     0x40023830  ; Reset and Clock Control
GPIOA_MODER     EQU     0x40020000  ; GPIOA Mode Register
GPIOA_ODR       EQU     0x40020014  ; GPIOA Output Data Register

                AREA    main_code, CODE, READONLY
                EXPORT  __main
                ENTRY

__main          PROC
                ; 1. Enable Clock for GPIOA (Bit 0 of RCC_AHB1ENR)
                LDR     R0, =RCC_AHB1ENR
                LDR     R1, [R0]
                ORR     R1, R1, #0x01
                STR     R1, [R0]

                ; 2. Configure PA5 as Output (Bits 11:10 of MODER set to 01)
                LDR     R0, =GPIOA_MODER
                LDR     R1, [R0]
                BIC     R1, R1, #(0x3 << 10) ; Clear bits 10 and 11
                ORR     R1, R1, #(0x1 << 10) ; Set bit 10 to 1 (Output)
                STR     R1, [R0]

loop            ; 3. Toggle LED1 (PA5) using ODR 
                LDR     R0, =GPIOA_ODR
                LDR     R1, [R0]
                EOR     R1, R1, #0x20        ; Toggle bit 5
                STR     R1, [R0]

                ; 4. Call Delay Subroutine
                BL      delay

                B       loop
                ENDP

; --- Delay Subroutine ---
delay           PROC
                LDR     R2, =500000         ; Adjust value for visible blink
d_loop          SUBS    R2, R2, #1
                BNE     d_loop
                BX      LR
                ENDP

                ALIGN
                END