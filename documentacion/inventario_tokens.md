# Inventario de tokens – Anexo I

Proyecto 1 – Análisis Léxico · Compiladores e Intérpretes · Verano 2026

Este inventario lista los terminales que el Anexo I define o exige. La columna **Ref.** indica el inciso del Anexo I de donde sale cada uno. La columna **Estado** usa:

- **Definido**: el Anexo I da el lexema exacto.
- **Estándar**: el Anexo I exige el token pero no da su lexema. El profesor indicó: *"Usar los símbolos y palabras reservadas standard cuando no se indica"*, así que se usa el lexema estándar.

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
| CASE | `case` | Caso del `switch` | o | Estándar |
| DEFAULT | `default` | Caso por defecto del `switch` | o | Estándar |
| INT | `int` | Tipo entero | c | Estándar |
| FLOAT | `float` | Tipo flotante | c | Estándar |
| BOOL | `bool` | Tipo booleano | c | Estándar |
| CHAR | `char` | Tipo caracter | c | Estándar |
| STRING | `string` | Tipo cadena | c | Estándar |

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
| MENOR | `<` | Menor que | j | Estándar |
| MENOR_IGUAL | `<=` | Menor o igual | j | Estándar |
| MAYOR | `>` | Mayor que | j | Estándar |
| MAYOR_IGUAL | `>=` | Mayor o igual | j | Estándar |
| IGUAL | `==` | Igual (también booleano y char) | j | Estándar |
| DIFERENTE | `!=` | Diferente (también booleano y char) | j | Estándar |

`!=` no choca con el fin de comentario `!`, porque ese solo se reconoce dentro del estado de comentario de bloque. Consecuencia: dentro de un comentario `¡ … !`, el primer `!` lo cierra (por ejemplo, un `!=` escrito dentro del comentario).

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
| DOS_PUNTOS | `:` | Separa cada `case`/`default` de su bloque | o | Estándar |

## 4. Literales

| Token | Ejemplo | Descripción | Ref. | Estado |
|---|---|---|---|---|
| L_ENTERO | `0`, `42` | Literal entero: `0\|[1-9][0-9]*` (sin ceros a la izquierda) | c, h | Estándar |
| L_FLOTANTE | `0.0`, `3.14` | Literal flotante: dígitos a ambos lados del punto, sin ceros finales (salvo `0.0`) | c, h | Estándar |
| L_BOOLEANO | `true`, `false` | Literal booleano | c | Estándar |
| L_CHAR | `'a'`, `'\n'` | Un caracter entre comillas simples | c | Estándar |
| L_STRING | `"hola"` | Cadena entre comillas dobles, en una sola línea | c, p | Estándar |

Escapes permitidos en char y string: `\n`, `\t`, `\r`, `\0`, `\\`, `\'`, `\"`.

El negativo unario (`-`) solo se aplica a literales enteros y flotantes (inciso i). Se reconoce como RESTA y lo resuelve el parser, como en los lenguajes estándar.

## 5. Identificador

| Token | Ejemplo | Descripción | Ref. | Estado |
|---|---|---|---|---|
| ID | `x`, `suma_1` | Letra o `_`, seguido de letras, dígitos o `_`: `[a-zA-Z_][a-zA-Z0-9_]*` | f, q | Estándar |

## 6. Comentarios (no generan token)

| Forma | Descripción | Ref. | Estado |
|---|---|---|---|
| `\|` hasta el fin de línea | Comentario de una línea | s | Definido |
| `¡` … `!` | Comentario de varias líneas | s | Definido |

## 7. Errores léxicos

Todos se reportan con línea y columna. En todos los casos el análisis sigue en la línea siguiente, salvo el comentario sin cerrar, que llega hasta el fin del archivo.

| Error | Ejemplo | Posición reportada | Recuperación |
|---|---|---|---|
| Caracter no reconocido | `@`, `#`, `=` solo | El caracter | Modo pánico |
| Literal char mal formado o sin cerrar | `'ab'`, `''`, `'b` | La comilla de apertura | Modo pánico |
| Secuencia de escape inválida en string | `"a\q"` | La `\` | Modo pánico |
| Literal string sin cerrar (llega al fin de línea) | `"hola` | La comilla de apertura | Sigue en la línea siguiente |
| Literal string sin cerrar (llega al fin del archivo) | `"hola` en la última línea | La comilla de apertura | Termina el análisis |
| Comentario de bloque sin cerrar | `¡ ...` hasta el fin del archivo | El `¡` | Termina el análisis |

**Modo pánico:** se descarta el resto de la línea y el análisis sigue en la siguiente.

Los escapes válidos dentro de char y string son `\n`, `\t`, `\r`, `\0`, `\\`, `\'` y `\"`.

## 8. Respuesta del profesor

Ante las dudas sobre lo que el Anexo I no define (tipos, `switch`, literales, relacionales, identificador), el profesor indicó: *"Usar los símbolos y palabras reservadas standard cuando no se indica"*. Los tokens marcados como **Estándar** salen de esa indicación.

La forma de declarar arreglos bidimensionales (si las dimensiones van entre `ʃ ʅ`) no afecta al análisis léxico: se resuelve en la gramática de la siguiente fase.
