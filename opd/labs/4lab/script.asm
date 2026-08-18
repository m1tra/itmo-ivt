ORG 0x116
START: ; f(x+1) + f(y+1) + f(z) + 1
    CLA
    ST result
    LD x
    INC
    PUSH
    CALL $function
    POP
    INC
    SUB result
    ST result ;f3f0 -3088 
    LD y
    INC 
    PUSH
    CALL $function
    POP
    INC
    ADD result
    ST result ;F011
    LD z
    PUSH
    CALL $function
    POP ; ВЕРНУЛО F010
    DEC
    ADD result
    ST result ;F00F
    HLT
    z: WORD 0x0
    y: WORD 0x03E8 
    x: WORD 0xFC18
    result: WORD 0xD031 ;-11248 D410

ORG 0x651
function: ;
    LD &1
    BPL exit; проверяю на пплюс отсекаю положительные числа
    SUB var1
    BMI exit; проверяю на минус 
    BEQ exit; z=1
    ADD var1
    ASL
    ASL
    SUB &1
    SUB var2
    JUMP return
    exit: LD var1
    return: ST &1
    RET 
    var1: WORD 0xF010
    var2: WORD 0x005C