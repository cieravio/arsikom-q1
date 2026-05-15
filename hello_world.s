.data
msg:    .asciz "Hello World"

.text
.globl main
main:
la a0, msg
li a7, 4
ecall

end:
li a7, 10
ecall