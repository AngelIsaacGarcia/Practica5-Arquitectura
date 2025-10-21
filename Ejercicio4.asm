.data
mensaje1: .asciiz "Ingresa el primer numero: "
mensaje2: .asciiz "Ingresa el segundo numero: "
mensaje3: .asciiz "\nIngresa la operacion a realizar. [1]Suma, [2]Resta, [3]Multiplicacion, [4]Division, [5]Salir: "
mensaje4: .asciiz "Resultado: "
numero1: .word 0
numero2: .word 0
numero3: .word 0

.text
.globl main

main:
	
	#Primer numero
	li $v0, 4			#Codigo de servicio para imprimir un string
	la $a0, mensaje1		#Cargamos el valor de mensaje1 a el argumento a0
	syscall				#Ejecucion
	
	li $v0, 5			#Codigo de servicio para leer un entero
	syscall				#Ejecucion
	sw $v0, numero1			#Copiamos el valor obtenido a memoria
	
	#Segundo numero
	li $v0, 4			#Codigo de servicio para imprimir un string
	la $a0, mensaje2		#Cargamos el valor de mensaje2 a el argumento a0
	syscall				#Ejecucion
	
	li $v0, 5			#Codigo de servicio para leer un entero
	syscall				#Ejecucion
	sw $v0, numero2			#Copiamos el valor obtenido a memoria
	
	 j operacion 

operacion:
	#Solicitud de operacion
	li $v0, 4			#Codigo de servicio para imprimir un string
	la $a0, mensaje3		#Cargamos el valor de mensaje3 a el argumento a0
	syscall				#Ejecucion
	
	li $v0, 5			#Codigo de servicio para leer un entero
	syscall				#Ejecucion
	sw $v0, numero3 		#Copiamos el valor obtenido a memoria
	
	lw $t0, numero3			#Cargamos el valor obtenido de memoria
	beq $t0, 1, suma		#Condicional t0 = 1 salta a suma
	beq $t0, 2, resta		#Condicional t0 = 2 salta a resta
	beq $t0, 3, multiplicacion	#Condicional t0 = 3 salta a multiplicacion
	beq $t0, 4, division		#Condicional t0 = 4 salta a division
	beq $t0, 5, fin_programa	#Condicional t0 = 5 salta a fin_programa
	
suma:
	lw $t1, numero1			#Cargamos el valor de numero1 en t1
	lw $t2, numero2			#Cargamos el valor de numero2 en t2
	add $t3, $t1, $t2		#Realizamos la operacion suma (t3 = t1 + t2)
	move $v0, $t3			#Actualizamos el valor de salida
	
	j imprime_resultado		#Saltamos a imprime_resultado
resta:
	lw $t1, numero1			#Cargamos el valor de numero1 en t1
	lw $t2, numero2			#Cargamos el valor de numero2 en t2
	sub $t3, $t1, $t2		#Realizamos la operacion resta (t3 = t1 - t2)
	move $v0, $t3			#Actualizamos el valor de salida
	
	j imprime_resultado		#Saltamos a imprime_resultado
	
multiplicacion:

	lw $t1, numero1			#Cargamos el valor de numero1 en t1
	lw $t2, numero2			#Cargamos el valor de numero2 en t2
	mul $t3, $t1, $t2		#Realizamos la operacion multiplicacion (t3 = t1 * t2)
	move $v0, $t3			#Actualizamos el valor de salida
	
	j imprime_resultado		#Saltamos a imprime_resultado
division:

	lw $t1, numero1			#Cargamos el valor de numero1 en t1
	lw $t2, numero2			#Cargamos el valor de numero2 en t2
	div $t3, $t1, $t2		#Realizamos la operacion division (t3 = t1 / t2)
	move $v0, $t3			#Actualizamos el valor de salida
	
	j imprime_resultado		#Saltamos a imprime_resultado

imprime_resultado:

	li $v0, 4			#Codigo de servicio para imprimir un string
	la $a0, mensaje4		#Cargamos el mensaje4 a el argumento a0
	syscall				#Ejecicion
	
	li $v0, 1			#Codigo de servicio para imprimir un entero
	move $a0, $t3			#Copiamos el valor de resultado t3 a el argumento a0
	syscall				#Ejecucion
	
	j operacion			#Saltamos a operacion

fin_programa: 
	li $v0, 10			#Codigo de servicio para terminar el programa
	syscall				#Ejecucion
