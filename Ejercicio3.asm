.data
error: .asciiz "El número obtenido es negativo"
peticion: .asciiz "\nIngresa un número: "
resultado: .asciiz "El resultado es: "
numero1: .word 0
numero2: .word 0
resta: .word 0

.text
.globl main

main: 
	
	#Primer numero
	
	li $v0, 4			#Codigo de servicio para imprimir un string
	la $a0, peticion		#Cargamos el mensaje peticion al argumento a0
	syscall				#Ejecucion
	
	li $v0, 5			#Codigo de servicio para leer un entero
	syscall				#Ejecucion
	sw $v0, numero1			#Guardamos el valor obtenido en memoria
	
	#Segundo numero
	
	li $v0, 4			#Codigo de servicio para imprimir un string
	la $a0, peticion		#Cargamos el mensaje peticion al argumento a0
	syscall				#Ejecucion
	
	li $v0, 5			#Codigo de servicio para leer un entero
	syscall				#Ejecucion
	sw $v0, numero2			#Guardamos el valor obtenido en memoria
	
	lw $t0, numero1			#Cargamos el valor de numero1 en el registro t0
	lw $t1, numero2			#Cargamos el valor de numero2 en el registro t1
	sub $t2, $t0, $t1		#Realizamos la operacion resta y guardamos en t2
	sw $t2, resta			#Guardamos el valor de la resta en memoria
	move $v0, $t2			#Guardamos el valor de la resta (resultado final) en v0
	
	#Resta
	
	bltz $t2, negativo		#Condicional menor que cero. Si es menor va a la etiqueta negativo.
	
	li $v0, 4			#Codigo de servicio para imprimir un string
	la $a0, resultado		#Cargamos el valor de resultado en el argumento a0
	syscall				#Ejecucion
	
	li $v0, 1			#Codigo de servicio para imprimir un entero
	move $a0, $t2			#Copiamos el valor de t2 en el argumento a0
	syscall				#Ejecucion
	
	j fin_programa			#Saltamos a la etiqueta fin_programa
	
negativo:

	li $v0, 4 			#Codigo de servicio para imprimir un string
	la $a0, error			#Cargamos el valor de error en el argumento a0
	syscall				#Ejecucion
	
	li $t2,0			#Limpiamos el registro t0
	sw $t2, resultado		#Limpiamos la memoria 
	j fin_programa			#Saltamos a fin_programa
	
fin_programa:
	move $v0, $t2			#Copiamos el valor de salida
	li $v0, 10			#Codigo de servicio para terminar el programa
	syscall				#Ejecucion
	