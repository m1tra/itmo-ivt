ORG 0x36A ; Программа начинается с адреса 36A
STR_POINTER: WORD 0x643 ;  Размещаемая строка находится по адресу 643
WORD_POINTER: WORD 0x0000

START:  CLA 
        LD STR_POINTER
        ST WORD_POINTER

S1:     IN 0x07
        AND #0x40
        BEQ S1
        IN 0x06 ;0B
        ST (WORD_POINTER)

CMP #0x0A
BEQ PHLT

S2:     IN 0x07
        AND #0x40
        BEQ S2
        LD (WORD_POINTER)  ;000B
        SWAB ; 
        IN 0x06 ; 0C
        SWAB
        ST (WORD_POINTER)+ ;0C0B

SWAB
SXTB
CMP #0x0A
BEQ PHLT
JUMP S1

PHLT: HLT

ORG 0x643
WORD 0x0000