package compilador;

import java.io.FileReader;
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
        Lexer lexer = new Lexer(new FileReader(args[0]));
        Symbol s;
        int contador = 0;
        while ((s = lexer.next_token()).sym != sym.EOF) {
            contador++;
            System.out.println("Token " + contador + "\t" + sym.terminalNames[s.sym] + "\t" + s.value + "\t" + s.left + "\t" + s.right);
        }
        System.out.println("Total de tokens: " + contador);
    }
}
