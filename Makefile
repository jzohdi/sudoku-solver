# simple compilation:
# gcc sudoku.c queue.c hashmaps.c -o driver.x
CC = gcc
CFLAGS = -ansi -pedantic-errors -Wall -Werror -Wshadow -fstack-protector-all
HDRS = sudoku.h queue.h hashmaps.h
OBJS = sudoku.o queue.o hashmaps.o
FLS = sudoku.c queue.c hashmaps.c

all: sudoku.x

manual:
	gcc sudoku.c queue.c hashmaps.c -o sudoku.x

sudoku.x: sudoku.o queue.o hashmaps.o
	$(CC) $(OBJS) -o sudoku.x

sudoku.o: sudoku.c sudoku.h hashmaps.h
	$(CC) $(CFLAGS) -c sudoku.c

queue.o: queue.c queue.h
	$(CC) $(CFLAGS) -c queue.c

hashmaps.o: hashmaps.c hashmaps.h
	$(CC) $(CFLAGS) -c hashmaps.c

test:
	./sudoku.x file < ./Tests/test01.input
	./sudoku.x file < ./Tests/test02.input
	./sudoku.x file < ./Tests/test03.input

testdiff:
	./sudoku.x file < ./Tests/test01.input | diff - test01.output
	./sudoku.x file < ./Tests/test02.input | diff - test02.output
	./sudoku.x file < ./Tests/test03.input | diff - test03.output

clean:
	rm -rf sudoku.x *.o
