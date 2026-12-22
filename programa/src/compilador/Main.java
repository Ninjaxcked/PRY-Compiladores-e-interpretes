package compilador;

import java.nio.charset.StandardCharsets;
import java.io.*;
//import java.io.FileReader;
import java_cup.runtime.Symbol;

/**
 * Main - PLANTILLA MINIMA.
 * Entrada: ruta de un archivo fuente (args[0]).
 * Salida: imprime cada token encontrado (tipo, lexema, linea, columna).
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
        while ((s = lexer.next_token()).sym != sym.EOF) {
            System.out.println(sym.terminalNames[s.sym] + "\t" + s.value + "\t" + s.left + "\t" + s.right);
            contador++;
            System.out.println("Token " + contador + "\t" + sym.terminalNames[s.sym] + "\t" + s.value + "\t" + s.left + "\t" + s.right);
        }
        System.out.println("Total de tokens: " + contador);
    }
}
