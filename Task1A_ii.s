; --- Register Addresses (STM32F401RE) ---
RCC_AHB1ENR     EQU     0x40023830  ; Reset and Clock Control
GPIOA_MODER     EQU     0x40020000  ; GPIOA Mode Register
GPIOA_BSRR      EQU     0x40020018  ; GPIOA Bit Set/Reset Register (Modified) 

                AREA    main_code, CODE, READONLY
                EXPORT  __main
                ENTRY

__main          PROC
                ; 1. Enable Clock for GPIOA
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

loop            ; 3. Use BSRR to blink LED1 (PA5) 
                LDR     R0, =GPIOA_BSRR
                
                ; Turn LED ON (Set bit 5)
                MOV     R1, #(1 << 5)        ; Value: 0x00000020
                STR     R1, [R0]
                
                BL      delay                ; Wait

                ; Turn LED OFF (Reset bit 5 using bit 21)
                MOV     R1, #(1 << 21)       ; Value: 0x00200000 (16 + 5 = 21)
                STR     R1, [R0]
                
                BL      delay                ; Wait

                B       loop
                ENDP

; --- Delay Subroutine ---
delay           PROC
                LDR     R2, =800000          ; Slightly higher value for visible blink
d_loop          SUBS    R2, R2, #1
                BNE     d_loop
                BX      LR
                ENDP

                ALIGN
                END