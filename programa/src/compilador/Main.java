package compilador;

import java.nio.charset.StandardCharsets;
import java.io.*;
import java_cup.runtime.Symbol;

/**
 * Main - Clase principal del programa que ejecuta el analizador.
 * <p>
 * Recibe como entrada una ruta de un archivo fuente (args[0]) 
 * ingresado por el usuario. Procesa el contenido con el lexer e imprime
 * los mismos en el terminal, indicando el tipo, lexema, fila y columna.
 * <p>
 * Los tokens se guardan en un archivo llamado "tokens.txt", los 
 * errores en un archivo llamado "errores.txt", ambos ubicados en 
 * la carpeta pruebas.
 */
public class Main {
    /**
     * ejecuta el analizador lexico sobre un archivo indicado por
     * el usuario en la terminal. Si el usuario no indica ninguna ruta
     * muestra un mensaje con la forma correcta de ejecutar el programa.
     * @params args - ruta de un archivo fuente (args[0]).
     * @throws Exception si ocurre un error durante la ejecucion 
     * del analizador.
     */

    public static void main(String[] args) throws Exception {
        if (args.length < 1) {
            System.out.println("Uso: java compilador.Main <archivo_fuente>");
            return;
        }
        Reader read = new InputStreamReader(new FileInputStream(args[0]), StandardCharsets.UTF_8);
        Lexer lexer = new Lexer(read);
        Symbol s;
        
        int contador = 0;
        try (FileWriter file = new FileWriter("pruebas/tokens.txt", true)) {
            while ((s = lexer.next_token()).sym != sym.EOF) {
                file.write(sym.terminalNames[s.sym] + "\t" + s.value + "\t" + s.left + "\t" + s.right + "\n");
                contador++;
                System.out.println("Token " + contador + "\t" + sym.terminalNames[s.sym] + "\t" + s.value + "\t" + s.left + "\t" + s.right);
            }
        } catch (IOException error) { 
            error.printStackTrace();
        }
        try (FileWriter errors = new FileWriter("pruebas/errores.txt", true)) {
            for(String error : lexer.getErrores())
                errors.write(error + "\n");
        } catch (IOException error) {
            error.printStackTrace();
        }
        System.out.println("Total de tokens: " + contador);
    }
}

