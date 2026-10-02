
.text
.org 0x88

_start:

    movea.l 0x80, A0       ; ввод
    movea.l 0x84, A1       ; вывод
    movea.l 0x500, A2      ; таблица переходов
    movea.l 0x600, A3      ; буфер
    movea.l 0xFFF, A7      ; стэК

    ; D0 - текущий аски
    ; D1 - собираемый 24-битный пакет
    ; D2 - количество символов в четвёрке
    ; D3 - Base64 значение
    ; D4 - количество =
    ; D5 - временные значения
    ; D6 - количество декодированых байтов в буфере
    ; D7 - количество прочитанных входных символов

    clr.l D1
    clr.l D2
    clr.l D3
    clr.l D4
    clr.l D5
    clr.l D6
    clr.l D7
    

loop:

    ; overflow
    cmp.b 64, D7
    beq overflow_handler

    move.b (A0), D0

    ; \n
    cmp.b 0x0A, D0
    beq from_buffer_to_output

    add.b 1, D7

    ; = 
    cmp.b 0x3D, D0
    beq padding_handler

    clr.l D3
    move.b 0(A2,D0), D3

    ; -1 invalid_ascii
    cmp.b -1, D3
    beq invalid_skip

  
    lsl.l 6, D1
    or.l D3, D1

    add.b 1, D2

    cmp.b 4, D2
    beq parse_result

    jmp loop


padding_handler:

    add.b 1, D4

    cmp.b 2, D4
    bgt invalid_skip

    lsl.l 6, D1

    add.b 1, D2

    cmp.b 4, D2
    beq parse_result

    jmp loop


parse_result:
    jsr decode_quartet
    jmp clear_result


decode_quartet:

    move.l D1, D5
    lsr.l 16, D5
    jsr save_byte

    cmp.b 2, D4
    beq decode_quartet_end

    move.l D1, D5
    lsr.l 8, D5
    jsr save_byte

    cmp.b 1, D4
    beq decode_quartet_end

    move.l D1, D5
    jsr save_byte


decode_quartet_end:
    rts


save_byte:
    move.b D5, (A3)+
    add.l 1, D6
    rts

clear_result:

    clr.l D1
    clr.l D2
    clr.l D4

    jmp loop


from_buffer_to_output:

    cmp.b 0, D2
    bne error_handler

    movea.l 0x600, A3
    clr.l D7


output_loop:

    cmp.l D6, D7
    beq end

    move.b 0(A3,D7), D5
    move.b D5, (A1)

    add.l 1, D7
    jmp output_loop


overflow_handler:

    move.l 0xCCCCCCCC, (A1)
    jmp end


invalid_skip:

    move.b (A0), D0

    cmp.b 0x0A, D0
    beq error_handler

    jmp invalid_skip


error_handler:

    move.l -1, (A1)
    jmp end


end:

    halt

.data
.org 0x500

ascii_00: .byte -1
ascii_01: .byte -1
ascii_02: .byte -1
ascii_03: .byte -1
ascii_04: .byte -1
ascii_05: .byte -1
ascii_06: .byte -1
ascii_07: .byte -1
ascii_08: .byte -1
ascii_09: .byte -1
ascii_0A: .byte -1
ascii_0B: .byte -1
ascii_0C: .byte -1
ascii_0D: .byte -1
ascii_0E: .byte -1
ascii_0F: .byte -1

ascii_10: .byte -1
ascii_11: .byte -1
ascii_12: .byte -1
ascii_13: .byte -1
ascii_14: .byte -1
ascii_15: .byte -1
ascii_16: .byte -1
ascii_17: .byte -1
ascii_18: .byte -1
ascii_19: .byte -1
ascii_1A: .byte -1
ascii_1B: .byte -1
ascii_1C: .byte -1
ascii_1D: .byte -1
ascii_1E: .byte -1
ascii_1F: .byte -1

ascii_space: .byte -1
ascii_exc:   .byte -1
ascii_quote: .byte -1
ascii_23:    .byte -1
ascii_24:    .byte -1
ascii_25:    .byte -1
ascii_26:    .byte -1
ascii_27:    .byte -1
ascii_28:    .byte -1
ascii_29:    .byte -1
ascii_2A:    .byte -1
base64_plus: .byte 62
ascii_2C:    .byte -1
ascii_2D:    .byte -1
ascii_2E:    .byte -1
base64_slash: .byte 63

base64_0: .byte 52
base64_1: .byte 53
base64_2: .byte 54
base64_3: .byte 55
base64_4: .byte 56
base64_5: .byte 57
base64_6: .byte 58
base64_7: .byte 59
base64_8: .byte 60
base64_9: .byte 61

ascii_3A: .byte -1
ascii_3B: .byte -1
ascii_3C: .byte -1
base64_padding: .byte -1   ; 0x3D =
ascii_3E: .byte -1
ascii_3F: .byte -1
ascii_40: .byte -1

base64_A: .byte 0
base64_B: .byte 1
base64_C: .byte 2
base64_D: .byte 3
base64_E: .byte 4
base64_F: .byte 5
base64_G: .byte 6
base64_H: .byte 7
base64_I: .byte 8
base64_J: .byte 9
base64_K: .byte 10
base64_L: .byte 11
base64_M: .byte 12
base64_N: .byte 13
base64_O: .byte 14
base64_P: .byte 15
base64_Q: .byte 16
base64_R: .byte 17
base64_S: .byte 18
base64_T: .byte 19
base64_U: .byte 20
base64_V: .byte 21
base64_W: .byte 22
base64_X: .byte 23
base64_Y: .byte 24
base64_Z: .byte 25

ascii_5B: .byte -1
ascii_5C: .byte -1
ascii_5D: .byte -1
ascii_5E: .byte -1
ascii_5F: .byte -1
ascii_60: .byte -1

base64_a: .byte 26
base64_b: .byte 27
base64_c: .byte 28
base64_d: .byte 29
base64_e: .byte 30
base64_f: .byte 31
base64_g: .byte 32
base64_h: .byte 33
base64_i: .byte 34
base64_j: .byte 35
base64_k: .byte 36
base64_l: .byte 37
base64_m: .byte 38
base64_n: .byte 39
base64_o: .byte 40
base64_p: .byte 41
base64_q: .byte 42
base64_r: .byte 43
base64_s: .byte 44
base64_t: .byte 45
base64_u: .byte 46
base64_v: .byte 47
base64_w: .byte 48
base64_x: .byte 49
base64_y: .byte 50
base64_z: .byte 51

ascii_7B: .byte -1
ascii_7C: .byte -1
ascii_7D: .byte -1
ascii_7E: .byte -1
ascii_7F: .byte -1
