.data
peticion: .asciiz "Ingresa un número entero: "
mensaje: .asciiz " - ¡Esto es ensamblador MIPS!\n"
numero: .word 0
.text
.globl main
main:

	li $v0, 4			#Codigo de servicio para imprimir un string
	la $a0, peticion		#Cargamos un string de una direccion a un argumento
	syscall				#Ejecucion

	li $v0, 5			#Codigo de servicio para leer un entero
	syscall 			#Ejecucion
	sw $v0, numero			#Guardamos el valor de entrada en memoria
	
	li $t1, 0			#Registramos el valor 0 en el registro t1
	lw $t0, numero			#Cargamos el valor de entrada en el registro t0
ciclo:

	bge $t1, $t0, fin_programa	#Condicional de mayor o igual
	
	li $v0, 1			#Codigo de servicio para imprimir un entero
	move $a0, $t1			#Copiamos el numero del contador t1 al argumento a0
	syscall				#Ejecucion
	
	li $v0, 4			#Codigo de servicio para imprimir un string
	la $a0, mensaje			#Cargamos la direccion del mensaje a el argumento a0
	syscall				#Ejecucion
	
	addi $t1, $t1, 1		#Incrementamos el contador a 1
	j ciclo				#Permite la repeticion del ciclo
	
fin_programa:
	
	move $v0, $t1			#Copiamos el valor de salida a v0
	li $v0, 10			#Codigo de servicio para terminar el programa
	syscall				#Ejecucion
