.text
.org 0x88
_start:

0
!p 0x00
@p 0x80
a!
fibonacci

fibonacci:
    a
    if zero
    a  
    -if positive
    -1
    end

fib:
    a
    1
    +
    @p 0x00
    inv
    1
    +
    +
    if end_and_save
    @p 0x00
    1
    +
    !p 0x00
    over
    +
    over
    fib ;

positive:
    a
    -1
    +
    if base
    0
    1
    fib 

base:
    1
    end  

zero: 
    0
    end

is_overflow:
    0xCCCCCCCC
    end

end_and_save:
    dup
    -if end
    is_overflow ;

end:
    !p 0x84 
    halt
