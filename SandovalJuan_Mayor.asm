.data
prompt_count:    .asciiz "Ingrese la cantidad de numeros a comparar (3-5): "
prompt_num:      .asciiz "Ingrese el numero: "
out_max:         .asciiz "\nEl numero mayor es: "
out_pos:         .asciiz "\nPosicion (1-based): "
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

    li   $v0, 5       # leer entero
    syscall
    move $t0, $v0     # t0 = n

    
    li   $t1, 3
    blt  $t0, $t1, invalid_count
    li   $t1, 5
    bgt  $t0, $t1, invalid_count

    
    li   $t2, 0        # i = 0
    la   $t3, array    # puntero al arreglo

read_loop:
    beq  $t2, $t0, after_read   # salir si i == n

    
    la   $a0, prompt_num
    li   $v0, 4
    syscall

    
    li   $v0, 5
    syscall

    
    sw   $v0, 0($t3)   # GUARDA alineado
    addi $t3, $t3, 4   # avanzar 4 bytes (siguiente entero)
    addi $t2, $t2, 1
    j    read_loop

after_read:
    
    la   $t3, array
    lw   $t4, 0($t3)   # t4 = max
    li   $t5, 1        # pos_max = 1 (1-based)

    
    li   $t2, 1
    addi $t3, $t3, 4   # apuntar al array[1]

cmp_loop:
    beq  $t2, $t0, finish_max   # si i == n salir
    lw   $t6, 0($t3)            # t6 = array[i]

    ble  $t6, $t4, skip_update
    move $t4, $t6               # max = t6
    addi $t5, $t2, 1            # pos_max = i+1

skip_update:
    addi $t3, $t3, 4
    addi $t2, $t2, 1
    j    cmp_loop

finish_max:
    
    la   $a0, out_max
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

    la   $a0, newline
    li   $v0, 4
    syscall

    j exit_program

invalid_count:
    la   $a0, err_count
    li   $v0, 4
    syscall

exit_program:
    li   $v0, 10
    syscall
