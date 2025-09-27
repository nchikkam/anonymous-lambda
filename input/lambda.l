%{
#include "y.tab.h"
extern YYSTYPE yylval;
%}

%%
[ \t\n]+              ; // Ignore whitespace
\\                   return LAMBDA;
λ                    return LAMBDA;
[a-zA-Z_][a-zA-Z0-9_]* {
    yylval.sval = strdup(yytext);
    return VAR;
}
"\."                 return DOT;
"("                  return LPAREN;
")"                  return RPAREN;
.                    return yytext[0];
%%

int yywrap() {
    return 1;
}