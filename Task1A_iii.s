; --- Updated Register Addresses (STM32F401RE) ---
RCC_AHB1ENR     EQU     0x40023830
GPIOB_MODER     EQU     0x40020400  ; Port B Mode Register
GPIOB_BSRR      EQU     0x40020418  ; Port B Bit Set/Reset Register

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

loop            ; 3. Continuously illuminate LED2 (PB0) using BSRR
                LDR     R0, =GPIOB_BSRR
                MOV     R1, #0x01            ; Set Bit 0 (PB0 High)
                STR     R1, [R0]

                ; Program remains in this loop with LED ON
                B       loop
                ENDP
                
                ALIGN
                END