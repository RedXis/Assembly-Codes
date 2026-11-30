.data
item: .word 2, 3, 4, 0        # l'ultimo 0 serve per salvare il risultato
.text
.globl main
main: la $t0, item
      lw $s0, 0($t0)
      lw $s1, 4($t0)
      lw $s2, 8($t0)
      bgt $s0, $zero, somma            # se a > 0 salta a somma
      blt $s0, $zero, moltiplicazione  # se a < 0 salta a moltiplicazione
      and $s7, $s1, $s2                # a == 0: b AND c
      sw  $s7, 12($t0)
      j fine

somma:
      add $s3, $s0, $s1
      add $s4, $s3, $s2
      sw $s4, 12($t0)                  # salva il risultato
      j fine

moltiplicazione:
      mul $s5, $s0, $s1
      mul $s6, $s5, $s2
      sw $s6, 12($t0)
      j fine

fine:
      li $v0, 10                       # syscall exit
      syscall