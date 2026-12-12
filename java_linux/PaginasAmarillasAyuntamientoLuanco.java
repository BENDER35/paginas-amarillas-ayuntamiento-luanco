import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.text.Normalizer;
import java.util.*;

/**
 * Paginas Amarillas del Ayuntamiento de Luanco - version Linux / Java.
 * Sin dependencias externas (solo biblioteca estandar, Java 17+).
 *
 * Uso:
 *   java PaginasAmarillasAyuntamientoLuanco --help
 *   java PaginasAmarillasAyuntamientoLuanco --listar
 *   java PaginasAmarillasAyuntamientoLuanco --buscar policia
 *   java PaginasAmarillasAyuntamientoLuanco --persona "Jorge Suarez"
 *   java PaginasAmarillasAyuntamientoLuanco --categoria salud
 *   java PaginasAmarillasAyuntamientoLuanco --csv datos/contactos.csv --buscar museo
 * Sin argumentos entra en modo interactivo.
 */
public class PaginasAmarillasAyuntamientoLuanco {
    static final String VERSION = "1.0.0";
    static final String PROGRAMA = "Paginas Amarillas del Ayuntamiento de Luanco";

    static final class Contacto {
        final String id, nombre, tipo, categoria, persona, cargo, telefono, email,
                     direccion, web, horario, notas, fuente;
        Contacto(String[] c) {
            id = get(c,0); nombre = get(c,1); tipo = get(c,2); categoria = get(c,3);
            persona = get(c,4); cargo = get(c,5); telefono = get(c,6); email = get(c,7);
            direccion = get(c,8); web = get(c,9); horario = get(c,10); notas = get(c,11); fuente = get(c,12);
        }
        static String get(String[] c, int i) { return i < c.length ? c[i].trim() : ""; }
        String todo() {
            return norm(String.join(" ", id, nombre, tipo, categoria, persona, cargo,
                    telefono, email, direccion, web, horario, notas, fuente));
        }
        String ficha() {
            return "[" + id + "] " + nombre + "\n"
                 + "  Tipo: " + tipo + " | Categoria: " + categoria + "\n"
                 + "  Persona de referencia: " + personaSiHay() + (cargo.isBlank() ? "" : " (" + cargo + ")") + "\n"
                 + "  Telefono: " + telefonoSiHay() + "\n"
                 + "  Email: " + emailSiHay() + "\n"
                 + "  Direccion: " + direccionSiHay() + "\n"
                 + "  Web: " + webSiHay() + "\n"
                 + "  Horario: " + horarioSiHay() + "\n"
                 + "  Notas: " + notasSiHay() + "\n"
                 + "  Fuente: " + fuenteSiHay();
        }
        String resumen() {
            return "[" + id + "] " + nombre + "  |  " + categoria + "  |  Tel: " + telefonoSiHay()
                 + (email.isBlank() ? "" : "  |  " + email);
        }
        String personaSiHay() { return persona.isBlank() ? "-" : persona; }
        String telefonoSiHay() { return telefono.isBlank() ? "-" : telefono; }
        String emailSiHay() { return email.isBlank() ? "-" : email; }
        String direccionSiHay() { return direccion.isBlank() ? "-" : direccion; }
        String webSiHay() { return web.isBlank() ? "-" : web; }
        String horarioSiHay() { return horario.isBlank() ? "-" : horario; }
        String notasSiHay() { return notas.isBlank() ? "-" : notas; }
        String fuenteSiHay() { return fuente.isBlank() ? "-" : fuente; }
    }

    // Respaldo minimo si no se encuentra el CSV ni el recurso contactos.csv del jar.
    static final String EMBEBIDO =
        "id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente\n"
      + "1;Ayuntamiento de Gozon (centralita);Administracion;General;;Centralita municipal;985 88 35 08 / Fax 985 88 35 09;informacion@ayto-gozon.org;Plaza de la Villa s/n, 33440 Luanco (Gozon);https://www.ayto-gozon.org/contacto;Horario de oficina;Centralita;ayto-gozon.org/contacto consultado 2026-12-12\n"
      + "2;Alcaldia de Gozon;Administracion;Gobierno municipal;Jorge Suarez Garcia;Alcalde de Gozon;985 88 36 36;alcaldia@ayto-gozon.org;Plaza de la Villa s/n, 33440 Luanco (Gozon);https://www.ayto-gozon.org/psoe;Horario de oficina;;ayto-gozon.org/directorio-municipal consultado 2026-12-12\n"
      + "33;Policia Local de Luanco;Servicio esencial;Seguridad ciudadana;;Policia Local;985 88 21 00 / 649 19 18 36;policialocal@ayto-gozon.org;Calle La Teya 4, 33440 Luanco;https://www.ayto-gozon.org/seguridad-ciudadana;8:00 a 22:00;;ayto-gozon.org/seguridad-ciudadana consultado 2026-12-12\n";

    static String norm(String s) {
        if (s == null) return "";
        return Normalizer.normalize(s, Normalizer.Form.NFD)
                .replaceAll("\\p{InCombiningDiacriticalMarks}+", "")
                .toLowerCase(Locale.ROOT).trim().replaceAll("\\s+", " ");
    }

    static List<String[]> parseCsv(BufferedReader br) throws IOException {
        List<String[]> rows = new ArrayList<>();
        String line; boolean first = true;
        while ((line = br.readLine()) != null) {
            if (line.isBlank()) continue;
            if (first && line.startsWith("﻿id;")) line = line.substring(1);
            first = false;
            if (line.startsWith("id;nombre")) continue;
            List<String> cols = new ArrayList<>();
            StringBuilder cur = new StringBuilder(); boolean inQ = false;
            for (int i = 0; i < line.length(); i++) {
                char c = line.charAt(i);
                if (inQ) {
                    if (c == '"') {
                        if (i + 1 < line.length() && line.charAt(i + 1) == '"') { cur.append('"'); i++; }
                        else inQ = false;
                    } else cur.append(c);
                } else if (c == '"') inQ = true;
                else if (c == ';') { cols.add(cur.toString().trim()); cur.setLength(0); }
                else cur.append(c);
            }
            cols.add(cur.toString().trim());
            rows.add(cols.toArray(new String[0]));
        }
        return rows;
    }

    static List<Contacto> cargar(String explicito) throws IOException {
        List<Path> candidatas = new ArrayList<>();
        if (explicito != null && !explicito.isBlank()) candidatas.add(Path.of(explicito));
        String env = System.getenv("PAGINAS_LUANCO_CSV");
        if (env != null && !env.isBlank()) candidatas.add(Path.of(env));
        Path cwd = Path.of("").toAbsolutePath();
        candidatas.add(cwd.resolve("datos/contactos.csv"));
        candidatas.add(cwd.resolve("contactos.csv"));
        candidatas.add(cwd.resolve("datos_contactos.csv"));
        for (Path p = cwd; p != null; p = p.getParent()) {
            candidatas.add(p.resolve("datos/contactos.csv"));
            candidatas.add(p.resolve("contactos.csv"));
        }
        // Junto al jar/clase en ejecucion
        try {
            Path jar = Path.of(PaginasAmarillasAyuntamientoLuanco.class
                    .getProtectionDomain().getCodeSource().getLocation().toURI());
            Path dir = Files.isDirectory(jar) ? jar : jar.getParent();
            if (dir != null) {
                candidatas.add(dir.resolve("datos/contactos.csv"));
                candidatas.add(dir.resolve("contactos.csv"));
                candidatas.add(dir.resolve("../datos/contactos.csv").normalize());
                candidatas.add(dir.resolve("../../datos/contactos.csv").normalize());
            }
        } catch (Exception ignored) { }

        for (Path p : candidatas) {
            try {
                if (p != null && Files.isRegularFile(p)) {
                    try (BufferedReader br = Files.newBufferedReader(p, StandardCharsets.UTF_8)) {
                        return aContactos(parseCsv(br));
                    }
                }
            } catch (IOException ignored) { }
        }
        if (explicito != null && !explicito.isBlank()) {
            throw new IOException("No se encuentra el CSV indicado: " + explicito);
        }
        // Recurso dentro del jar (contactos.csv en la raiz)
        InputStream is = PaginasAmarillasAyuntamientoLuanco.class.getResourceAsStream("/contactos.csv");
        if (is != null) {
            try (BufferedReader br = new BufferedReader(new InputStreamReader(is, StandardCharsets.UTF_8))) {
                return aContactos(parseCsv(br));
            }
        }
        return aContactos(parseCsv(new BufferedReader(new StringReader(EMBEBIDO))));
    }

    static List<Contacto> aContactos(List<String[]> filas) {
        List<Contacto> out = new ArrayList<>();
        for (String[] f : filas) if (f.length >= 2 && !f[0].isBlank()) out.add(new Contacto(f));
        return out;
    }

    static List<Contacto> filtrar(List<Contacto> datos, String modo, String texto) {
        String q = norm(texto);
        List<Contacto> out = new ArrayList<>();
        if (q.isEmpty()) return out;
        String[] palabras = q.split(" ");
        for (Contacto c : datos) {
            String campo;
            switch (modo) {
                case "persona": campo = norm(c.persona + " " + c.cargo + " " + c.nombre); break;
                case "categoria": campo = norm(c.categoria); break;
                case "tipo": campo = norm(c.tipo); break;
                case "telefono": campo = norm(c.telefono); break;
                case "id": campo = norm(c.id); break;
                default: campo = c.todo();
            }
            boolean ok = true;
            if (modo.equals("id")) ok = q.equals(norm(c.id));
            else for (String p : palabras) if (!campo.contains(p)) { ok = false; break; }
            if (ok) out.add(c);
        }
        return out;
    }

    static void imprimir(List<Contacto> resultados) {
        for (Contacto c : resultados) System.out.println(c.ficha() + "\n");
    }

    static void ayuda() {
        System.out.println(PROGRAMA + " v" + VERSION + " (Java/Linux)\n"
            + "\nUso:\n"
            + "  java PaginasAmarillasAyuntamientoLuanco --buscar <texto>   Buscar en todos los campos\n"
            + "  java PaginasAmarillasAyuntamientoLuanco --persona <texto> Buscar por persona/cargo\n"
            + "  java PaginasAmarillasAyuntamientoLuanco --categoria <texto>\n"
            + "  java PaginasAmarillasAyuntamientoLuanco --tipo <texto>\n"
            + "  java PaginasAmarillasAyuntamientoLuanco --telefono <texto>\n"
            + "  java PaginasAmarillasAyuntamientoLuanco --id <numero>\n"
            + "  java PaginasAmarillasAyuntamientoLuanco --listar          Listar todo (resumen)\n"
            + "  java PaginasAmarillasAyuntamientoLuanco --categorias      Listar categorias y tipos\n"
            + "  java PaginasAmarillasAyuntamientoLuanco --csv <ruta>      CSV de datos (defecto: datos/contactos.csv)\n"
            + "  java PaginasAmarillasAyuntamientoLuanco --version\n"
            + "  java PaginasAmarillasAyuntamientoLuanco --help\n"
            + "Tambien vale un texto suelto:  ... policia   (equivale a --buscar policia)\n"
            + "Sin argumentos: menu interactivo. La busqueda ignora mayusculas y acentos.\n");
    }

    public static void main(String[] args) {
        String csv = null, modo = "buscar", texto = null;
        boolean faltaTexto = false;
        List<String> sueltos = new ArrayList<>();
        for (int i = 0; i < args.length; i++) {
            String a = args[i];
            switch (a) {
                case "--help": case "-h": case "help": case "ayuda": case "--ayuda":
                    ayuda(); return;
                case "--version": case "-v":
                    System.out.println(PROGRAMA + " v" + VERSION + " (Java)"); return;
                case "--listar": case "--list": case "-l": case "listar": modo = "listar"; break;
                case "--categorias": case "--listar-categorias": modo = "categorias"; break;
                case "--csv": case "--datos":
                    if (i + 1 >= args.length) { System.err.println("Falta la ruta tras --csv"); System.exit(2); }
                    csv = args[++i]; break;
                case "--buscar": case "--search": case "-b": case "buscar":
                    modo = "buscar";
                    if (i + 1 < args.length && !args[i + 1].startsWith("--")) texto = args[++i]; else faltaTexto = true; break;
                case "--persona": modo = "persona";
                    if (i + 1 < args.length && !args[i + 1].startsWith("--")) texto = args[++i]; else faltaTexto = true; break;
                case "--categoria": modo = "categoria";
                    if (i + 1 < args.length && !args[i + 1].startsWith("--")) texto = args[++i]; else faltaTexto = true; break;
                case "--tipo": modo = "tipo";
                    if (i + 1 < args.length && !args[i + 1].startsWith("--")) texto = args[++i]; else faltaTexto = true; break;
                case "--telefono": case "--tel": modo = "telefono";
                    if (i + 1 < args.length && !args[i + 1].startsWith("--")) texto = args[++i]; else faltaTexto = true; break;
                case "--id": modo = "id";
                    if (i + 1 < args.length && !args[i + 1].startsWith("--")) texto = args[++i]; else faltaTexto = true; break;
                default:
                    if (a.startsWith("--csv=")) csv = a.substring(6);
                    else if (a.startsWith("--buscar=")) { modo = "buscar"; texto = a.substring(9); }
                    else if (a.startsWith("--persona=")) { modo = "persona"; texto = a.substring(10); }
                    else if (a.startsWith("--categoria=")) { modo = "categoria"; texto = a.substring(12); }
                    else sueltos.add(a);
            }
        }
        if (!sueltos.isEmpty()) {
            if (texto == null) texto = String.join(" ", sueltos);
            else texto = texto + " " + String.join(" ", sueltos);
            if (modo.equals("listar") || modo.equals("categorias")) modo = "buscar";
        }

        List<Contacto> datos;
        try {
            datos = cargar(csv);
        } catch (Exception e) {
            System.err.println("ERROR: " + e.getMessage());
            System.exit(2); return;
        }

        if (args.length == 0 || (texto == null && !faltaTexto && modo.equals("buscar"))) { interactivo(datos); return; }

        if (modo.equals("listar")) {
            System.out.println(PROGRAMA + " — " + datos.size() + " contactos\n");
            for (Contacto c : datos) System.out.println(c.resumen());
            return;
        }
        if (modo.equals("categorias")) {
            TreeMap<String,Integer> cat = new TreeMap<>(), tip = new TreeMap<>();
            for (Contacto c : datos) {
                cat.merge(c.categoria, 1, Integer::sum);
                tip.merge(c.tipo, 1, Integer::sum);
            }
            System.out.println("Categorias:");
            cat.forEach((k,v) -> System.out.println("  " + k + " (" + v + ")"));
            System.out.println("Tipos:");
            tip.forEach((k,v) -> System.out.println("  " + k + " (" + v + ")"));
            return;
        }
        if (texto == null || texto.isBlank()) {
            System.err.println("Falta el texto de busqueda. Prueba --help");
            System.exit(2); return;
        }
        List<Contacto> res = filtrar(datos, modo, texto);
        if (res.isEmpty()) {
            System.out.println("Sin resultados para: " + texto);
            System.exit(1); return;
        }
        System.out.println(PROGRAMA + " — " + res.size() + " resultado(s) para: " + texto + "\n");
        imprimir(res);
    }

    static void interactivo(List<Contacto> datos) {
        System.out.println(PROGRAMA + " v" + VERSION + " (" + datos.size() + " contactos)");
        System.out.println("Escribe la opcion y Enter. En 'buscar' y 'persona' escribe el texto a buscar.");
        @SuppressWarnings("resource")
        Scanner sc = new Scanner(System.in, StandardCharsets.UTF_8);
        while (true) {
            System.out.print("\n[1] Buscar  [2] Persona de referencia  [3] Listar todo  [4] Categorias  [5] Salir > ");
            System.out.flush();
            if (!sc.hasNextLine()) { System.out.println("\nFin de la entrada."); return; }
            String op = sc.nextLine().trim();
            if (op.isEmpty() || op.equals("5") || norm(op).equals("salir") || norm(op).equals("exit")) {
                System.out.println("Adios."); return;
            }
            if (op.equals("3") || norm(op).equals("listar")) {
                for (Contacto c : datos) System.out.println(c.resumen());
                continue;
            }
            if (op.equals("4") || norm(op).equals("categorias")) {
                TreeSet<String> cat = new TreeSet<>();
                for (Contacto c : datos) cat.add(c.categoria);
                cat.forEach(c -> System.out.println("  " + c));
                continue;
            }
            String modo = (op.equals("2") || norm(op).equals("persona")) ? "persona" : "buscar";
            System.out.print(modo.equals("persona") ? "Persona/cargo a buscar > " : "Texto a buscar > ");
            System.out.flush();
            if (!sc.hasNextLine()) return;
            String q = sc.nextLine().trim();
            List<Contacto> res = filtrar(datos, modo, q);
            if (res.isEmpty()) System.out.println("Sin resultados para: " + q);
            else { System.out.println(res.size() + " resultado(s) para: " + q + "\n"); imprimir(res); }
        }
    }
}
