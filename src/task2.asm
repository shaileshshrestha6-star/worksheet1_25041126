%include "asm_io.inc"

segment .data
    name_prompt db "Enter your name: ", 0
    count_prompt db "Enter a number between 51 and 99: ", 0
    welcome db "Welcome, ", 0
    error_msg db "Invalid number!", 0

segment .bss
    username resb 64
    count resd 1

segment .text
    global asm_main

asm_main:
    pusha

    mov eax, name_prompt
    call print_string

    mov edi, username
    xor ecx, ecx

read_name:
    call read_char
    cmp eax, -1
    je name_done
    cmp eax, 10
    je name_done
    cmp ecx, 63
    jae read_name
    mov [edi + ecx], al
    inc ecx
    jmp read_name

name_done:
    mov byte [edi + ecx], 0

    mov eax, count_prompt
    call print_string
    call read_int
    mov [count], eax

    cmp eax, 50
    jle invalid_count
    cmp eax, 100
    jge invalid_count

    mov ecx, [count]

welcome_loop:
    mov eax, welcome
    call print_string
    mov eax, username
    call print_string
    call print_nl
    dec ecx
    jnz welcome_loop
    jmp finished

invalid_count:
    mov eax, error_msg
    call print_string
    call print_nl

finished:
    popa
    mov eax, 0
    ret
