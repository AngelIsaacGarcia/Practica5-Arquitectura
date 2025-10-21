.data
mensaje1: .asciiz "Ingresa el dividendo: "
mensaje2: .asciiz "Ingresa el divisor: "
mensaje3: .asciiz "Cociente: "
mensaje4: .asciiz ", residuo: "
mensaje_error: .asciiz "No se puede dividir por cero"
numero1: .word 0
numero2: .word 0

.text
.globl main
main:

	#Dividendo
	li $v0, 4			#Codigo de servicio para imprimir un string
	la $a0, mensaje1		#Cargamos el valor de mensaje1 a el argumento a0
	syscall				#Ejecucion
	
	li $v0, 5			#Codigo de servicio para leer un entero
	syscall				#Ejecucion
	sw $v0, numero1			#Copiamos el valor obtenido a memoria
	
	#Divisor
	li $v0, 4			#Codigo de servicio para imprimir un string
	la $a0, mensaje2		#Cargamos el valor de mensaje2 a el argumento a0
	syscall				#Ejecucion
	
	li $v0, 5			#Codigo de servicio para leer un entero
	syscall				#Ejecucion
	sw $v0, numero2			#Copiamos el valor obtenido a memoria
	
	beqz $v0, error			#Condicional igual a cero para descartar un error

	lw $t0, numero1			#Cargamos el valor de numero1 en t0
	lw $t1, numero2			#Cargamos el valor de numero2 en t1
	li $t2, 0			#Registramos el valor 0 en t2 (inicializamos t2 = 0)
	
	j ciclo_division		#Saltamos a ciclo_division (iniciamos algoritmo de division)
	
ciclo_division:

	sub $t3, $t0, $t1		#Sustraemos el divisor al dividendo
	bltz $t3, imprime		#Verificamos que el resultado sea negativo, en ese caso saltamos a imprime
	addi $t2, $t2, 1		#Incrementamos el contador t2 = t2 + 1
	move $t0,$t3			#Actualizamos el valor del dividendo
	j ciclo_division		#Repetimos ciclo
	
imprime:
	
	move $t3, $t0			#Actualizamos el valor del residuo
 	 
	li $v0, 4			#Codigo de servicio para imprimir un string
	la $a0, mensaje3		#Cargamos el valor de mensaje3 en el argumento a0
	syscall				#Ejecucion
	
	li $v0, 1			#Codigo de servicio para imprimir un numero entero
	move $a0, $t2			#Copiamos el valor de t2(cociente) en el argumento a0
	syscall				#Ejecucion
	
	li $v0, 4			#Codigo de servicio para imprimir un string
	la $a0, mensaje4		#Cargamos el valor de mensaje4 en el argumento a0
	syscall				#Ejecucion
	
	li $v0, 1			#Codigo de servicio para imprimir un numero entero
	move $a0, $t3			#Copiamos el valor de t3(residuo) en el argumento a0
	syscall				#Ejecucion
	
	move $v0, $t2			#Actualizamos el valor de v0 como el cociente
	move $v1, $t3			#Actualizamos el valor de v1 como el residuo

	j fin_programa			#Saltamos a fin_programa		
	
error:

	li $v0, 4			#Codigo de servicio para imprimir un string
	la $a0, mensaje_error		#Cargamos el valor de mensaje_error en el argumento a0
	syscall				#Ejecucion
	
	j fin_programa			#Saltamos a fin_programa
	
fin_programa:
	li $v0, 10			#Codigo de servicio para terminar un programa
	syscall 			#Ejecucion
	