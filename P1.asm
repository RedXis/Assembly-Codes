.data
num1: .word 5
num2: .word 8
risultato: .word 0
.text
.globl main
main:  la $t0, num1
       la $t1, num2
       lw $a0, 0($t0)
       lw $a1, 0($t1)
       jal somma
       la $t2, risultato
       sw $v0, 0($t2)
       li $v0, 10
       syscall
somma: add $v0, $a0, $a1
     jr $ra