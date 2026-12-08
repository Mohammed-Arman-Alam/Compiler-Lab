%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <unistd.h>

int  yylex(void);
void yyerror(const char *msg);
extern char *yytext;

/* helper functions (written at the bottom of this file) */
void        fail(const char *msg);
int         lookup_var(const char *name);
int         lookup_func(const char *name);
double      get_var(int idx);
int         set_var(int idx, double value);
const char *var_name(int idx);
double      call_func(int idx, double x);
double      do_div(double a, double b);
double      do_mod(double a, double b);
double      do_pow(double a, double b);
double      do_bit(char op, double a, double b);
int         is_ok(double v);
void        show_value(const char *label, double v);
void        prompt(void);

int err_flag = 0;   /* 1 = a runtime error already happened on this line */
%}

%union {
    double num;   /* value of a number */
    int    idx;   /* position in the variable table or function table */
}

%token <num> NUMBER
%token <idx> VARIABLE FUNC
%token QUIT EOL SHL SHR
%type  <num> expr

/* lowest priority first, highest priority last */
%left  '|'
%left  '&'
%left  SHL SHR
%left  '+' '-'
%left  '*' '/' '%'
%right UMINUS
%right '^'

%%

input
    : /* nothing */
    | input line
    ;

line
    : EOL
        { prompt(); }
    | expr EOL
        {
            if (!err_flag && is_ok($1)) show_value(NULL, $1);
            err_flag = 0;
            prompt();
        }
    | VARIABLE '=' expr EOL
        {
            if (!err_flag && is_ok($3) && set_var($1, $3))
                show_value(var_name($1), $3);
            err_flag = 0;
            prompt();
        }
    | QUIT EOL
        { printf("Bye!\n"); exit(0); }
    | error EOL
        { yyerrok; err_flag = 0; prompt(); }
    ;

expr
    : NUMBER                    { $$ = $1; }
    | VARIABLE                  { $$ = get_var($1); }
    | expr '+' expr             { $$ = $1 + $3; }
    | expr '-' expr             { $$ = $1 - $3; }
    | expr '*' expr             { $$ = $1 * $3; }
    | expr '/' expr             { $$ = do_div($1, $3); }
    | expr '%' expr             { $$ = do_mod($1, $3); }
    | expr '^' expr             { $$ = do_pow($1, $3); }
    | expr '&' expr             { $$ = do_bit('&', $1, $3); }
    | expr '|' expr             { $$ = do_bit('|', $1, $3); }
    | expr SHL expr             { $$ = do_bit('<', $1, $3); }
    | expr SHR expr             { $$ = do_bit('>', $1, $3); }
    | '-' expr %prec UMINUS     { $$ = -$2; }
    | '(' expr ')'              { $$ = $2; }
    | FUNC '(' expr ')'         { $$ = call_func($1, $3); }
    ;

%%

/* ---------- error messages ---------- */

/* runtime error: print only the first one on a line */
void fail(const char *msg)
{
    if (!err_flag) {
        printf("Error: %s\n", msg);
        err_flag = 1;
    }
}

/* syntax error: called by yacc itself */
void yyerror(const char *msg)
{
    (void)msg;
    if (yytext[0] == '\n' || yytext[0] == '\0')
        printf("Syntax error: the expression is not finished.\n");
    else
        printf("Syntax error: unexpected '%s'. Check your brackets and operators.\n", yytext);
}

/* ---------- symbol table (variables) ---------- */

#define MAX_VARS 100

struct Symbol {
    char   name[32];
    double value;
    int    defined;
};

static struct Symbol table[MAX_VARS];
static int table_count = 0;

/* find a variable, or add it (without a value) if it is new */
int lookup_var(const char *name)
{
    int i;
    for (i = 0; i < table_count; i++)
        if (strncmp(table[i].name, name, 31) == 0)
            return i;
    if (table_count >= MAX_VARS)
        return -1;
    strncpy(table[table_count].name, name, 31);
    table[table_count].name[31] = '\0';
    table[table_count].defined = 0;
    return table_count++;
}

double get_var(int idx)
{
    char msg[80];
    if (idx < 0) {
        fail("too many variables (limit is 100)");
        return 0;
    }
    if (!table[idx].defined) {
        snprintf(msg, sizeof msg, "variable '%s' has no value yet", table[idx].name);
        fail(msg);
        return 0;
    }
    return table[idx].value;
}

int set_var(int idx, double value)
{
    if (idx < 0) {
        fail("too many variables (limit is 100)");
        return 0;
    }
    table[idx].value = value;
    table[idx].defined = 1;
    return 1;
}

const char *var_name(int idx)
{
    return table[idx].name;
}

/* ---------- built-in math functions ---------- */

static double f_sqrt(double x)
{
    if (x < 0) { fail("sqrt needs a number that is 0 or more"); return 0; }
    return sqrt(x);
}

static double f_log(double x)
{
    if (x <= 0) { fail("log needs a number bigger than 0"); return 0; }
    return log(x);
}

static double f_log10(double x)
{
    if (x <= 0) { fail("log10 needs a number bigger than 0"); return 0; }
    return log10(x);
}

struct Func {
    const char *name;
    double (*fn)(double);
};

static struct Func funcs[] = {
    { "sin",   sin   },
    { "cos",   cos   },
    { "tan",   tan   },
    { "sqrt",  f_sqrt },
    { "log",   f_log },
    { "log10", f_log10 },
    { "abs",   fabs  }
};

#define FUNC_COUNT ((int)(sizeof funcs / sizeof funcs[0]))

int lookup_func(const char *name)
{
    int i;
    for (i = 0; i < FUNC_COUNT; i++)
        if (strcmp(funcs[i].name, name) == 0)
            return i;
    return -1;
}

double call_func(int idx, double x)
{
    return funcs[idx].fn(x);
}

/* ---------- arithmetic with safety checks ---------- */

double do_div(double a, double b)
{
    if (b == 0) { fail("division by zero"); return 0; }
    return a / b;
}

double do_mod(double a, double b)
{
    if (b == 0) { fail("modulo by zero"); return 0; }
    return fmod(a, b);
}

double do_pow(double a, double b)
{
    double r;
    if (a == 0 && b < 0) { fail("0 cannot be raised to a negative power"); return 0; }
    r = pow(a, b);
    if (isnan(r)) { fail("this power has no real answer"); return 0; }
    return r;
}

/* bitwise operators only work on whole numbers */
static int to_whole(double v, long long *out)
{
    if (v != floor(v) || fabs(v) > 9e18) {
        fail("bitwise and shift operators need whole numbers");
        return 0;
    }
    *out = (long long)v;
    return 1;
}

double do_bit(char op, double a, double b)
{
    long long x, y;
    if (!to_whole(a, &x) || !to_whole(b, &y))
        return 0;

    switch (op) {
    case '&': return (double)(x & y);
    case '|': return (double)(x | y);
    case '<':
    case '>':
        if (y < 0 || y > 62) {
            fail("shift amount must be between 0 and 62");
            return 0;
        }
        if (op == '<')
            return (double)(long long)((unsigned long long)x << y);
        return (double)(x >> y);
    }
    return 0;
}

/* ---------- printing ---------- */

/* refuse results like infinity or nan */
int is_ok(double v)
{
    if (!isfinite(v)) {
        fail("the result is too big or is not a number");
        return 0;
    }
    return 1;
}

static void to_binary(unsigned long long n, char *out)
{
    char tmp[70];
    int i = 0, j = 0;
    if (n == 0) tmp[i++] = '0';
    while (n > 0) {
        tmp[i++] = (char)('0' + (n & 1));
        n >>= 1;
    }
    while (i > 0) out[j++] = tmp[--i];
    out[j] = '\0';
}

void show_value(const char *label, double v)
{
    if (label) printf("%s = ", label);
    else       printf("= ");
    printf("%.15g\n", v);

    /* for whole numbers, also show hex, octal and binary */
    if (v == floor(v) && fabs(v) < 1e15) {
        long long n = (long long)v;
        unsigned long long m = (unsigned long long)(n < 0 ? -n : n);
        const char *sign = (n < 0) ? "-" : "";
        char bin[70];
        to_binary(m, bin);
        printf("  hex: %s0x%llX   oct: %s0o%llo   bin: %s0b%s\n",
               sign, m, sign, m, sign, bin);
    }
}

void prompt(void)
{
    if (isatty(0)) {
        printf("calc> ");
        fflush(stdout);
    }
}

int main(void)
{
    if (isatty(0))
        printf("Multi-base calculator. Type 'quit' or 'exit' to leave.\n");
    prompt();
    yyparse();
    if (isatty(0))
        printf("\nBye!\n");
    return 0;
}
