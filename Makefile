uccompiler: lex.yy.c
	$(CC) -Wall -Wno-unused-function -o $@ lex.yy.c

lex.yy.c: uccompiler.l
	flex uccompiler.l

test: uccompiler
	./uccompiler < tests/sample.uc | diff - tests/sample.out && echo OK

clean:
	rm -f uccompiler lex.yy.c

.PHONY: test clean
