.data
prompt_count:    .asciiz "Ingrese la cantidad de numeros a comparar (3-5): "
prompt_num:      .asciiz "Ingrese el numero: "
out_min:         .asciiz "\nEl numero menor es: "
out_pos:         .asciiz "\nPosicion (1-based) de la primera aparicion: "
out_count:       .asciiz "\nVeces que aparece el menor: "
err_count:       .asciiz "\nError: cantidad invalida. Debe ser entre 3 y 5.\n"
newline:         .asciiz "\n"


.align 2
array: .space 20

.text
.globl main
main:
    
    la   $a0, prompt_count
    li   $v0, 4
    syscall
    li   $v0, 5
    syscall
    move $t0, $v0       # n

    
    li   $t1, 3
    blt  $t0, $t1, invalid_count2
    li   $t1, 5
    bgt  $t0, $t1, invalid_count2

    
    li   $t2, 0
    la   $t3, array
read_loop2:
    beq  $t2, $t0, after_read2
    la   $a0, prompt_num
    li   $v0, 4
    syscall
    li   $v0, 5
    syscall
    sw   $v0, 0($t3)
    addi $t3, $t3, 4    # avanzar 4 bytes
    addi $t2, $t2, 1
    j    read_loop2

after_read2:
    
    la   $t3, array
    lw   $t4, 0($t3)   # min
    li   $t5, 1        # pos_first = 1
    li   $t7, 0        # count

    
    li   $t2, 0
    la   $t3, array
count_loop:
    beq  $t2, $t0, finished_count
    lw   $t6, 0($t3)

    beq  $t6, $t4, inc_count
    blt  $t6, $t4, update_new_min
    j    next_iter

inc_count:
    addi $t7, $t7, 1
    j    next_iter

update_new_min:
    move $t4, $t6       # min = t6
    addi $t5, $t2, 1    # pos_first = i+1
    li   $t7, 1         # count = 1
    j    next_iter

next_iter:
    addi $t3, $t3, 4
    addi $t2, $t2, 1
    j    count_loop

finished_count:
    
    la   $a0, out_min
    li   $v0, 4
    syscall
    move $a0, $t4
    li   $v0, 1
    syscall

    
    la   $a0, out_pos
    li   $v0, 4
    syscall
    move $a0, $t5
    li   $v0, 1
    syscall

    
    la   $a0, out_count
    li   $v0, 4
    syscall
    move $a0, $t7
    li   $v0, 1
    syscall

    la   $a0, newline
    li   $v0, 4
    syscall
    j exit_program2

invalid_count2:
    la   $a0, err_count
    li   $v0, 4
    syscall

exit_program2:
    li   $v0, 10
    syscall
