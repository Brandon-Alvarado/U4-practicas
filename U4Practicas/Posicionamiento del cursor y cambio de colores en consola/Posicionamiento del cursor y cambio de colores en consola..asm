INCLUDE C:\Irvine\Irvine32.inc
INCLUDELIB C:\Irvine\Irvine32.lib
; Materia: Lenguajes de Interfaz
; Alumno: Brandon Gael Alvarado Covarrubias
; Horario: 10:00 a 11:00
; Docente: Dr. José Luis Medina Jiménez
; Práctica: Posicionamiento del cursor y cambio de colores en consola


.data
aviso BYTE "Presione una tecla para continuar.", 0
mensajeInicio BYTE "ABCD", 0
reemplazo BYTE "XY", 0
.code


main PROC
    mov eax, 02h + (0eh*16)         ; texto verde (2) sobre fondo amarillo (0Eh)
    call setTextColor
    call Clrscr

    mov edx, OFFSET aviso
    call WriteString
    call readChar

    mov dl, 60                      ; columna 60
    mov dh, 20                      ; fila 20
    call Gotoxy

    mov edx, OFFSET mensajeInicio
    call WriteString                ; escribe "ABCD"
    call readChar

    mov dl, 61                      ; columna 61
    mov dh, 20                      ; fila 20
    call Gotoxy
    call readChar

    mov eax, 5 + (white*16)         ; texto magenta (5) sobre fondo blanco
    call setTextColor

    mov edx, OFFSET reemplazo
    call WriteString                ; escribe "XY" desde la columna 61
    call readChar
    exit

main ENDP

END main