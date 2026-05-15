.data
msg: .asciz "Hello World\n"
count: .word 5

.text
.globl main
main:
la t0, count                  # count address
lw t0, 0(t0)                  # load count value
li t1, 0                      # counter

loop_proc:
beq t1, t0, loop_done         # if t1 == t0, exit loop

la a0, msg
li a7, 4
ecall                         # print msg

addi t1, t1, 1                # counter++

j loop_proc

loop_done:
li a7, 10                     # exit program
ecall