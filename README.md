# µC lexer

Lexical analyser for µC, a small subset of C, written in [flex](https://github.com/westes/flex) for a Compilers course. Only the lexer exists: there is no parser, semantic analysis or code generation.

## Build, run and test

Needs `flex`, a C compiler and `make`.

```bash
make
./uccompiler < tests/sample.uc
make test
```

## Tokens

| Kind | Output |
| --- | --- |
| Keywords | `CHAR` `ELSE` `WHILE` `IF` `INT` `SHORT` `DOUBLE` `RETURN` `VOID` |
| Operators | `ASSIGN` `PLUS` `MINUS` `MUL` `DIV` `MOD` `NOT` `EQ` `NE` `LT` `GT` `LE` `GE` `LAND` `OR` `BITWISEAND` `BITWISEOR` `BITWISEXOR` |
| Punctuation | `SEMI` `COMMA` `LBRACE` `RBRACE` `LPAR` `RPAR` |
| With value | `IDENTIFIER(...)` `NATURAL(...)` `DECIMAL(...)` |

Whitespace, `//` comments and `/* */` comments are skipped. Unknown characters and unterminated comments are reported with line and column.

## Not supported

- Character and string literals.
- Exponents in decimal numbers.

The course assignment is not in this repository, so the token names were not checked against it.
