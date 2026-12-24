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
 *
 * Estados lexicos:
 *   COMENTARIO_BLOQUE  dentro de un comentario ¡ ... !
 *   CADENA             dentro de un literal string "..."
 *   PANICO             tras un error: descarta el resto de la linea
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

%xstate COMENTARIO_BLOQUE, CADENA, PANICO

%{
    /* Errores lexicos encontrados, en orden de aparicion (Main los escribe a archivo). */
    private final java.util.List<String> errores = new java.util.ArrayList<>();

    /* Posicion donde empezo el comentario de bloque abierto (para reportarlo si no se cierra). */
    private int lineaComentario, columnaComentario;

    /* Lexema del string que se esta leyendo y posicion de su comilla de apertura. */
    private final StringBuilder cadena = new StringBuilder();

    /* Enteros positivos que guardan la linea y columna de un caracter en especifico */
    private int lineaCadena, columnaCadena;

    /**
     * Devuelve la lista de errores capturados por el lexer.
     * La lista contiene mensajes descriptivos del error tipo:
     * Error lexico en linea #, columna #: mensaje 'caracter'
     * 
     * @return una {@link java.utils.List} de cadenas con los 
     * mensajes de error
     */
    public java.util.List<String> getErrores() {
        return errores;
    }

    /**
     * Devuelve el tipo del caracter, su fila, columna y el caracter mismo
     * @param type - tipo del simbolo
     * @return un {@link java_cup.runtime.Symbol} con el tipo, linea
     * columna y el caracter
     */
    private Symbol symbol(int type) {
        return new Symbol(type, yyline + 1, yycolumn + 1, yytext());
    }

    /**
     * Registra y muestra en consola un mensaje de error descriptivo
     * quye incluye la linea, columna y el mensaje en cuestion
     * @param mensaje - mensaje descriptivo con 
     * @param linea - linea donde se encuentra el caracter
     * @param columna - columna donde se encuentra el caracter
     */
    private void reportarError(String mensaje, int linea, int columna) {
        String error = "Error lexico en linea " + linea + ", columna " + columna + ": " + mensaje;
        errores.add(error);
        System.err.println(error);
    }
%}

ENTERO = 0|[1-9][0-9]*
FLOTANTE = 0\.0|(0|[1-9][0-9]*)\.[0-9]*[1-9]

/* char y string estandar: 'a' y "texto", con escapes \n \t \r \0 \\ \' \" */
ESCAPE = \\[ntr0\\\'\"]
CARACTER = \'([^\'\\\r\n]|{ESCAPE})\'
CARACTER_MALO = \'([^\'\\\r\n]|{ESCAPE})*\'?

%%

/* ---------- Espacios ---------- */
[ \t\r\n]+                { /* ignorar espacios */ }
\uFEFF                    { /* ignorar BOM (marca UTF-8 de algunos editores) */ }

/* ---------- Comentarios (se ignoran, no generan token) ---------- */
"|" [^\r\n]*              { /* comentario de una linea */ }
"¡"                       { lineaComentario = yyline + 1; columnaComentario = yycolumn + 1;
                            yybegin(COMENTARIO_BLOQUE); }

<COMENTARIO_BLOQUE> {
    "!"                   { yybegin(YYINITIAL); }
    [^!]+                 { /* contenido del comentario */ }
    <<EOF>>               { reportarError("comentario de bloque sin cerrar (abre con '¡')",
                                          lineaComentario, columnaComentario);
                            yybegin(YYINITIAL);
                            return symbol(sym.EOF); }
}

/* ---------- Palabras reservadas ---------- */
"gift"                    { return symbol(sym.CREACION); }
"navidad"                 { return symbol(sym.MAIN); }
"coal"                    { return symbol(sym.COAL); }
"mod"                     { return symbol(sym.MODULO); }
"pot"                     { return symbol(sym.POTENCIA); }
"glob"                    { return symbol(sym.VARIABLE_GLOBAL); }
"loc"                     { return symbol(sym.VARIABLE_LOCAL); }
"if"                      { return symbol(sym.IF); }
"else"                    { return symbol(sym.ELSE); }
"elif"                    { return symbol(sym.ELIF); }
"loop"                    { return symbol(sym.LOOP); }
"exit"                    { return symbol(sym.EXIT); }
"when"                    { return symbol(sym.WHEN); }
"end"                     { return symbol(sym.END); }
"switch"                  { return symbol(sym.SWITCH); }
"return"                  { return symbol(sym.RETURN); }
"break"                   { return symbol(sym.BREAK); }
"show"                    { return symbol(sym.SHOW); }
"get"                     { return symbol(sym.GET); }
"case"                    { return symbol(sym.CASE); }
"default"                 { return symbol(sym.DEFAULT); }

/* Tipos (palabras estandar, segun indicacion del profesor) */
"int"                     { return symbol(sym.INT); }
"float"                   { return symbol(sym.FLOAT); }
"bool"                    { return symbol(sym.BOOL); }
"char"                    { return symbol(sym.CHAR); }
"string"                  { return symbol(sym.STRING); }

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
"true" | "false"          { return symbol(sym.L_BOOLEANO); }
{CARACTER}                { return symbol(sym.L_CHAR); }

/* char mal formado: se reporta y se descarta el resto de la linea.
 * Un char valido coincide con el mismo largo y su regla va antes, asi que gana. */
{CARACTER_MALO}           { reportarError("literal char mal formado o sin cerrar " + yytext(),
                                          yyline + 1, yycolumn + 1);
                            yybegin(PANICO); }

/* string: la comilla de apertura entra al estado CADENA, que arma el lexema */
\"                        { cadena.setLength(0);
                            cadena.append(yytext());
                            lineaCadena = yyline + 1; columnaCadena = yycolumn + 1;
                            yybegin(CADENA); }

<CADENA> {
    \"                    { cadena.append(yytext());
                            yybegin(YYINITIAL);
                            return new Symbol(sym.L_STRING, lineaCadena, columnaCadena,
                                              cadena.toString()); }
    [^\n\r\"\\]+          { cadena.append(yytext()); }
    {ESCAPE}              { cadena.append(yytext()); }
    \\                    { reportarError("secuencia de escape invalida en string",
                                          yyline + 1, yycolumn + 1);
                            yybegin(PANICO); }
    \r|\n|\r\n            { reportarError("literal string sin cerrar",
                                          lineaCadena, columnaCadena);
                            yybegin(YYINITIAL); }
    <<EOF>>               { reportarError("literal string sin cerrar",
                                          lineaCadena, columnaCadena);
                            yybegin(YYINITIAL);
                            return symbol(sym.EOF); }
}

/* ---------- Identificadores ---------- */
[a-zA-Z_][a-zA-Z0-9_]*    { return symbol(sym.ID); }

/* ---------- Error lexico + recuperacion en modo panico (siempre al final) ----------
 * Se reporta el caracter no reconocido, se descarta el resto de la linea
 * y el analisis continua en la linea siguiente.
 */
[^]                       { reportarError("caracter no reconocido '" + yytext() + "'",
                                          yyline + 1, yycolumn + 1);
                            yybegin(PANICO); }

<PANICO> {
    [^\r\n]+              { /* descartar el resto de la linea */ }
    \r\n|\r|\n            { yybegin(YYINITIAL); }
}
