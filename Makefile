all: src/task1 src/task1_2 src/task2 src/task2_2 src/task2_3

src/driver.o: src/driver.c
	gcc -m32 -c $< -o $@

src/%.o: src/%.asm src/asm_io.inc
	nasm -I src/ -f elf $< -o $@

src/task1: src/task1.o src/driver.o src/asm_io.o
	gcc -m32 -no-pie $^ -o $@

src/task1_2: src/task1_2.o src/driver.o src/asm_io.o
	gcc -m32 -no-pie $^ -o $@

src/task2: src/task2.o src/driver.o src/asm_io.o
	gcc -m32 -no-pie $^ -o $@

src/task2_2: src/task2_2.o src/driver.o src/asm_io.o
	gcc -m32 -no-pie $^ -o $@

src/task2_3: src/task2_3.o src/driver.o src/asm_io.o
	gcc -m32 -no-pie $^ -o $@

.PHONY: all clean

clean:
	rm -f src/*.o src/task1 src/task1_2 src/task2 src/task2_2 src/task2_3
