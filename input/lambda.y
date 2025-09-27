%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef struct Expr {
    enum { VAR_E, ABS_E, APP_E } type;
    union {
        char* var;
        struct { char* param; struct Expr* body; } abs;
        struct { struct Expr* left; struct Expr* right; } app;
    };
} Expr;

Expr* make_var(char* name) {
    Expr* e = malloc(sizeof(Expr));
    e->type = VAR_E;
    e->var = name;
    return e;
}

Expr* make_abs(char* param, Expr* body) {
    Expr* e = malloc(sizeof(Expr));
    e->type = ABS_E;
    e->abs.param = param;
    e->abs.body = body;
    return e;
}

Expr* make_app(Expr* left, Expr* right) {
    Expr* e = malloc(sizeof(Expr));
    e->type = APP_E;
    e->app.left = left;
    e->app.right = right;
    return e;
}

void print_expr(Expr* e) {
    if (!e) return;
    switch (e->type) {
        case VAR_E:
            printf("%s", e->var);
            break;
        case ABS_E:
            printf("λ%s.", e->abs.param);
            print_expr(e->abs.body);
            break;
        case APP_E:
            printf("(");
            print_expr(e->app.left);
            printf(" ");
            print_expr(e->app.right);
            printf(")");
            break;
    }
    fflush(stdout);
}

void yyerror(const char* s) {
    fprintf(stderr, "Error: %s\n", s);
}

int yylex(void);
%}

%union {
    char* sval;
    struct Expr* expr;
}

%token <sval> VAR
%token LAMBDA DOT LPAREN RPAREN
%type <expr> expr atom application abstraction

%%

input:
    expr         { print_expr($1); printf("\n"); }
    ;

expr:
      abstraction
    | application
    ;

abstraction:
      LAMBDA VAR DOT expr   { $$ = make_abs($2, $4); }
    ;

application:
      atom
    | application atom      { $$ = make_app($1, $2); }
    ;

atom:
      VAR                  { $$ = make_var($1); }
    | LPAREN expr RPAREN   { $$ = $2; }
    ;

%%

int main() {
    printf("Enter a lambda expression:\n");
    yyparse();
    return 0;
}