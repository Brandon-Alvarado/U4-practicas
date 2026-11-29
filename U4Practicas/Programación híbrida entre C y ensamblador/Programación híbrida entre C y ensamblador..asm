INCLUDE C:\Irvine\Irvine32.inc
INCLUDELIB C:\Irvine\Irvine32.lib

; Materia: Lenguajes de Interfaz
; Alumno: Brandon Gael Alvarado Covarrubias
; Horario: 10:00 a 11:00
; Docente: Dr. José Luis Medina Jiménez
; Práctica: Programación híbrida entre C y ensamblador.
.data
option casemap:none
.code
Sumar PROC PUBLIC primero:SDWORD, segundo:SDWORD
    mov eax, primero
    add eax, segundo

    ret
Sumar ENDP

END