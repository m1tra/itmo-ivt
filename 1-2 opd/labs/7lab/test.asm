ORG 0x04C6

START:
    CALL TEST1
    CALL TEST2
    CALL TEST3
    CALL TEST4

    LD #0x1
    AND CHECK1
    AND CHECK2
    AND CHECK3
    AND CHECK4
    ST RESULT
 
STOP:
    HLT

RESULT: WORD 0x0 ;4d1
CHECK1: WORD 0x0
CHECK2: WORD 0x0
CHECK3: WORD 0x0
CHECK4: WORD 0x0

RES1: WORD 0x0080
RES2: WORD 0x0000
RES3: WORD 0x00FF
RES4: WORD 0x0000

M1: WORD 0x7010 ;  
M2: WORD 0x0000
M3: WORD 0xFE01
M4: WORD 0xFF01

; 70 + 10 = 80
; N=1 Z=0 V=1 C=0

TEST1:
    LD M1
    WORD 0x94DA

    BPL ERROR1      ; если N=0
    BEQ ERROR1      ; если Z=1
    BVC ERROR1      ; если V=0
    BCS ERROR1      ; если C=1

    CMP RES1
    BNE ERROR1

    LD #0x1
    ST CHECK1
    CLA
    RET

ERROR1:
    CLA
    ST CHECK1
    RET

; 00 + 00 = 00
; N=0 Z=1 V=0 C=0

TEST2:
    LD M2
    WORD 0x94DB

    BNE ERROR2      ; если Z=0
    BMI ERROR2      ; если N=1
    BVS ERROR2      ; если V=1
    BCS ERROR2      ; если C=1

    CMP RES2
    BNE ERROR2

    LD #0x1
    ST CHECK2
    CLA
    RET

ERROR2:
    CLA
    ST CHECK2
    RET

; FE + 01 = FF
; N=1 Z=0 V=0 C=0

TEST3:
    LD M3
    WORD 0x94DC

    BZS ERROR3      ; если Z=1
    BPL ERROR3      ; если N=0
    BVS ERROR3      ; если V=1
    BCS ERROR3      ; если C=1

    CMP RES3
    BNE ERROR3

    LD #0x1
    ST CHECK3
    CLA
    RET

ERROR3:
    CLA
    ST CHECK3
    RET

; FF + 01 = 00
; N=0 Z=1 V=0 C=1

TEST4:
    LD M4
    WORD 0x94DD

    BNE ERROR4      ; если Z=0
    BMI ERROR4      ; если N=1
    BVS ERROR4      ; если V=1
    BCC ERROR4      ; если C=0

    CMP RES4
    BNE ERROR4

    LD #0x1
    ST CHECK4
    CLA
    RET

ERROR4:
    CLA
    ST CHECK4
    RET