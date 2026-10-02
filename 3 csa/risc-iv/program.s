.text
.org 0x88

_start:

addi a0, zero, 0x80
addi a1, zero, 0x84
addi a2, zero, 0x0A
addi a4, zero, 0x1f

addi s2, zero, 0x200
addi s3, zero, 0x00
addi s5, zero, 0x5f

addi sp, zero, 0x400

mv a3, s2

jal ra, recurse

beqz s4, pack
j error

; pstr: package_len, let1, let2, ... let31

; a0 - i
; a1 - o
; a2 - \n ascii
; a3 - buffer pointer (временный)
; a4 - buffer len 

; s1 - длина пакета  
; s2 - временные буфер для переписаной строки(капсом)
; s3 - адрес pstr строки
; s4 - флаг ошибки
; s5 - пустые символы

; 
recurse:
    lb t0, 0(a0) ; загружаю символ из инпута

    beq  t0, a2, recurse_end  ; символ == \n
    beq  s1, a4, recurse_error ; счётчик символов в пакете == 31

    addi  s1, s1, 1 

    addi t1, zero, 0x61 ; верхняя граница маленьких букв в аски
    bgt  t1, t0, not_lowercase

    addi t1, zero, 0x7A ; нижняя граница маленьких букв в аски
    bgt  t0, t1, not_lowercase

    addi t0, t0, -32 ; переводим в верхний регистр строку

not_lowercase:

    sb t0, 0(a3) ; сохраняем по указателю временного буфера букву

    addi a3, a3, 1 


    addi sp, sp, -4 
    sw ra, 0(sp)

    jal ra, recurse

    lw ra, 0(sp)
    addi sp, sp, 4

    jr ra

recurse_end:
    jr ra

recurse_error:
    addi s4, zero, 1
    jr ra


pack:
    mv a3, s2

    sb s1, 0(s3) ; сохраняем в основном буфере длину строки
    addi s3, s3 , 1 
    
load_letters:

    beq s1, t2, fill_rest ; t2 - счётчик записанных букв

    lb t1, 0(a3) ; t1 - буква из временного буфера

    sb t1, 0(a1) ; m[0x84] = t1
    sb t1, 0(s3) ; m[0x00] = t1

    addi a3, a3 , 1 
    addi s3, s3 , 1 

    addi t2, t2, 1

    j load_letters

fill_rest:

    beq s1, a4, end

    sb s5, 0(s3)  

    addi s1, s1 , 1 
    addi s3, s3 , 1 

    j fill_rest


error:

    lui  t0, %hi(0xCCCCCCCC)
    addi t0, t0, %lo(0xCCCCCCCC)

    sw t0, 0(a1)

    j end


end:
    halt

