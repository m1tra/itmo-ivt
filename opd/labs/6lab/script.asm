            ORG 0x0
V0 :        WORD $DEFAULT, 0x180 ;
V1:         WORD $DEFAULT, 0x180 ;
V2:         WORD $INT1, 0x180 ;
V3:         WORD $INT2, 0x180 ;
V4:         WORD $DEFAULT, 0x180 ;
V5:         WORD $DEFAULT, 0x180 ;
V6:         WORD $DEFAULT, 0x180 ;
V7:         WORD $DEFAULT, 0x180 ;

            ORG 0x19
x:          WORD 0x0001

max:        WORD 0x001A
min:        WORD 0xFFE8

DEFAULT:    IRET

START:      DI ; ВУ-3 ВУ-2
            CLA 
            OUT 0x1 
            OUT 0x3 
            OUT 0xB
            OUT 0xD
            OUT 0x11
            OUT 0x15
            OUT 0x19
            OUT 0x1D

            LD #2
            OUT 0x5
            LD #3
            OUT 0x7
            
            EI

MAIN:       DI
            LD x
            DEC
            DEC
            CALL CHECK
            ST x
            NOP             ;проверка check СМОТРЕТЬ X записать  0x10 в IR 2
            EI
            JUMP MAIN

INT1:       DI              ;vu-2 handler
            IN 4
            NOP             ;проверка in смотреть AC 3
            NEG
            CALL CHECK
            ST x
            NOP             ;проверка check смотреть X записать  0x10 в IR 4
            EI
            IRET

INT2:       DI              ;vu-3 handler
            LD x            
            ASL
            ASL
            ADD x
            NEG
            ADD #4
            NOP            ;проверка результата фнукции смотреть AC
            OUT 6
            EI
            IRET

CHECK:      CMP max
            BPL REPLACE
            CMP min
            BMI REPLACE
            RET

REPLACE:    LD max
            RET


