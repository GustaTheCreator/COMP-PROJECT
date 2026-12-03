%{
#include <stdio.h>
int column = 1;
int line = 1;
int start_column = 1;
int comment_line, comment_column;
#define YY_USER_ACTION start_column = column; column += yyleng;
%}
digit   [0-9]
%x COMMENT
%%

"char"                  { printf("CHAR\n"); }
"else"                  { printf("ELSE\n"); }
"while"                 { printf("WHILE\n"); }
"if"                    { printf("IF\n"); }
"int"                   { printf("INT\n"); }
"short"                 { printf("SHORT\n"); }
"double"                { printf("DOUBLE\n"); }
"return"                { printf("RETURN\n"); }
"void"                  { printf("VOID\n"); }
"&&"                    { printf("LAND\n"); }
"=="                    { printf("EQ\n"); }
">="                    { printf("GE\n"); }
"<="                    { printf("LE\n"); }
"!="                    { printf("NE\n"); }
"||"                    { printf("OR\n"); }
";"                     { printf("SEMI\n"); }
"%"                     { printf("MOD\n"); }
"!"                     { printf("NOT\n"); }
"{"                     { printf("LBRACE\n"); }
"}"                     { printf("RBRACE\n"); }
"("                     { printf("LPAR\n"); }
")"                     { printf("RPAR\n"); }
">"                     { printf("GT\n"); }
"<"                     { printf("LT\n"); }
"="                     { printf("ASSIGN\n"); }
","                     { printf("COMMA\n"); }
"*"                     { printf("MUL\n"); }
"/"                     { printf("DIV\n"); }
"+"                     { printf("PLUS\n"); }
"-"                     { printf("MINUS\n"); }
"&"                     { printf("BITWISEAND\n"); }
"|"                     { printf("BITWISEOR\n"); }
"^"                     { printf("BITWISEXOR\n"); }

 /* IDENTIFIER */
[a-zA-Z_][a-zA-Z0-9_]*  { printf("IDENTIFIER(%s)\n", yytext); }
{digit}*"."{digit}+     { printf("DECIMAL(%s)\n", yytext); }
{digit}+                { printf("NATURAL(%s)\n", yytext); }

 /* whitespace and comments */
[ \t\r]+                { }
\n                      { line++; column = 1; }
"//".*                  { }
"/*"                    { comment_line = line; comment_column = start_column; BEGIN(COMMENT); }
<COMMENT>"*/"           { BEGIN(INITIAL); }
<COMMENT>\n             { line++; column = 1; }
<COMMENT>.              { }
<COMMENT><<EOF>>        { printf("ERROR at line %d, column %d: Unterminated comment\n", comment_line, comment_column);
                          return 0; }

.                       { printf("ERROR at line %d, column %d: Unrecognized character '%s'\n", line, start_column, yytext); }

%%
int main() {
    yylex();    /* run the lexical analysis automaton */
    return 0;
}
int yywrap() {  /* called on EOF, return 1 to terminate */
    return 1;
}
