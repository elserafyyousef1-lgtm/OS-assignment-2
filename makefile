# makefile for Assignment 2 - Lab 5 examples
CC = gcc

.PHONY: all run clean

all: process_creation output_program simple_program

# Exercise 1: Using fork() in C
process_creation: process_creation.c
	$(CC) process_creation.c -o process_creation

# Exercise 5: Role of the Linker (link file1.c and file2.c together)
output_program: file1.c file2.c
	$(CC) file1.c file2.c -o output_program

# Exercise 6: Role of the Loader
simple_program: simple_program.c
	$(CC) simple_program.c -o simple_program

run: all
	@echo "===== Exercise 1: ./process_creation ====="
	./process_creation
	@echo "===== Exercise 5: ./output_program ====="
	./output_program
	@echo "===== Exercise 6: ./simple_program ====="
	./simple_program
	@echo "===== Exercise 6: ldd simple_program ====="
	ldd simple_program

clean:
	rm -f process_creation output_program simple_program
