INCLUDE C:\Irvine\Irvine32.inc
INCLUDELIB C:\Irvine\Irvine32.lib
GetLogicalDrives PROTO STDCALL
; Materia: Lenguajes de Interfaz
; Alumno: Brandon Gael Alvarado Covarrubias
; Horario: 10:00 a 11:00
; Docente: Dr. José Luis Medina Jiménez
; Práctica: Consulta de unidades de almacenamiento y detección de una nueva unidad.


.data
titulo BYTE "Unidades disponibles",0
aviso BYTE "Conecta o quita la usb y presiona una tecla ",0
salir BYTE " Presione ESC para terminar el programa",0
error BYTE "No se encontro ningun dispositivo",0
unidad BYTE "A:\",0
mascara DWORD ?
.code

main PROC	
Actualizar:
	call Clrscr
	

	mov edx, OFFSET titulo
	call WriteString
	call Crlf

	INVOKE GetLogicalDrives
	cmp eax, 0
	;je ErrorLectura
	
	mov mascara, eax
	mov unidad , 'A'

Revisar:
	test mascara, 1
	jz Siguiente

	mov edx, OFFSET unidad
	call WriteString
	call Crlf

Siguiente:
	shr mascara, 1
	add unidad, 1

	cmp unidad, 'Z'
	jbe Revisar
	jmp Esperar

Esperar:
	mov edx, OFFSET aviso
	call WriteString
	call Crlf

	mov edx, OFFSET salir
	call WriteString
	call Crlf

	Call ReadChar
	cmp al, 27
	jne Actualizar
	

	
	


	exit
main ENDP
END main