.data
add_msg:  .asciz "15 + 10 = "
sub_msg:  .asciz "\n15 - 10 = "
numb1:    .word 15
numb2:    .word 10

.text
.globl main
main:
la t0, numb1
lw t0, 0(t0)
la t1, numb2
lw t1, 0(t1)

add:
la a0, add_msg
li a7, 4                  # print add_msg

ecall 

add t2, t0, t1            # 15 + 10 operation
mv a0, t2                 # move result
li a7, 1                  # print integer

ecall

sub:
la a0, sub_msg
li a7, 4                  # print sub_msg

ecall 

sub t3, t0, t1            # 15 - 10 operation
mv a0, t3                 # move result
li a7, 1                  # print integer

ecall