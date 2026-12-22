# Assignment 2 — Register Analyse

## Project Overview

This project demonstrates x86-64 registers, memory addressing, processor flags, and bitwise operations. The program is written in NASM assembly and can be opened in SASM.

## 1. Registers

General-purpose registers are used to store data and perform operations. The main registers in this task are RAX, RBX, RCX, and RDX.

Each 64-bit register has smaller parts. For example, RAX contains EAX (32-bit), AX (16-bit), AH (high 8-bit), and AL (low 8-bit). Changing AL or AX changes only that part of RAX. When EAX is changed in 64-bit mode, the upper 32 bits of RAX become zero.

The program tests these changes using the value `0x123456789ABCDEF0`.

| Operation | RAX result |
|---|---|
| Initial value | `0x123456789ABCDEF0` |
| `mov al, 0x55` | `0x123456789ABCDE55` |
| `mov ax, 0x1122` | `0x123456789ABC1122` |
| `mov eax, 0xAABBCCDD` | `0x00000000AABBCCDD` |

### Special-purpose registers

| Register | Purpose |
|---|---|
| RIP | Stores the address of the next instruction. |
| RFLAGS | Stores processor status flags. |
| RSP | Points to the top of the stack. |
| RBP | Commonly used to access a function's stack frame. |
| CS | Code segment register. |
| DS | Data segment register. |
| SS | Stack segment register. |
| ES | Extra segment register. |

RAX, RBX, RCX, and RDX are general-purpose registers. RIP, RFLAGS, and RSP have special roles. Segment registers are included for theory and are not modified in this program.

## 2. Addressing Modes

Register addressing uses a register as an operand, for example `mov rax, rbx`. Immediate addressing uses a constant, for example `mov rcx, 100`.

The program also uses this array:

`numbers dq 10, 20, 30, 40, 50`

Each element occupies 8 bytes.

| Addressing mode | Example | Result |
|---|---|---:|
| Direct | `mov rax, [numbers]` | 10 |
| Register indirect | `mov rax, [rbx]` | 10 |
| Base + index × scale | `mov rax, [rbx + rcx*8]`, RCX = 2 | 30 |
| Displacement | `mov rax, [rbx + 8]` | 20 |
| Displacement | `mov rax, [rbx + 16]` | 30 |
| Displacement | `mov rax, [rbx + 32]` | 50 |

The effective address is calculated as:

`base + index × scale + displacement`

The scale is 8 because each array element is 8 bytes. The results are saved in separate memory variables.

## 3. Processor Flags

The program checks four processor flags:

- **ZF (Zero Flag):** becomes 1 when the result is zero.
- **CF (Carry Flag):** indicates an unsigned carry or borrow.
- **SF (Sign Flag):** shows the most significant bit of the result.
- **OF (Overflow Flag):** indicates signed arithmetic overflow.

| Operation | Result | ZF | CF | SF | OF |
|---|---:|---:|---:|---:|---:|
| `25 - 25` | `0` | 1 | 0 | 0 | 0 |
| `3 - 5` (16-bit) | `0xFFFE` | 0 | 1 | 1 | 0 |
| `127 + 1` (8-bit) | `0x80` | 0 | 0 | 1 | 1 |

In `25 - 25`, the result is zero, so ZF is set. In unsigned `3 - 5`, a borrow occurs, so CF is set. The result `0xFFFE` has its highest bit set, so SF is also set. In signed 8-bit arithmetic, `127 + 1` cannot be represented, so OF becomes 1.

CF and OF are different: CF is used for unsigned arithmetic, while OF is used for signed arithmetic.

## 4. Bitwise Operations

The operands are `bit_a = 0x3C` and `bit_b = 0x0F`.

| Operation | Operand A | Operand B | Result | Binary result |
|---|---|---|---|---|
| AND | `0x3C` | `0x0F` | `0x0C` | `00001100` |
| OR | `0x3C` | `0x0F` | `0x3F` | `00111111` |
| XOR | `0x3C` | `0x0F` | `0x33` | `00110011` |
| NOT | `0x3C` | — | `0xC3` | `11000011` |

AND keeps bits that are 1 in both operands. OR sets a bit if at least one operand has 1. XOR sets a bit when the two bits are different. NOT changes every bit to its opposite. NOT does not change processor flags.

## 5. How to Run

1. Open `register_analyse.asm` in SASM.
2. Select NASM x86-64.
3. Build and run the program.
4. Use the debugger to inspect registers, memory values, RIP, RSP, and RFLAGS.
5. Set breakpoints at the labels in the source code to inspect values after important operations.

## 6. Reflection

During this assignment, I learned how general-purpose registers work and how their smaller parts are connected. I also learned how to access array elements using different addressing modes. The processor flags help show the result of arithmetic operations, including zero, borrow, sign, and overflow. Bitwise operations are useful for working with individual bits. I used the debugger to check register and memory values during program execution.

## Screenshots

Add your own SASM screenshots to `docs/screenshots/`. Include screenshots of register changes, memory addressing, processor flags, and bitwise results. Screenshots must come from your own program execution.

## Project Structure

```text
assignment2-register-analyzer/
├── src/
│   └── register_analyse.asm
├── docs/
│   └── screenshots/
├── README.md
└── .gitignore
```
