.text
.globl main
main:

li $t0, 95		#Registramos valor 95 en registro t0
add $t1, $t0, $zero	#Copiamos el valor del registro t0 al registro t1 mediante la suma

li $v0 1		#Codigo de servicio para imprimir un numero entero
add $a0, $t1, $zero	#Copiamos el valor del registro t1 al registro a0 que corresponde a un argumento
syscall			#Ejecucion
add $v0, $t1, $zero		#Valor de salida copiado al registro $v0

li $v0 10		#Codigo de servicio para terminar el programa
syscall			#Ejecucion
