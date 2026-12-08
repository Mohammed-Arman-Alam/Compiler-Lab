%option noyywrap

%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>
#include "y.tab.h"

/* these two live in mbcalc.y */
int lookup_var(const char *name);
int lookup_func(const char *name);

/* turn the digits of a binary / octal / hex number into a double */
static double parse_base(const char *digits, int base)
{
    double value = 0;
    for (; *digits; digits++) {
        int d;
        if (isdigit((unsigned char)*digits))
            d = *digits - '0';
        else
            d = tolower((unsigned char)*digits) - 'a' + 10;
        value = value * base + d;
    }
    return value;
}
%}

%%

[ \t\r]+              { /* ignore spaces and tabs */ }

0[bB][01]+            { yylval.num = parse_base(yytext + 2, 2);  return NUMBER; }
0[oO][0-7]+           { yylval.num = parse_base(yytext + 2, 8);  return NUMBER; }
0[xX][0-9a-fA-F]+     { yylval.num = parse_base(yytext + 2, 16); return NUMBER; }

([0-9]+(\.[0-9]*)?|\.[0-9]+)([eE][-+]?[0-9]+)?   {
                        yylval.num = atof(yytext);
                        return NUMBER;
                      }

"<<"                  { return SHL; }
">>"                  { return SHR; }

[A-Za-z_][A-Za-z0-9_]* {
                        int f;
                        if (strcmp(yytext, "quit") == 0 || strcmp(yytext, "exit") == 0)
                            return QUIT;
                        f = lookup_func(yytext);
                        if (f >= 0) {
                            yylval.idx = f;
                            return FUNC;
                        }
                        yylval.idx = lookup_var(yytext);
                        return VARIABLE;
                      }

\n                    { return EOL; }

.                     { return yytext[0]; }

%%
