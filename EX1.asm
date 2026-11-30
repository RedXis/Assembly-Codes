.data
item: .word 5,7,9,0,1
.text
.globl main
main: la $t0, item
      lw $s0, 0($t0)
      lw $s1, 4($t0)
      lw $s2, 8($t0)
      jal somma1
bne $s4, $s2, shift1
beq $s4, $s2, and1
controllo2:  bgt $s2, $zero, moltiplicazione
             blt $s2, $zero, divisione
j fine


shift1: sll $s5, $s4, 6
       sw $s5, 12($t0)
       j controllo2

and1: and $s6, $s4, $s2
     sw $s6, 12($t0)
     j controllo2

moltiplicazione: mul $s7, $s2, $s1
                 sw $s7, 16($t0)
                 j fine

divisione: div $t1, $s2, $s0
           sw $t1, 16($t0)
           j fine


somma1: addi $s4, $s1, 2
       jr $ra

fine: li $v0, 10
      syscall