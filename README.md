# Assignment 1: Numeric Data Inspector

# A. Project Overview
Develop a small x86-64 assembly program ("numeric_inspector.asm") that demonstrates how different data types are stored in memory and how arithmetic operations are performed using processor registers. The primary purpose of the assignment is to explore how low-level computer architecture works, including integer representation, memory sections, and register-based execution.

The program declares variables of different sizes (byte, word, doubleword, quadword) and a constant, moves these values between memory and 64-bit registers using "MOV" and "MOVZX", saves copies into ".bss", and calculates addition, subtraction, multiplication, unsigned division, and signed addition.

# B. Environment and Program Structure
 Environment: SASM IDE configured for the x86-64 architecture using the NASM assembler on Windows.
 "section .data": Stores initialized variables in the executable file and RAM before program execution begins
 "section .bss": Reserves uninitialized memory space ("resq") at runtime for storing copied values and arithmetic results without increasing the compiled binary size.
 "section .text": Contains the executable machine instructions of the program.
 Entry Point: Defined using "global main" (making the symbol visible to the linker) and the "main:" label, where CPU execution begins.
 CPU registers (RAX, RBX, RCX, RDX, RSI, RDI) act as fast internal processor storage required for performing arithmetic and moving data, whereas RAM provides addressable storage for variables.

# C. Data Representation
# Declared Variables and Constants
 "byte_value" ("db"): 1 byte (8 bits), initial value "0x2A" (42 in decimal).
 "word_value" ("dw"): 2 bytes (16 bits), initial value "0x1234" (4660 in decimal).
 "dword_value" ("dd"): 4 bytes (32 bits), initial value "0x12345678" (305419896 in decimal).
 "qword_value" ("dq"): 8 bytes (64 bits), initial value "0x1122334455667788".
 "first_number" ("dq"): 8 bytes (64 bits), initial value "125".
 "second_number" ("dq"): 8 bytes (64 bits), initial value "8".
 "signed_number" ("dq"): 8 bytes (64 bits), initial value "-37".
 "MULTIPLIER" ("equ"): 0 bytes (compile-time constant), value "3".

 Difference between "db", "dw", "dd", and "dq": "db" (Define Byte) reserves 1 byte, "dw" (Define Word) reserves 2 bytes, "dd" (Define Doubleword) reserves 4 bytes, and "dq" (Define Quadword) reserves 8 bytes of initialized memory.
 Variable vs. Constant ("equ"): A variable in ".data" has a memory address in RAM, takes up space, and its value can change while the program runs. A constant created with "equ" (like "MULTIPLIER equ 3") does not use any memory NASM simply replaces its name with the number "3" during assembly.

# D. Implementation and Results

 Data transfer instructions: "MOVZX" loads "byte_value" ("0x2A") and "word_value" ("0x1234") into "RAX" and "RBX" with zero extension. "MOV ECX, dword [dword_value]" loads the 32-bit value and automatically zeros the upper 32 bits of "RCX". Standard 64-bit "MOV" instructions load "qword" variables into "RDX", "RSI", and "RDI", and then save all register values into ".bss".
 Arithmetic instructions: "ADD" adds "second_number" to "first_number" (125 + 8) and to "signed_number" (-37 + 8). "SUB" subtracts "8" from "125". "IMUL" multiplies "125" by "8". "DIV" divides "RDX:RAX" (125) by "RBX" (8) after clearing "RDX" with "xor rdx, rdx", saving the quotient in "RAX" and remainder in "RDX".

### Expected vs. Actual Results
 "copy_byte" ("MOVZX RAX, byte [byte_value]"):  Expected "42", Actual "42"  
 "copy_word" ("MOVZX RBX, word [word_value]"):  Expected "4660", Actual "4660"  
 "copy_dword" ("MOV ECX, dword [dword_value]"): Expected "305419896", Actual "305419896"  
 "copy_qword" ("MOV RDX, qword [qword_value]"): Expected "1234605616436508552", Actual "1234605616436508552"  
 "res_add" ("ADD RAX, [second_number]"):        Expected "133", Actual "133"  
 "res_sub" ("SUB RAX, [second_number]"):        Expected "117", Actual "117"  
 "res_imul" ("IMUL RAX, [second_number]"):      Expected "1000", Actual "1000"  
 "res_div_quot" ("DIV RBX" -> "RAX"):           Expected "15", Actual "15"  
 "res_div_rem" ("DIV RBX" -> "RDX"):            Expected "5", Actual "5"  
 "res_signed_add" ("ADD RAX, [second_number]"): Expected "-29", Actual "-29"  

# SASM Screenshots
1. Registers - docs/screenshots/registers.jpg
2. Arithmetic Results - docs/screenshots/memory.jpg
3. Copied Data - docs/screenshots/memory2.jpg

# E. Instructions to Assemble and Run
1. Open SASM IDE.
2. Go to Settings > Settings > Build and set:
    Mode: x64
    Assembler: NASM
3. Open "src/numeric_inspector.asm".
4. Press run to run the program.

# F. Reflection
Working on this assignment helped me understand how a CPU actually processes data at a low level. Instead of working with abstract variables like in C++, in NASM I had to pay attention to exact byte sizes ("db", "dw", "dd", "dq") and move data into registers before performing any calculation.

The main issues were forgetting to switch SASM from 32-bit mode to x64 at the beginning and remembering to clear "RDX" with "xor rdx, rdx" before running "DIV" so it wouldn't crash or produce wrong numbers. Overall, assembly requires much more manual control over memory and registers than high-level languages, which makes it easier to see how hardware executes code in one certain order.

# Data Representation Analysis
1. Decimal (base-10) is used by humans; binary (base-2, "0" and "1") is used by CPU hardware (transistor states); hexadecimal (base-16, "0-9" and "A-F") is a compact way to write binary numbers where 1 hex digit equals 4 bits.
2.  Decimal: 42
    Binary: 00101010
    Hexadecimal: "0x2A"
3. Byte = 8 bits, word = 16 bits, doubleword = 32 bits, quadword = 64 bits.
4. Signed vs. unsigned integers: Unsigned integers store only positive values and zero (0 to 2^n  1). Signed integers use the most significant bit as a sign bit ("0" for positive, "1" for negative), covering -2^(n-1) to 2^(n-1)  1.
5. Negative integers in two's complement: Take the binary form of the positive number, invert all bits (0 becomes 1, 1 becomes 0), and add "1".
6. Little-endian byte ordering: x86-64 stores the least significant byte at the lowest memory address. This makes type casting easier (reading 1 or 2 bytes from the start of a 64-bit variable works without changing its address) and simplifies hardware arithmetic.
    Bytes of "qword_value" ("0x1122334455667788") in memory: From lowest address ("Base") to highest ("Base + 7"), the bytes are stored in reverse order: "88", "77", "66", "55", "44", "33", "22", "11".
7. Registers are built directly into the CPU and work almost instantly without memory addresses. RAM is external memory accessed through addresses over the bus, which is much slower.
8. "MOVZX" copies an 8-bit or 16-bit value into the lower bits of a 64-bit register and fills all remaining upper bits with "0", keeping the unsigned value intact.
9. "MOV" copies data between operands of the exact same size. "MOVZX" moves a smaller source into a larger destination register and pads the extra upper bits with zeros.
10. The instruction pointer ("RIP") holds the address of the next instruction the CPU will execute. General-purpose registers ("RAX", "RBX", "RCX", etc.) store operands, pointers, and intermediate calculation results.
