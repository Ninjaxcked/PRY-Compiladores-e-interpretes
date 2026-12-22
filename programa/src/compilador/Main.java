package compilador;

import java.nio.charset.StandardCharsets;
import java.io.*;
//import java.io.FileReader;
import java_cup.runtime.Symbol;

/**
 * Main - PLANTILLA MINIMA.
 * Entrada: ruta de un archivo fuente (args[0]).
 * Salida: imprime cada token numerado (tipo, lexema, linea, columna) y el total.
 */
public class Main {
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

