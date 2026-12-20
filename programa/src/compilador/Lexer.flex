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

%%

"gift" {return symbol(sym.CREACION);}
"navidad" {return symbol(sym.MAIN);}
"»" {return symbol(sym.FIN_LINEA);}
"+" {return symbol(sym.SUMA);}
"-" {return symbol(sym.RESTA);}
"//" {return symbol(sym.DIVISION_ENTERA);}
"/" {return symbol(sym.DIVISION_DECIMAL);}
"*" {return symbol(sym.MULTIPLICACION);}
"mod" {return symbol(sym.MODULO);}
"pot" {return symbol(sym.POTENCIA);}
"++" {return symbol(sym.SUMA_OPERANDO);}
"--" {return symbol(sym.RESTA_OPERANDO);}
"¿" {return symbol(sym.ABRIR_INTERROGACION);}
"?" {return symbol(sym.CERRAR_INTERROGACION);}
"ʃ" {return symbol(sym.ABRIR_INDICE);}
"ʅ" {return symbol(sym.CERRAR_INDICE);}
"є" {return symbol(sym.ABRIR_PARENTESIS);}
"э" {return symbol(sym.CERRAR_PARENTESIS);}
"glob" {return symbol(sym.VARIABLE_GLOBAL);}
"loc" {return symbol(sym.VARIABLE_LOCAL);}
"Ͱ" {return symbol(sym.ASIGNACION);}
"λ" {return symbol(sym.CONJUNCION);}
"θ" {return symbol(sym.DISYUNCION);}
"Σ" {return symbol(sym.NEGACION);}
"|" {return symbol(sym.COMENTARIO);}
"¡" {return symbol(sym.INICIO_COMENTARIO);}
"!" {return symbol(sym.FIN_COMENTARIO);}
"if" {return symbol(sym.IF);}
"else" {return symbol(sym.ELSE);}
"elif" {return symbol(sym.ELIF);}
"while" {return symbol(sym.WHILE);}
"loop" {return symbol(sym.LOOP);}
"show" {return symbol(sym.SHOW);}
"get" {return symbol(sym.GET);}
"true" {return symbol(sym.TRUE);}
"false" {return symbol(sym.FALSE);}
"int" {return symbol(sym.TIPO);}
"bool" {return symbol(sym.TIPO);}
"char" {return symbol(sym.TIPO);}
"float" {return symbol(sym.TIPO);}
"string" {return symbol(sym.TIPO);}


