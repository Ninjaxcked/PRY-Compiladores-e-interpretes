# Inventario de tokens – Anexo I

Proyecto 1 – Análisis Léxico · Compiladores e Intérpretes · Verano 2026

Este inventario lista los terminales que el Anexo I define o exige. La columna **Ref.** indica el inciso del Anexo I de donde sale cada uno. La columna **Estado** usa:

- **Definido**: el Anexo I da el lexema exacto.
- **Pendiente**: el Anexo I exige el token pero no da su lexema o su sintaxis; hay que confirmarlo con el profesor antes de escribir la regla.

Los nombres de token que ya existen en `Parser.cup`/`sym.java` se mantienen. Los relacionales usan los nombres que aparecen en el inciso u del Anexo I.

## 1. Palabras reservadas

| Token | Lexema | Descripción | Ref. | Estado |
|---|---|---|---|---|
| VARIABLE_GLOBAL | `glob` | Creación de variable global | b | Definido |
| VARIABLE_LOCAL | `loc` | Creación de variable local | e.i | Definido |
| CREACION | `gift` | Creación de funciones | q | Definido |
| MAIN | `navidad` | Procedimiento inicial (main) | r | Definido |
| COAL | `coal` | Tipo del procedimiento `navidad` | r | Definido |
| SHOW | `show` | Escribir en la salida estándar | p | Definido |
| GET | `get` | Leer de la entrada estándar | p | Definido |
| IF | `if` | Condicional | o | Definido |
| ELIF | `elif` | Condicional alterna | o | Definido |
| ELSE | `else` | Rama por defecto del condicional | o | Definido |
| LOOP | `loop` | Inicio y cierre (`end loop`) del ciclo | o | Definido |
| EXIT | `exit` | Salida del ciclo (`exit when`) | o | Definido |
| WHEN | `when` | Condición de salida del ciclo | o | Definido |
| END | `end` | Cierre del ciclo (`end loop`) | o | Definido |
| SWITCH | `switch` | Estructura de selección | o | Definido |
| RETURN | `return` | Retorno de función | o | Definido |
| BREAK | `break` | Ruptura de estructura de control | o | Definido |
| MODULO | `mod` | Módulo (enteros) | g, h | Definido |
| POTENCIA | `pot` | Potencia (enteros, exponente positivo) | g, h | Definido |
| *(pendiente)* | ¿? | Tipo entero | c | Pendiente |
| *(pendiente)* | ¿? | Tipo flotante | c | Pendiente |
| *(pendiente)* | ¿? | Tipo booleano | c | Pendiente |
| *(pendiente)* | ¿? | Tipo caracter | c | Pendiente |
| *(pendiente)* | ¿? | Tipo cadena (string) | c | Pendiente |
| *(pendiente)* | ¿? | Casos del `switch` (¿`case`? ¿`default`?) | o | Pendiente |

## 2. Operadores

### Aritméticos

| Token | Lexema | Descripción | Ref. | Estado |
|---|---|---|---|---|
| SUMA | `+` | Suma binaria | h | Definido |
| RESTA | `-` | Resta binaria y negativo unario (solo sobre literales) | h, i | Definido |
| MULTIPLICACION | `*` | Multiplicación | h | Definido |
| DIVISION_DECIMAL | `/` | División decimal | h | Definido |
| DIVISION_ENTERA | `//` | División entera | h | Definido |
| SUMA_OPERANDO | `++` | Incremento unario, antes de la variable | i | Definido |
| RESTA_OPERANDO | `--` | Decremento unario, antes de la variable | i | Definido |

`mod` y `pot` también son operadores aritméticos, pero se reconocen como palabras reservadas (sección 1).

### Asignación

| Token | Lexema | Descripción | Ref. | Estado |
|---|---|---|---|---|
| ASIGNACION | `Ͱ` | Asignación | e.ii | Definido |

### Relacionales

Operandos siempre entre `ʃ ʅ`: `ʃ a ʅ op ʃ b ʅ`.

| Token | Lexema | Descripción | Ref. | Estado |
|---|---|---|---|---|
| MENOR | ¿? | Menor que | j | Pendiente |
| MENOR_IGUAL | ¿? | Menor o igual | j | Pendiente |
| MAYOR | ¿? | Mayor que | j | Pendiente |
| MAYOR_IGUAL | ¿? | Mayor o igual | j | Pendiente |
| IGUAL | ¿? | Igual (también booleano y char) | j | Pendiente |
| DIFERENTE | ¿? | Diferente (también booleano y char) | j | Pendiente |

### Lógicos

Operandos siempre entre `є э`: `є a э op є b э`.

| Token | Lexema | Descripción | Ref. | Estado |
|---|---|---|---|---|
| CONJUNCION | `λ` | Conjunción (AND) | k | Definido |
| DISYUNCION | `θ` | Disyunción (OR) | k | Definido |
| NEGACION | `Σ` | Negación (NOT) | k | Definido |

## 3. Delimitadores

| Token | Lexema | Descripción | Ref. | Estado |
|---|---|---|---|---|
| ABRIR_INTERROGACION | `¿` | Abre bloque de código y creación de arreglo con asignación | a, d | Definido |
| CERRAR_INTERROGACION | `?` | Cierra bloque de código y creación de arreglo con asignación | a, d | Definido |
| ABRIR_INDICE | `ʃ` | Abre índice de arreglo y operando relacional | d, j | Definido |
| CERRAR_INDICE | `ʅ` | Cierra índice de arreglo y operando relacional | d, j | Definido |
| ABRIR_PARENTESIS | `є` | "Paréntesis" de apertura: expresiones, operandos lógicos, parámetros | g, k, q | Definido |
| CERRAR_PARENTESIS | `э` | "Paréntesis" de cierre | g, k, q | Definido |
| FIN_LINEA | `»` | Fin de expresión / sentencia (comilla latina) | l | Definido |
| COMA | `,` | Separador de parámetros | q | Definido |

## 4. Literales

| Token | Ejemplo | Descripción | Ref. | Estado |
|---|---|---|---|---|
| L_ENTERO | ¿? | Literal entero | c, h | Pendiente |
| L_FLOTANTE | ¿? | Literal flotante | c, h | Pendiente |
| L_BOOLEANO | ¿? | Literal booleano (¿`true`/`false`?) | c | Pendiente |
| L_CHAR | ¿? | Literal caracter | c | Pendiente |
| L_STRING | ¿? | Literal cadena | c, p | Pendiente |

El negativo unario (`-`) solo se aplica a literales enteros y flotantes (inciso i). Falta decidir si el `-` forma parte del literal o se reconoce como RESTA y lo resuelve el parser.

## 5. Identificador

| Token | Ejemplo | Descripción | Ref. | Estado |
|---|---|---|---|---|
| ID | ¿? | Nombres de variables, arreglos y funciones | f, q | Pendiente (el Anexo I no define su forma) |

## 6. Comentarios (no generan token)

| Forma | Descripción | Ref. | Estado |
|---|---|---|---|
| `\|` hasta el fin de línea | Comentario de una línea | s | Definido |
| `¡` … `!` | Comentario de varias líneas | s | Definido |

## 7. Diferencias con el `Lexer.flex` actual

| Situación | Tokens | Acción |
|---|---|---|
| Faltan en el lexer | `coal`, `exit`, `when`, `end`, `switch`, `return`, `break`, `,`, relacionales, literales | Agregar (los relacionales y literales después de la respuesta del profesor) |
| En el lexer pero **no** en el Anexo I | `while` | Quitar: las estructuras de control son if-elif-else, loop y switch (inciso o). Riesgo de −10 pts |
| En el lexer, no confirmados | `int`, `bool`, `char`, `float`, `string`, `true`, `false` | Confirmar con el profesor; si no los aprueba, quitarlos |

## 8. Dudas para el profesor

1. Palabras reservadas de los tipos entero, flotante, booleano, char y string (solo se nombra `coal`).
2. Palabras del `switch` (¿`case`? ¿`default`?) y su separador.
3. Literales booleanos y sintaxis de los literales char y string.
4. Formato de los literales enteros y flotantes, y si el `-` forma parte del literal.
5. Lexemas de los operadores relacionales. `!` cierra el comentario multilínea, así que un `!=` chocaría.
6. Forma del identificador.
7. Si la declaración de un arreglo bidimensional lleva sus dimensiones entre `ʃ ʅ`.
