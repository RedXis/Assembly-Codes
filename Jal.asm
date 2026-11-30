.text
.globl main
main: li   $a0, 5            # argomento = 5
      jal  raddoppia         # chiama la procedura
      move $s0, $v0          # $s0 = risultato = 10

      li   $v0, 10
      syscall                # exit

raddoppia:
      add  $v0, $a0, $a0     # $v0 = $a0 * 2
      jr   $ra               # torna dopo la jal