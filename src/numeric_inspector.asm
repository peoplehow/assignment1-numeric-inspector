section .data
    byte_value      db 0x2A                 ;1 byte
    word_value      dw 0x1234               ;2 bytes
    dword_value     dd 0x12345678           ;4 bytes
    qword_value     dq 0x1122334455667788   ;8 bytes
    first_number    dq 125                  ;8 bytes
    second_number   dq 8                    ;8 bytes
    signed_number   dq -37                  ;8 bytes

    MULTIPLIER      equ 3

section .bss
    ;Reserved 64-bit locations to store transferred values
    copy_byte       resq 1
    copy_word       resq 1
    copy_dword      resq 1
    copy_qword      resq 1
    copy_first      resq 1
    copy_second     resq 1

section .text
    global main

main:
    mov rbp, rsp

    ;Load values from memory into 64-bit registers
    movzx rax, byte [byte_value]        ;Zero-extend 8-bit to 64-bit RAX
    movzx rbx, word [word_value]        ;Zero-extend 16-bit to 64-bit RBX
    mov ecx, dword [dword_value]        ;Zero-extends 32-bit to 64-bit RCX automatically
    mov rdx, qword [qword_value]        ;Load 64-bit value into RDX
    mov rsi, qword [first_number]       ;Load 125 into RSI
    mov rdi, qword [second_number]      ;Load 8 into RDI

    ;Store register values into separate memory locations in .bss
    mov [copy_byte], rax
    mov [copy_word], rbx
    mov [copy_dword], rcx
    mov [copy_qword], rdx
    mov [copy_first], rsi
    mov [copy_second], rdi

    xor eax, eax
    ret