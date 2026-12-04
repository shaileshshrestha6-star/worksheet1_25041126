%include "asm_io.inc"

segment .data
    start_prompt db "Enter start number: ", 0
    end_prompt db "Enter end number: ", 0
    error_msg db "Invalid range!", 0
    sum_msg db "Sum: ", 0

segment .bss
    numbers resd 100
    result resd 1
    start_num resd 1
    end_num resd 1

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
    mov eax, start_prompt
    call print_string
    call read_int
    mov [start_num], eax

    mov eax, end_prompt
    call print_string
    call read_int
    mov [end_num], eax
    cmp dword [start_num], 1
    jl invalid_range
    cmp dword [end_num], 100
    jg invalid_range
    mov eax, [start_num]
    cmp eax, [end_num]
    jg invalid_range

    xor eax, eax
    mov ecx, [start_num]
    dec ecx

sum_array:
    add eax, [numbers + ecx * 4]
    inc ecx
    cmp ecx, [end_num]
    jl sum_array

    mov [result], eax
    mov eax, sum_msg
    call print_string
    mov eax, [result]
    call print_int
    call print_nl

    jmp finished

invalid_range:
    mov eax, error_msg
    call print_string
    call print_nl

finished:
    popa
    mov eax, 0
    ret
