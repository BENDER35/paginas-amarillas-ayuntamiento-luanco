using System.Globalization;
using System.Reflection;
using System.Text;

// Paginas Amarillas del Ayuntamiento de Luanco — version Windows / .NET.
// Sin dependencias externas (solo la biblioteca estandar, .NET 10).
// Uso: PaginasAmarillasAyuntamientoLuanco.exe --buscar policia
//      PaginasAmarillasAyuntamientoLuanco.exe --persona "Jorge Suarez"
//      PaginasAmarillasAyuntamientoLuanco.exe --listar
// Sin argumentos entra en modo interactivo.

const string VERSION = "1.0.0";
const string PROGRAMA = "Paginas Amarillas del Ayuntamiento de Luanco";
const string Embebido =
    "id;nombre;tipo;categoria;persona_referencia;cargo;telefono;email;direccion;web;horario;notas;fuente\n" +
    "1;Ayuntamiento de Gozon (centralita);Administracion;General;;Centralita municipal;985 88 35 08 / Fax 985 88 35 09;informacion@ayto-gozon.org;Plaza de la Villa s/n, 33440 Luanco (Gozon);https://www.ayto-gozon.org/contacto;Horario de oficina;Centralita;ayto-gozon.org/contacto consultado 2026-12-12\n" +
    "2;Alcaldia de Gozon;Administracion;Gobierno municipal;Jorge Suarez Garcia;Alcalde de Gozon;985 88 36 36;alcaldia@ayto-gozon.org;Plaza de la Villa s/n, 33440 Luanco (Gozon);https://www.ayto-gozon.org/psoe;Horario de oficina;;ayto-gozon.org/directorio-municipal consultado 2026-12-12\n" +
    "33;Policia Local de Luanco;Servicio esencial;Seguridad ciudadana;;Policia Local;985 88 21 00 / 649 19 18 36;policialocal@ayto-gozon.org;Calle La Teya 4, 33440 Luanco;https://www.ayto-gozon.org/seguridad-ciudadana;8:00 a 22:00;;ayto-gozon.org/seguridad-ciudadana consultado 2026-12-12\n";

string? csv = null;
string modo = "buscar";
string? texto = null;
bool faltaTexto = false;
var sueltos = new List<string>();

for (int i = 0; i < args.Length; i++)
{
    string a = args[i];
    switch (a)
    {
        case "--help":
        case "-h":
        case "help":
        case "ayuda":
        case "--ayuda":
            Ayuda(); return 0;
        case "--version":
        case "-v":
            Console.WriteLine($"{PROGRAMA} v{VERSION} (.NET)"); return 0;
        case "--listar":
        case "--list":
        case "-l":
        case "listar":
            modo = "listar"; break;
        case "--categorias":
        case "--listar-categorias":
            modo = "categorias"; break;
        case "--csv":
        case "--datos":
            if (i + 1 >= args.Length) { Console.Error.WriteLine("Falta la ruta tras --csv"); return 2; }
            csv = args[++i]; break;
        case "--buscar":
        case "--search":
        case "-b":
        case "buscar":
            modo = "buscar";
            if (i + 1 < args.Length && !args[i + 1].StartsWith("--")) texto = args[++i]; else faltaTexto = true; break;
        case "--persona":
            modo = "persona";
            if (i + 1 < args.Length && !args[i + 1].StartsWith("--")) texto = args[++i]; else faltaTexto = true; break;
        case "--categoria":
            modo = "categoria";
            if (i + 1 < args.Length && !args[i + 1].StartsWith("--")) texto = args[++i]; else faltaTexto = true; break;
        case "--tipo":
            modo = "tipo";
            if (i + 1 < args.Length && !args[i + 1].StartsWith("--")) texto = args[++i]; else faltaTexto = true; break;
        case "--telefono":
        case "--tel":
            modo = "telefono";
            if (i + 1 < args.Length && !args[i + 1].StartsWith("--")) texto = args[++i]; else faltaTexto = true; break;
        case "--id":
            modo = "id";
            if (i + 1 < args.Length && !args[i + 1].StartsWith("--")) texto = args[++i]; else faltaTexto = true; break;
        default:
            if (a.StartsWith("--csv=")) csv = a["--csv=".Length..];
            else if (a.StartsWith("--buscar=")) { modo = "buscar"; texto = a["--buscar=".Length..]; }
            else if (a.StartsWith("--persona=")) { modo = "persona"; texto = a["--persona=".Length..]; }
            else if (a.StartsWith("--categoria=")) { modo = "categoria"; texto = a["--categoria=".Length..]; }
            else sueltos.Add(a);
            break;
    }
}
if (sueltos.Count > 0)
{
    texto = texto == null ? string.Join(" ", sueltos) : texto + " " + string.Join(" ", sueltos);
    if (modo is "listar" or "categorias") modo = "buscar";
}

List<Contacto> datos;
try { datos = Cargar(csv); }
catch (Exception e) { Console.Error.WriteLine($"ERROR: {e.Message}"); return 2; }

if (args.Length == 0 || (texto == null && !faltaTexto && modo == "buscar")) { Interactivo(datos); return 0; }

if (modo == "listar")
{
    Console.WriteLine($"{PROGRAMA} — {datos.Count} contactos\n");
    foreach (var c in datos) Console.WriteLine(c.Resumen());
    return 0;
}
if (modo == "categorias")
{
    Console.WriteLine("Categorias:");
    foreach (var g in datos.GroupBy(c => c.Categoria).OrderBy(g => g.Key))
        Console.WriteLine($"  {g.Key} ({g.Count()})");
    Console.WriteLine("Tipos:");
    foreach (var g in datos.GroupBy(c => c.Tipo).OrderBy(g => g.Key))
        Console.WriteLine($"  {g.Key} ({g.Count()})");
    return 0;
}
if (string.IsNullOrWhiteSpace(texto))
{
    Console.Error.WriteLine("Falta el texto de busqueda. Prueba --help");
    return 2;
}
var res = Filtrar(datos, modo, texto);
if (res.Count == 0)
{
    Console.WriteLine($"Sin resultados para: {texto}");
    return 1;
}
Console.WriteLine($"{PROGRAMA} — {res.Count} resultado(s) para: {texto}\n");
foreach (var c in res) Console.WriteLine(c.Ficha() + "\n");
return 0;

// ---------- funciones locales ----------
static void Ayuda()
{
    Console.WriteLine($@"{PROGRAMA} v{VERSION} (Windows/.NET)

Uso:
  PaginasAmarillasAyuntamientoLuanco.exe --buscar <texto>   Buscar en todos los campos
  PaginasAmarillasAyuntamientoLuanco.exe --persona <texto> Buscar por persona/cargo
  PaginasAmarillasAyuntamientoLuanco.exe --categoria <texto>
  PaginasAmarillasAyuntamientoLuanco.exe --tipo <texto>
  PaginasAmarillasAyuntamientoLuanco.exe --telefono <texto>
  PaginasAmarillasAyuntamientoLuanco.exe --id <numero>
  PaginasAmarillasAyuntamientoLuanco.exe --listar          Listar todo (resumen)
  PaginasAmarillasAyuntamientoLuanco.exe --categorias      Listar categorias y tipos
  PaginasAmarillasAyuntamientoLuanco.exe --csv <ruta>      CSV de datos (defecto: datos\contactos.csv)
  PaginasAmarillasAyuntamientoLuanco.exe --version
  PaginasAmarillasAyuntamientoLuanco.exe --help
Tambien vale un texto suelto:  ... policia   (equivale a --buscar policia)
Sin argumentos: menu interactivo. La busqueda ignora mayusculas y acentos.
");
}

static string Norm(string? s)
{
    if (string.IsNullOrEmpty(s)) return "";
    var t = s.Normalize(NormalizationForm.FormD);
    var sb = new StringBuilder();
    foreach (var ch in t)
        if (CharUnicodeInfo.GetUnicodeCategory(ch) != UnicodeCategory.NonSpacingMark)
            sb.Append(ch);
    return string.Join(" ", sb.ToString().ToLowerInvariant().Trim().Split((char[]?)null, StringSplitOptions.RemoveEmptyEntries));
}

static List<Contacto> Filtrar(List<Contacto> datos, string modo, string texto)
{
    string q = Norm(texto);
    var palabras = q.Split(' ', StringSplitOptions.RemoveEmptyEntries);
    var salida = new List<Contacto>();
    foreach (var c in datos)
    {
        string campo = modo switch
        {
            "persona" => Norm($"{c.Persona} {c.Cargo} {c.Nombre}"),
            "categoria" => Norm(c.Categoria),
            "tipo" => Norm(c.Tipo),
            "telefono" => Norm(c.Telefono),
            "id" => Norm(c.Id),
            _ => c.Todo(),
        };
        bool ok = modo == "id" ? q == Norm(c.Id) : palabras.All(p => campo.Contains(p));
        if (ok) salida.Add(c);
    }
    return salida;
}

static List<Contacto> Cargar(string? explicito)
{
    var candidatas = new List<string>();
    if (!string.IsNullOrWhiteSpace(explicito)) candidatas.Add(explicito);
    var env = Environment.GetEnvironmentVariable("PAGINAS_LUANCO_CSV");
    if (!string.IsNullOrWhiteSpace(env)) candidatas.Add(env);

    string cwd = Directory.GetCurrentDirectory();
    candidatas.Add(Path.Combine(cwd, "datos", "contactos.csv"));
    candidatas.Add(Path.Combine(cwd, "contactos.csv"));
    candidatas.Add(Path.Combine(cwd, "datos_contactos.csv"));
    var dir = new DirectoryInfo(cwd);
    while (dir != null)
    {
        candidatas.Add(Path.Combine(dir.FullName, "datos", "contactos.csv"));
        candidatas.Add(Path.Combine(dir.FullName, "contactos.csv"));
        dir = dir.Parent;
    }
    string? exeDir = AppContext.BaseDirectory;
    if (string.IsNullOrEmpty(exeDir)) exeDir = Path.GetDirectoryName(Assembly.GetExecutingAssembly().Location);
    if (!string.IsNullOrEmpty(exeDir))
    {
        candidatas.Add(Path.Combine(exeDir, "datos", "contactos.csv"));
        candidatas.Add(Path.Combine(exeDir, "contactos.csv"));
        candidatas.Add(Path.GetFullPath(Path.Combine(exeDir, "..", "datos", "contactos.csv")));
        candidatas.Add(Path.GetFullPath(Path.Combine(exeDir, "..", "..", "datos", "contactos.csv")));
    }

    foreach (var p in candidatas)
    {
        try
        {
            if (!string.IsNullOrEmpty(p) && File.Exists(p))
                return AContactos(ParseCsv(File.ReadAllText(p, Encoding.UTF8)));
        }
        catch { /* probar la siguiente ruta */ }
    }
    if (!string.IsNullOrWhiteSpace(explicito))
        throw new IOException($"No se encuentra el CSV indicado: {explicito}");

    // Recurso incrustado en el ejecutable
    using var stream = Assembly.GetExecutingAssembly().GetManifestResourceStream("contactos.csv");
    if (stream != null)
    {
        using var reader = new StreamReader(stream, Encoding.UTF8);
        return AContactos(ParseCsv(reader.ReadToEnd()));
    }
    return AContactos(ParseCsv(Embebido));
}

static List<Contacto> AContactos(List<string[]> filas)
{
    var salida = new List<Contacto>();
    foreach (var f in filas)
        if (f.Length >= 2 && !string.IsNullOrWhiteSpace(f[0])) salida.Add(new Contacto(f));
    return salida;
}

static List<string[]> ParseCsv(string contenido)
{
    var filas = new List<string[]>();
    foreach (var raw in contenido.Replace("\r\n", "\n").Split('\n'))
    {
        var line = raw.TrimEnd('\r');
        if (string.IsNullOrWhiteSpace(line)) continue;
        var cols = new List<string>();
        var cur = new StringBuilder();
        bool inQ = false;
        for (int i = 0; i < line.Length; i++)
        {
            char c = line[i];
            if (inQ)
            {
                if (c == '"')
                {
                    if (i + 1 < line.Length && line[i + 1] == '"') { cur.Append('"'); i++; }
                    else inQ = false;
                }
                else cur.Append(c);
            }
            else if (c == '"') inQ = true;
            else if (c == ';') { cols.Add(cur.ToString().Trim()); cur.Clear(); }
            else cur.Append(c);
        }
        cols.Add(cur.ToString().Trim());
        if (cols.Count > 0 && cols[0] == "id" && cols[1] == "nombre") continue; // cabecera
        filas.Add(cols.ToArray());
    }
    return filas;
}

static void Interactivo(List<Contacto> datos)
{
    Console.WriteLine($"{PROGRAMA} v{VERSION} ({datos.Count} contactos)");
    Console.WriteLine("Escribe la opcion y Enter. En 'buscar' y 'persona' escribe el texto a buscar.");
    while (true)
    {
        Console.Write("\n[1] Buscar  [2] Persona de referencia  [3] Listar todo  [4] Categorias  [5] Salir > ");
        var op = Console.ReadLine();
        if (op == null) { Console.WriteLine("\nFin de la entrada."); return; }
        op = op.Trim();
        if (op.Length == 0 || op == "5" || Norm(op) is "salir" or "exit")
        {
            Console.WriteLine("Adios."); return;
        }
        if (op == "3" || Norm(op) == "listar")
        {
            foreach (var c in datos) Console.WriteLine(c.Resumen());
            continue;
        }
        if (op == "4" || Norm(op) == "categorias")
        {
            foreach (var cat in datos.Select(c => c.Categoria).Distinct().OrderBy(x => x))
                Console.WriteLine($"  {cat}");
            continue;
        }
        string modo = (op == "2" || Norm(op) == "persona") ? "persona" : "buscar";
        Console.Write(modo == "persona" ? "Persona/cargo a buscar > " : "Texto a buscar > ");
        var q = Console.ReadLine();
        if (q == null) return;
        var res = Filtrar(datos, modo, q.Trim());
        if (res.Count == 0) Console.WriteLine($"Sin resultados para: {q.Trim()}");
        else
        {
            Console.WriteLine($"{res.Count} resultado(s) para: {q.Trim()}\n");
            foreach (var c in res) Console.WriteLine(c.Ficha() + "\n");
        }
    }
}

sealed class Contacto
{
    public string Id { get; } public string Nombre { get; } public string Tipo { get; }
    public string Categoria { get; } public string Persona { get; } public string Cargo { get; }
    public string Telefono { get; } public string Email { get; } public string Direccion { get; }
    public string Web { get; } public string Horario { get; } public string Notas { get; } public string Fuente { get; }

    public Contacto(string[] c)
    {
        string G(int i) => i < c.Length ? c[i].Trim() : "";
        Id = G(0); Nombre = G(1); Tipo = G(2); Categoria = G(3); Persona = G(4); Cargo = G(5);
        Telefono = G(6); Email = G(7); Direccion = G(8); Web = G(9); Horario = G(10); Notas = G(11); Fuente = G(12);
    }
    static string S(string s) => string.IsNullOrWhiteSpace(s) ? "-" : s;
    static string NormText(string? s)
    {
        if (string.IsNullOrEmpty(s)) return "";
        var t = s.Normalize(NormalizationForm.FormD);
        var sb = new StringBuilder();
        foreach (var ch in t)
            if (CharUnicodeInfo.GetUnicodeCategory(ch) != UnicodeCategory.NonSpacingMark)
                sb.Append(ch);
        return string.Join(" ", sb.ToString().ToLowerInvariant().Trim().Split((char[]?)null, StringSplitOptions.RemoveEmptyEntries));
    }
    public string Todo() => NormText($"{Id} {Nombre} {Tipo} {Categoria} {Persona} {Cargo} {Telefono} {Email} {Direccion} {Web} {Horario} {Notas} {Fuente}");
    public string Ficha() =>
        $"[{Id}] {Nombre}\n" +
        $"  Tipo: {Tipo} | Categoria: {Categoria}\n" +
        $"  Persona de referencia: {S(Persona)}{(string.IsNullOrWhiteSpace(Cargo) ? "" : $" ({Cargo})")}\n" +
        $"  Telefono: {S(Telefono)}\n" +
        $"  Email: {S(Email)}\n" +
        $"  Direccion: {S(Direccion)}\n" +
        $"  Web: {S(Web)}\n" +
        $"  Horario: {S(Horario)}\n" +
        $"  Notas: {S(Notas)}\n" +
        $"  Fuente: {S(Fuente)}";
    public string Resumen() => $"[{Id}] {Nombre}  |  {Categoria}  |  Tel: {S(Telefono)}{(string.IsNullOrWhiteSpace(Email) ? "" : $"  |  {Email}")}";
}

