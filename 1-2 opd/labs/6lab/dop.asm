; поменять порядок ВУ программно на базе моего скрипта

ORG 0x0
V0:         WORD $DEFAULT,     0x180
V1:         WORD $DEFAULT,     0x180
V2:         WORD $INT_HANDLER, 0x180     ; ВУ-2
V3:         WORD $INT_HANDLER, 0x180     ; ВУ-3
V4:         WORD $DEFAULT,     0x180
V5:         WORD $DEFAULT,     0x180
V6:         WORD $DEFAULT,     0x180
V7:         WORD $DEFAULT,     0x180


ORG 0x19

x:          WORD 0x0001
max:        WORD 0x001A
min:        WORD 0xFFE8


DEFAULT:
            IRET


START:
            DI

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


MAIN:
            DI
            LD x
            DEC
            DEC
            CALL CHECK
            ST x
            NOP
            EI
            JUMP MAIN


INT_HANDLER:
            DI
            
            CALL HANDLE_VU3
            CALL HANDLE_VU2

            EI
            IRET


HANDLE_VU3:
            LD x
            ASL
            ASL
            ADD x
            NEG
            ADD #4
            NOP
            OUT 0x6
            RET


HANDLE_VU2:
            IN 0x4
            NOP
            NEG
            CALL CHECK
            ST x
            NOP
            RET


CHECK:
            CMP max
            BPL REPLACE
            CMP min
            BMI REPLACE
            RET


REPLACE:
            LD max
            RET