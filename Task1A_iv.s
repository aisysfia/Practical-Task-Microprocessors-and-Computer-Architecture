; --- Updated Register Addresses (STM32F401RE) ---
RCC_AHB1ENR     EQU     0x40023830
GPIOB_MODER     EQU     0x40020400  ; Port B Mode Register
GPIOB_ODR       EQU     0x40020414  ; Task 1A-iv requires ODR

                AREA    main_code, CODE, READONLY
                EXPORT  __main
                ENTRY

__main          PROC
                ; 1. Enable Clock for Port A (Bit 0) AND Port B (Bit 1)
                LDR     R0, =RCC_AHB1ENR
                LDR     R1, [R0]
                ORR     R1, R1, #0x03        ; Binary 0011 enables both ports
                STR     R1, [R0]

                ; 2. Configure PB0 as Output (Bits 1:0 of GPIOB_MODER set to 01)
                LDR     R0, =GPIOB_MODER
                LDR     R1, [R0]
                BIC     R1, R1, #0x03        ; Clear bits 0 and 1
                ORR     R1, R1, #0x01        ; Set bit 0 to 1 (Output)
                STR     R1, [R0]

loop            ; 3. Use ODR to turn PB0 ON
                LDR     R0, =GPIOB_ODR
                LDR     R1, [R0]             ; Read current register state
                ORR     R1, R1, #0x01        ; Set Bit 0 (PB0) to 1
                STR     R1, [R0]             ; Write back to register

                B       loop                 ; Keep LED ON
                ENDP
                
                ALIGN
                END