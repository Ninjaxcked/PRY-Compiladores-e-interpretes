/*
 * Lexer.flex  -  PLANTILLA MINIMA (solo para verificar que el entorno funciona).
 * Reemplazar las reglas por las del lenguaje del Anexo I.
 */
package compilador;

import java_cup.runtime.Symbol;

%%

%class Lexer
%public
%unicode
%cup
%line
%column

%{
    private Symbol symbol(int type) {
        return new Symbol(type, yyline + 1, yycolumn + 1, yytext());
    }
%}

%%

[ \t\r\n]+        { /* ignorar espacios */ }
[a-zA-Z_][a-zA-Z0-9_]*   { return symbol(sym.ID); }
[^]               { System.err.println("Error lexico: '" + yytext() + "' en linea " + (yyline + 1) + ", columna " + (yycolumn + 1)); }
