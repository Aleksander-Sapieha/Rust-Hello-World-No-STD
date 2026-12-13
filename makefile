all:
	@mkdir -p build
	@rustc --emit=obj -C panic=abort src/main.rs -o build/main.o
	@rustc --emit=obj src/pchar.rs -o build/pchar.o
	@nasm -f elf64 src/_start.asm -o build/_start.o
	@nasm -f elf64 src/print.asm -o build/print.o
	@ld build/main.o build/pchar.o build/print.o build/_start.o -o build/out
	