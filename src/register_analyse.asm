default rel
global main

section .data
    ; Part 1A: required initial data
    value_a     dq 100
    value_b     dq 250
    value_c     dq 500
    byte_data   db 0x3A
    word_data   dw 0x1234

    ; Part 2B: five 64-bit array elements
    numbers     dq 10, 20, 30, 40, 50

    ; Part 4: bitwise operands
    bit_a       db 0x3C
    bit_b       db 0x0F

section .bss
    rax_after_al       resq 1
    rax_after_ax       resq 1
    rax_after_eax      resq 1

    direct_result      resq 1
    indirect_result    resq 1
    indexed_result     resq 1
    second_result      resq 1
    third_result       resq 1
    fifth_result       resq 1

    flags_zero         resq 1
    flags_carry        resq 1
    flags_sign         resq 1
    flags_overflow     resq 1

    and_result         resb 1
    or_result          resb 1
    xor_result         resb 1
    not_result         resb 1

section .text
main:
    ; 1A. General-purpose register assignment
    mov rax, [value_a]
    mov rbx, [value_b]
    mov rcx, [value_c]
    mov al, [byte_data]
    mov dx, [word_data]

    ; 1A.2. Register relationships: RAX/EAX/AX/AH/AL
    mov rax, 0x123456789ABCDEF0
    mov al, 0x55
register_after_al:
    mov [rax_after_al], rax

    mov ax, 0x1122
register_after_ax:
    mov [rax_after_ax], rax

    mov eax, 0xAABBCCDD
register_after_eax:
    mov [rax_after_eax], rax

    mov rbx, 0x1122334455667788
    mov rcx, 0x2233445566778899
    mov rdx, 0x33445566778899AA

    ; 1B. Special-purpose registers
    mov rax, 1

    ; 2A. Register and immediate addressing
    mov rax, rbx
    mov rcx, 100
    mov rdx, 0x1234

    ; 2B. Memory addressing modes
    mov rax, [numbers]
    mov [direct_result], rax

    lea rbx, [numbers]
    mov rax, [rbx]
    mov [indirect_result], rax

    mov rcx, 2
    mov rax, [rbx + rcx*8]
    mov [indexed_result], rax

    mov rax, [rbx + 8]
    mov [second_result], rax

    mov rax, [rbx + 16]
    mov [third_result], rax

    mov rax, [rbx + 32]
    mov [fifth_result], rax

    ; 3. Processor flags
    ; Break at the labels immediately after arithmetic.

    ; Part A: Zero Flag
    mov rax, 25
    sub rax, 25
flags_zero_break:
    pushfq
    pop r8
    mov [flags_zero], r8

    ; Part B: Carry Flag (unsigned borrow)
    mov ax, 3
    sub ax, 5
flags_carry_break:
    pushfq
    pop r8
    mov [flags_carry], r8

    ; Part C: Sign Flag; same arithmetic experiment
    mov ax, 3
    sub ax, 5
flags_sign_break:
    pushfq
    pop r8
    mov [flags_sign], r8

    ; Part D: signed 8-bit overflow
    mov al, 127
    add al, 1
flags_overflow_break:
    pushfq
    pop r8
    mov [flags_overflow], r8

    ; 4. Bitwise operations (8-bit AL)
    mov al, [bit_a]
    and al, [bit_b]
    mov [and_result], al

    mov al, [bit_a]
    or al, [bit_b]
    mov [or_result], al

    mov al, [bit_a]
    xor al, [bit_b]
    mov [xor_result], al

    mov al, [bit_a]
    not al
    mov [not_result], al

program_end:
    xor eax, eax
    ret
