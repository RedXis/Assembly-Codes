.data
item: .word 8, 9
res:  .space 16

.text
.globl main
main: la, $t0, item # Load address del data
      la, $t1, res
      lw, $s0, 0($t0) # Load word 1
      lw, $s1, 4($t0) # Load word 2
      add $s2, $s1, $s0 # Somma 
      sub $s3, $s1, $s0 # Sottrazione
      mul $s4, $s1, $s0 # Moltiplicazione
      div $s5, $s1, $s0 # Divisione !!! (Da valore 1 siccome non esiste diviso 0)
      sw $s2, 0($t1)
      sw $s3, 4($t1)
      sw $s4, 8($t1)
      sw $s5, 12($t1)
      li $v0, 10
      syscall