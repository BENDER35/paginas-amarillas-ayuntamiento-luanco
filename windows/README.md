# Windows — Páginas Amarillas del Ayuntamiento de Luanco

Versión Windows de este repo.

- Proyecto .NET (Windows): `windows_dotnet/PaginasAmarillasAyuntamientoLuanco.csproj`
- Lanzador/es en raíz: `buscar-luanco.cmd`, `buscar-luanco.ps1`

Uso:

```powershell
 powershell -ExecutionPolicy Bypass -File windows\paginas-amarillas-ayuntamiento-luanco.ps1 --list
 windows\paginas-amarillas-ayuntamiento-luanco.cmd
```

El lanzador detecta .exe publicado, proyecto .NET, lanzador PowerShell/CMD de la raíz, Python, Java o shell vía WSL (ver PLATAFORMAS.md).
