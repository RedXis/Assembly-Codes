.data
item: .word 5,7,9,0,1
.text
.globl main
main: la $t0, item
      lw $s0, 0($t0)
      lw $s1, 4($t0)
      lw $s2, 8($t0)
      jal somma1 # salta E ritorna
bne $s4, $s2, shift1  # s4=s2 salta
beq $s4, $s2, and1    # s4!=s2 salta
controllo2:  bgt $s2, $zero, moltiplicazione  # bigger than
             blt $s2, $zero, divisione # less than
j or1 # Salta in or1


shift1: sll $s5, $s4, 6 # Shift rs di 6 e lo mette in rd
       sw $s5, 12($t0)
       j controllo2

and1: and $s6, $s4, $s2 # And bit a bit
     sw $s6, 12($t0)
     j controllo2

or1: or $t2, $s4, $s2  # Or bit a bit
     sw $t2, 12($t0)
     j fine

moltiplicazione: mul $s7, $s2, $s1
                 sw $s7, 16($t0)
                 j fine

divisione: div $t1, $s2, $s0
           sw $t1, 16($t0)
           j fine


somma1: addi $s4, $s1, 2
       jr $ra # ritorna al jal

fine: li $v0, 10 # syscall exit
      syscall # end