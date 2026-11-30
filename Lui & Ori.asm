.data
item: .word 4, 7, 9              # tre valori: a = 4, b = 7, c = 9

.text
.globl main
main: la   $t0, item             # $t0 = indirizzo di item
      lw   $s0, 0($t0)           # $s0 = a = 4
      lw   $s1, 4($t0)           # $s1 = b = 7
      lw   $s2, 8($t0)           # $s2 = c = 9

      add  $s3, $s1, $s2         # $s3 = b + c = 16
      lui  $s5, 40               # $s5 = 40 << 16 = 2621440 (parte alta)
      ori  $s4, $s3, 5           # $s4 = $s3 OR 5 = 21 (10000 | 00101 = 10101)

      li   $v0, 10               # codice syscall 10 = exit
      syscall                    # termina il programma