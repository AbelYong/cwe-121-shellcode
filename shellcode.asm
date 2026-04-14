section .text                           ; segmento TEXT
global _start                           ; punto de entrada del ELF

_start:

    jmp short dummy                     ; 1. Salto a dummy con call

imprimir_str:
        pop ecx                         ; 3. syscall write()
        mov al,4                        ; ecx => "you win!A"
        xor ebx,ebx                     ; ebx = 0
        inc ebx                         ; stdout filedescriptor
        xor edx, edx                    ; edx = 0
        mov dl,14                       ; "ganaste abel!\0": 14
        int 0x80                        ; write(1, string, 14)

        mov al,1                        ; syscall exit: #1
        dec ebx                         ; ebx = 0
        int 0x80                        ; exit(0)

dummy:                                  ;
        call imprimir_str               ; 2. Llamada al codigo encargado de imprimir el mensaje
        db 'ganaste abel!', 0x0b        ; antes de saltar apila la direccion de "ganaste abel!\v"
