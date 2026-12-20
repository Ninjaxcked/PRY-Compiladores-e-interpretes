/*
 * Lexer.flex  -  Analizador lexico del lenguaje del Anexo I.
 *
 * Orden de las reglas (importante): JFlex escoge la coincidencia mas larga y,
 * si hay empate de largo, la regla que aparece primero. Por eso:
 *   1. espacios y comentarios
 *   2. palabras reservadas (antes del identificador)
 *   3. operadores y simbolos
 *   4. identificador
 *   5. [^] (error) siempre al final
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

ENTERO = 0|[1-9][0-9]*
FLOTANTE = 0\.0|(0|[1-9][0-9]*)\.[0-9]*[1-9]

%%

/* ---------- Espacios ---------- */
[ \t\r\n]+                { /* ignorar espacios */ }
\uFEFF                    { /* ignorar BOM (marca UTF-8 de algunos editores) */ }

/* ---------- Comentarios (se ignoran, no generan token) ---------- */
"|" [^\r\n]*              { /* comentario de una linea */ }
"¡" [^!]* "!"             { /* comentario de bloque */ }

/* ---------- Palabras reservadas ---------- */
"gift"                    { return symbol(sym.CREACION); }
"navidad"                 { return symbol(sym.MAIN); }
"mod"                     { return symbol(sym.MODULO); }
"pot"                     { return symbol(sym.POTENCIA); }
"glob"                    { return symbol(sym.VARIABLE_GLOBAL); }
"loc"                     { return symbol(sym.VARIABLE_LOCAL); }
"if"                      { return symbol(sym.IF); }
"else"                    { return symbol(sym.ELSE); }
"elif"                    { return symbol(sym.ELIF); }
"while"                   { return symbol(sym.WHILE); }
"loop"                    { return symbol(sym.LOOP); }
"show"                    { return symbol(sym.SHOW); }
"get"                     { return symbol(sym.GET); }
"true"                    { return symbol(sym.TRUE); }
"false"                   { return symbol(sym.FALSE); }
"int"                     { return symbol(sym.TIPO); }
"bool"                    { return symbol(sym.TIPO); }
"char"                    { return symbol(sym.TIPO); }
"float"                   { return symbol(sym.TIPO); }
"string"                  { return symbol(sym.TIPO); }

/* ---------- Operadores aritmeticos ---------- */
"++"                      { return symbol(sym.SUMA_OPERANDO); }
"--"                      { return symbol(sym.RESTA_OPERANDO); }
"+"                       { return symbol(sym.SUMA); }
"-"                       { return symbol(sym.RESTA); }
"//"                      { return symbol(sym.DIVISION_ENTERA); }
"/"                       { return symbol(sym.DIVISION_DECIMAL); }
"*"                       { return symbol(sym.MULTIPLICACION); }

/* ---------- Operadores relacionales (simbolos estandar) ----------
 * "!=" no choca con el fin de comentario "!": ese solo se reconoce
 * dentro del estado COMENTARIO_BLOQUE.
 */
"<="                      { return symbol(sym.MENOR_IGUAL); }
">="                      { return symbol(sym.MAYOR_IGUAL); }
"=="                      { return symbol(sym.IGUAL); }
"!="                      { return symbol(sym.DIFERENTE); }
"<"                       { return symbol(sym.MENOR); }
">"                       { return symbol(sym.MAYOR); }

/* ---------- Operadores logicos y asignacion ---------- */
"Ͱ"                       { return symbol(sym.ASIGNACION); }
"λ"                       { return symbol(sym.CONJUNCION); }
"θ"                       { return symbol(sym.DISYUNCION); }
"Σ"                       { return symbol(sym.NEGACION); }

/* ---------- Delimitadores ---------- */
"»"                       { return symbol(sym.FIN_LINEA); }
"¿"                       { return symbol(sym.ABRIR_INTERROGACION); }
"?"                       { return symbol(sym.CERRAR_INTERROGACION); }
"ʃ"                       { return symbol(sym.ABRIR_INDICE); }
"ʅ"                       { return symbol(sym.CERRAR_INDICE); }
"є"                       { return symbol(sym.ABRIR_PARENTESIS); }
"э"                       { return symbol(sym.CERRAR_PARENTESIS); }
","                       { return symbol(sym.COMA); }
":"                       { return symbol(sym.DOS_PUNTOS); }

/* ---------- Literales ---------- */
{FLOTANTE}                { return symbol(sym.L_FLOTANTE); }
{ENTERO}                  { return symbol(sym.L_ENTERO); }

/* ---------- Identificadores ---------- */
[a-zA-Z_][a-zA-Z0-9_]*    { return symbol(sym.ID); }

/* ---------- Error lexico (siempre la ultima regla) ---------- */
[^]                       { System.err.println("Error lexico: '" + yytext() + "' en linea " + (yyline + 1) + ", columna " + (yycolumn + 1)); }
