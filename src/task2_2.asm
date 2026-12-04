%include "asm_io.inc"

segment .bss
    numbers resd 100
    result resd 1

segment .text
    global asm_main

asm_main:
    pusha

    xor ecx, ecx
    mov eax, 1

initialize_array:
    mov [numbers + ecx * 4], eax
    inc eax
    inc ecx
    cmp ecx, 100
    jl initialize_array

    xor eax, eax
    xor ecx, ecx

sum_array:
    add eax, [numbers + ecx * 4]
    inc ecx
    cmp ecx, 100
    jl sum_array

    mov [result], eax
    call print_int
    call print_nl

    popa
    mov eax, 0
    ret
