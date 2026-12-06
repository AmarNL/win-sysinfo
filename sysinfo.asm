; 04-win64-sysinfo-exe/sysinfo.asm
; Tiny Windows x64 GUI executable in pure NASM
; Calls GetComputerNameA, MessageBoxA, ExitProcess

bits 64
default rel

extern GetComputerNameA
extern MessageBoxA
extern ExitProcess

section .data
    title   db "L1 x64 Assembly", 0
    prefix  db "Host: ", 0

section .bss
    msgbuf  resb 128
    namelen resd 1

section .text
    global main

main:
    sub rsp, 40             ; 32-byte shadow space + 8-byte alignment

    ; Copy "Host: " into msgbuf
    lea rdi, [msgbuf]
    lea rsi, [prefix]
    mov rcx, 6
    rep movsb               ; rdi now points right after "Host: "

    ; GetComputerNameA(rdi, &namelen)
    mov dword [namelen], 64
    mov rcx, rdi            ; lpBuffer
    lea rdx, [namelen]      ; nSize
    call GetComputerNameA

    ; MessageBoxA(NULL, msgbuf, title, MB_OK|MB_ICONINFORMATION = 0x40)
    xor rcx, rcx            ; hWnd = NULL
    lea rdx, [msgbuf]       ; lpText
    lea r8,  [title]        ; lpCaption
    mov r9d, 0x40           ; uType
    call MessageBoxA

    xor ecx, ecx
    call ExitProcess
