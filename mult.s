    .syntax unified
    .cpu cortex-m0plus
    .thumb

    .section .text
    .type main,%function
    .global main
main:
    MOVS    R0,#34
    MOVS    R1,#12
    PUSH    {R0, R1}    @ args
    BL      mul
    POP     {R0}        @ ret
stop:
    B       stop
    .size main, . - main

    .type mul,%function
@ Multiplication via the method of Russian peasants.
mul:
    POP     {R0, R1}    @ a, b
    @ Stack is clear.
    PUSH    {LR}
    MOVS    R2,#0
    MOVS    R3,#1       @ mask for A
mul_loop:
    TST     R0,R3
    BEQ     mul_skip
    ADDS    R2,R1,R2
mul_skip:
    LSLS    R1,#1
    LSRS    R0,#1
    BNE mul_loop
    POP     {R0}
    PUSH    {R2}
    MOV     PC,R0
    .size mul, . - mul
