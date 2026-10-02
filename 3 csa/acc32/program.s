.data
.org 0x00

input_value:        .word 0x0
wrapped_bits:       .word 0x0

rotate_amount:      .word 0x0
right_shift_amount: .word 0x0

rotate_mask:        .word 0x1F
wrapped_bits_mask:  .word 0xFFFFFFFF
word_size:          .word 0x20

.text

.org 0x88
_start:

    load_addr 0x80
    store_addr input_value

    load_addr 0x80
    store_addr rotate_amount

    jmp normalize_shift

perform_rotation:
    ; right_shift_amount = 32 - rotate_amount
    load_addr word_size
    sub rotate_amount
    store_addr right_shift_amount

    ; wrapped_bits_mask = ~(0xFFFFFFFF << rotate_amount) 
    load_addr wrapped_bits_mask
    shiftl rotate_amount
    not
    store_addr wrapped_bits_mask

    ; wrapped_bits = (input_value >> right_shift_amount) & wrapped_bits_mask
    load_addr input_value
    shiftr right_shift_amount
    and wrapped_bits_mask
    store_addr wrapped_bits

    ; Acc = input_value << rotate_amount
    load_addr input_value
    shiftl rotate_amount

    ; Acc = (input_value << rotate_amount) | wrapped_bits
    or wrapped_bits

    store_addr 0x84
    halt

return_input_value:
    load_addr input_value
    store_addr 0x84
    halt

normalize_shift:
    ; rotate_amount = rotate_amount & 0x1F
    and rotate_mask
    store_addr rotate_amount

    ; rotate_amount == 0
    load_addr rotate_amount
    beqz return_input_value

    jmp perform_rotation
