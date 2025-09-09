.data
prompt_n:        .asciiz "Ingrese cuántos terminos de Fibonacci desea (>=1): "
out_term:        .asciiz "Termino: "
out_sum:         .asciiz "\nSuma total: "
err_n:           .asciiz "\nError: debe ingresar un entero >= 1.\n"
newline:         .asciiz "\n"


.align 2
fib_array: .space 400

.text
.globl main
main:
    
    la   $a0, prompt_n
    li   $v0, 4
    syscall
    li   $v0, 5
    syscall
    move $t0, $v0       # n

    
    li   $t1, 1
    blt  $t0, $t1, invalid_n

    
    la   $t2, fib_array
    li   $t3, 0         # i
    li   $t4, 0         # suma

    
    sw   $zero, 0($t2)
    addi $t2, $t2, 4
    addi $t3, $t3, 1

    beq  $t0, $t3, print_and_finish

    
    li   $t8, 1
    sw   $t8, 0($t2)
    add  $t4, $t4, $t8
    addi $t2, $t2, 4
    addi $t3, $t3, 1

    beq  $t0, $t3, print_and_finish

    
    li   $s0, 0
    li   $s1, 1

fib_loop:
    beq  $t3, $t0, print_and_finish
    add  $t9, $s0, $s1
    sw   $t9, 0($t2)
    add  $t4, $t4, $t9

    move $s0, $s1
    move $s1, $t9

    addi $t2, $t2, 4
    addi $t3, $t3, 1
    j fib_loop

print_and_finish:
    
    la   $t2, fib_array
    li   $t3, 0
print_loop:
    beq  $t3, $t0, after_print
    lw   $a0, 0($t2)

    la   $a1, out_term
    li   $v0, 4
    move $a0, $a1
    syscall

    lw   $a0, 0($t2)
    li   $v0, 1
    syscall

    la   $a0, newline
    li   $v0, 4
    syscall

    addi $t2, $t2, 4
    addi $t3, $t3, 1
    j print_loop

after_print:
    la   $a0, out_sum
    li   $v0, 4
    syscall
    move $a0, $t4
    li   $v0, 1
    syscall

    la   $a0, newline
    li   $v0, 4
    syscall
    j exit_program3

invalid_n:
    la   $a0, err_n
    li   $v0, 4
    syscall

exit_program3:
    li   $v0, 10
    syscall
