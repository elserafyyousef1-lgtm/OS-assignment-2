# OS Assignment 2 - Basic forks and C Style Development

CSE233 Operating Systems. This project has the code examples of **Lab 5 (Process Management)**:
creating a process with `fork()`, starting, stopping, pausing and resuming processes,
and the role of the **Linker** and the **Loader**. All the C examples are compiled with a **makefile**.

## Project structure

```
OS-assignment-2/
├── process_creation.c   # Exercise 1: create a child process with fork()
├── file1.c              # Exercise 5: defines the function hello()
├── file2.c              # Exercise 5: main() calls hello() from file1.c
├── simple_program.c     # Exercise 6: simple program to inspect with ldd
├── makefile             # compiles and runs all the examples
├── answers.txt          # explanation of every example + job of the Linker and the Loader
├── screenshots/         # screenshots of compiling and running every exercise
├── README.md
└── LICENSE              # MIT License
```

## Prerequisites

Linux (Ubuntu) with:
- `gcc` - to compile the C programs
- `make` - to use the makefile
- `ldd` - already installed on Ubuntu

## Installation

Install the prerequisites on Ubuntu:

```bash
sudo apt update
sudo apt install gcc make git
```

Download the project:

```bash
git clone https://github.com/elserafyyousef1-lgtm/OS-assignment-2.git
cd OS-assignment-2
```

## Usage

1. Compile all the examples:

```bash
make
```

2. Run all the programs:

```bash
make run
```

3. Or run each program by itself:

```bash
./process_creation    # Exercise 1
./output_program      # Exercise 5
./simple_program      # Exercise 6
ldd simple_program    # Exercise 6: list the shared libraries
```

4. Exercises 2, 3 and 4 are terminal commands:

```bash
# Exercise 2: start a process in the background and list the jobs
sleep 300 &
jobs

# Exercise 3: find the PID, stop the process, verify it stopped
ps aux | grep sleep
kill <PID>
ps aux | grep sleep

# Exercise 4: pause and resume a process
sleep 300 &
ps aux | grep sleep
kill -STOP <PID>
kill -CONT <PID>
```

5. Delete the compiled programs:

```bash
make clean
```

## Screenshots

Exercise 1: Using fork()

![Exercise 1](screenshots/exercise1_fork.jpg)

Exercise 2: Starting processes in the background

![Exercise 2](screenshots/exercise2_background.jpg)

Exercise 3: Stopping processes

![Exercise 3](screenshots/exercise3_kill.jpg)

Exercise 4: Pausing and resuming a process

![Exercise 4](screenshots/exercise4_stop_cont.jpg)

Exercise 5: Role of the Linker

![Exercise 5](screenshots/exercise5_linker.jpg)

Exercise 6: Role of the Loader

![Exercise 6](screenshots/exercise6_loader.jpg)

makefile: `make clean`, `make` and `make run`

![makefile](screenshots/makefile_make_run.jpg)

## Contributing

Pull requests are welcome. For major changes, please open an issue first
to discuss what you would like to change.

## License

[MIT](https://choosealicense.com/licenses/mit/)
