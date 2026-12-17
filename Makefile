CC=clang
CFLAGS=-Wall -Wextra -std=c99 -pedantic

ifeq ($(DEBUG),1)
    CFLAGS += -g -O0 -DDEBUG
endif

run: clear bac
	./bac

validate: clear bac validate

debug: clear bac
	gdb -tui ./bac

bac: bac.c
	$(CC) $(CFLAGS) -o bac bac.c

validate:
	valgrind --leak-check=full --show-leak-kinds=all -s ./bac

clear:
	rm -f bac


.PHONY: run debug clear
