;реализуйте функцию подсчёта n члена арифметической прогрессии
;через хвостовую рекурсию

ORG 0x0
START:
    LD a
    PUSH
    LD d
    PUSH
    LD n
    PUSH
    CALL function
    POP
    POP
    POP
    ST result
    HLT

a:      WORD 0x1
d:      WORD 0x4
n:      WORD 0x3
result: WORD 0x0

;1 5 9 n=3 d=4
;a
;a+d
;a+d+d


function:
    LD &1
    CMP #1
    BEQ base

    LD &3
    ADD &2
    ST &3

    LD &1
    DEC
    ST &1

    JUMP function

base:
    RET