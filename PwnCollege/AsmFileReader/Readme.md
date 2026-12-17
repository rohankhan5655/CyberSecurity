# Assembly File Reader (Linux x86-64)

A simple file reader written in **x86-64 Assembly Language** using Linux system calls. This program opens a text file, reads its contents into a buffer, and displays them on the terminal.

## 📌 Project Overview

This project demonstrates basic file handling in Linux using low-level system calls directly from Assembly language.

The program performs the following operations:

1. Opens `file.txt` using the `open` system call.
2. Reads file contents using the `read` system call.
3. Displays the contents on the terminal using the `write` system call.
4. Closes the file using the `close` system call.
5. Terminates the program using the `exit` system call.

## ⚙️ Architecture & Environment

- **Architecture:** Intel/AMD x86-64
- **Instruction Set:** x86-64
- **Assembly Syntax:** Intel Syntax
- **Operating System:** Linux
- **Assembler:** GNU Assembler (GAS)
- **System Calls:** Linux x86-64 System Calls
- **Development Environment:** Kali Linux

## 📂 Project Structure

```text
program/
├── file.txt
├── program.asm
└── README.md
```

## 🔧 Requirements

Make sure the following tools are installed:

- GCC
- GNU Assembler (as)
- GNU Linker (ld)
- Linux x86-64 environment

On Kali Linux, install the build tools using:

```bash
sudo apt update
sudo apt install build-essential
```

## 🚀 Compilation & Execution

**Step 1: Clone the repository**

```bash
git clone <repository-url>
cd <repository-name>
```

**Step 2: Assemble the program**

```bash
as --64 -o program.o program.asm
```

**Step 3: Link the object file**

```bash
ld -o program program.o
```

**Step 4: Run the program**

```bash
./program
```

The program will read `file.txt` and display its contents in the terminal.

## 🧠 Linux System Calls Used

This project uses Linux x86-64 system calls directly through the `syscall` instruction.

| System Call | Number | Purpose |
|---|---:|---|
| `read` | 0 | Read data from a file |
| `write` | 1 | Display data on stdout |
| `open` | 2 | Open a file |
| `close` | 3 | Close a file |
| `exit` | 60 | Terminate the program |

### System Call Register Convention

In Linux x86-64, system calls use the following registers:

| Register | Purpose |
|---|---|
| `RAX` | System call number / return value |
| `RDI` | First argument |
| `RSI` | Second argument |
| `RDX` | Third argument |
| `R10` | Fourth argument |
| `R8` | Fifth argument |
| `R9` | Sixth argument |

The `syscall` instruction transfers execution to the Linux kernel to perform the requested operation.

## 📖 Code Explanation

- **`.section .data`** – Stores initialized data, including the filename.
- **`.section .bss`** – Reserves 1024 bytes for the read buffer.
- **`.section .text`** – Contains executable instructions.
- **`_start`** – Entry point of the program.
- **`read_loop`** – Continuously reads file contents until EOF.
- **`close_file`** – Closes the opened file and exits the program.

## 📚 Reference

Linux System Call Table for x86-64:

https://blog.rchapman.org/posts/Linux_System_Call_Table_for_x86_64/

## 🎯 Learning Objectives

- Understanding x86-64 Assembly Language.
- Learning Intel Assembly syntax.
- Understanding Linux system call conventions.
- Working with file descriptors.
- Reading and writing files using low-level system calls.
- Understanding registers and the `syscall` instruction.

## 👨‍💻 Author

Created as a learning project to explore Linux x86-64 Assembly Language and low-level file operations.
