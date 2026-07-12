<div align="center">

# 🧹 desktop-organizer

### *Revisa cada movimiento antes de mover nada.*

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](../../LICENSE)
[![PowerShell 5.1+](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE?logo=powershell&logoColor=white)](../../skills/desktop-organizer/scripts/desktop-organizer.ps1)
[![Windows](https://img.shields.io/badge/Windows-ready-0078D4?logo=windows&logoColor=white)](../../skills/desktop-organizer/scripts/desktop-organizer.ps1)
[![AgentSkills](https://img.shields.io/badge/AgentSkills-compatible-22C55E)](https://agentskills.io)
[![Stars](https://img.shields.io/github/stars/okht/desktop-organizer?style=social)](https://github.com/okht/desktop-organizer/stargazers)

[![Codex Skill](https://img.shields.io/badge/Codex-Skill-111111)](../../skills/desktop-organizer)
[![Dry-run First](https://img.shields.io/badge/Dry--run-first-2563EB)](#-seguridad-por-diseño)
[![No Deletes](https://img.shields.io/badge/Deletes-never-16A34A)](#-seguridad-por-diseño)
[![Conflict Safe](https://img.shields.io/badge/Conflicts-stop%20before%20moves-F59E0B)](#-seguridad-por-diseño)

<br>

<table>
<tr><td align="left">

🗂️ &nbsp;¿Los documentos, las capturas de pantalla, los instaladores, los archivos comprimidos y los proyectos de código se han apoderado de tu Escritorio?<br>
👀 &nbsp;¿Quieres un espacio de trabajo ordenado y revisar antes cada movimiento propuesto?<br>
🛡️ &nbsp;¿Necesitas una automatización que trate con cuidado los archivos dudosos, los accesos directos y los conflictos?

</td></tr>
</table>

### ✨ desktop-organizer convierte el desorden en un plan que puedes revisar.

**Carpeta → plan de simulación → tu aprobación → movimientos seguros → verificación**

<br>

[✨ Aspectos destacados](#-aspectos-destacados) · [⚡ Instalación](#-instalación) · [🚀 Uso](#-uso) · [🎬 Demostración](#-demostración) · [🛡 Seguridad](#-seguridad-por-diseño) · [🧭 Clasificación](#-cómo-funciona-la-clasificación) · [📂 Estructura](#-estructura-del-proyecto)

[**English**](../../README.md) · [**中文**](README_ZH.md) · [**Español**](README_ES.md) · [**Deutsch**](README_DE.md) · [**日本語**](README_JA.md) · [**Русский**](README_RU.md) · [**Português**](README_PT.md) · [**한국어**](README_KO.md)

</div>

---

## ✨ Aspectos destacados

Desktop Organizer es una skill de Codex que protege tu privacidad al organizar el nivel superior del Escritorio de Windows o de otra carpeta local.

| Etapa | Qué ocurre | Qué permanece bajo tu control |
|-------|------------|--------------------------------|
| 🔎 **Inspeccionar** | Lee los elementos del nivel superior y marcadores ligeros de proyectos | No realiza cambios en el sistema de archivos |
| 🧭 **Clasificar** | Propone seis destinos basados en su finalidad | Los elementos dudosos van a la bandeja de revisión |
| 👀 **Previsualizar** | Muestra un plan de simulación completo | No mueve ningún elemento |
| ✅ **Aprobar** | Espera una confirmación explícita | Requiere `-Execute` |
| 📦 **Mover** | Mueve únicamente elementos sin conflictos | No elimina ni sobrescribe elementos |
| 🔍 **Verificar** | Informa de los elementos movidos, omitidos y fallidos | Los elementos bloqueados permanecen en su ubicación |

> **Bucle principal:** Inspeccionar → Planificar → Aprobar → Ejecutar → Verificar

---

## ⚡ Instalación

Dale esta instrucción a tu agente:

> Instala la skill desktop-organizer: `https://github.com/okht/desktop-organizer/tree/main/skills/desktop-organizer`

El agente puede colocar la skill en el directorio activo de skills de Codex. Inicia un nuevo turno de Codex después de instalarla y ejecuta `$desktop-organizer`.

<details>
<summary><b>🛠️ ¿Prefieres instalarla por tu cuenta? Abre los pasos de PowerShell</b></summary>

<br>

```powershell
git clone https://github.com/okht/desktop-organizer "$env:TEMP\desktop-organizer"

$source = Join-Path $env:TEMP 'desktop-organizer\skills\desktop-organizer'
$target = Join-Path $env:USERPROFILE '.codex\skills\desktop-organizer'

if (Test-Path -LiteralPath $target) {
  throw "Skill already exists at $target"
}

New-Item -ItemType Directory -Path (Split-Path $target) -Force | Out-Null
Copy-Item -LiteralPath $source -Destination $target -Recurse
```

Ubicación de instalación:

```text
%USERPROFILE%\.codex\skills\desktop-organizer
```

</details>

---

## 🚀 Uso

Para tu Escritorio:

> Usa `$desktop-organizer` para analizar mi Escritorio, mostrar un plan de organización seguro en modo de simulación y esperar mi confirmación antes de mover cualquier elemento.

Para otra carpeta:

> Usa `$desktop-organizer` en `C:\path\to\folder`. Muestra primero el plan de simulación completo y espera mi aprobación.

La conversación prevista es breve:

| Paso | Tú o el agente |
|------|----------------|
| 1 | El agente inspecciona la carpeta seleccionada |
| 2 | La skill muestra la cantidad de elementos por categoría y la distribución propuesta |
| 3 | Apruebas el plan o modificas la taxonomía |
| 4 | El agente vuelve a ejecutar el script con `-Execute` |
| 5 | El agente verifica el estado final de la carpeta |

<details>
<summary><b>⌨️ Ejecutar directamente el script incluido</b></summary>

<br>

```powershell
$script = Join-Path $env:USERPROFILE '.codex\skills\desktop-organizer\scripts\desktop-organizer.ps1'

# Dry-run: inspect and print the plan
powershell -ExecutionPolicy Bypass -File $script -DesktopPath ([Environment]::GetFolderPath('Desktop'))

# Execute: use only after approving the dry-run
powershell -ExecutionPolicy Bypass -File $script -DesktopPath ([Environment]::GetFolderPath('Desktop')) -Execute
```

</details>

---

## 🎬 Demostración

Partiendo de una carpeta con estos elementos:

| Elemento | Señal | Destino propuesto |
|----------|-------|-------------------|
| `product-research.pdf` | Palabra clave de trabajo | `01_Work_Career` |
| `course-notes.docx` | Palabra clave de aprendizaje | `02_Learning_Projects` |
| `screenshot.png` | Extensión multimedia | `03_Media_Assets` |
| `installer.exe` | Extensión de instalador | `04_Archives_Installers` |
| `sample-app/` con `package.json` | Marcador de código | `05_Code_Projects` |
| `meeting-notes.pdf` | Documento dudoso | `00_Inbox_Review` |
| `project-shortcut.lnk` | Acceso directo | Permanece intacto |

La primera ejecución se mantiene en modo de solo lectura:

```text
Mode: DRY-RUN
Move candidate count: 6

No files were moved. Re-run with -Execute only after user confirmation.
```

---

## 🛡 Seguridad por diseño

| Medida de protección | Comportamiento |
|----------------------|----------------|
| 👀 **Simulación primero** | El modo predeterminado solo muestra un plan |
| ✅ **Aprobación explícita** | Para mover elementos se necesita una ejecución independiente con `-Execute` |
| 🗑️ **Sin eliminación** | El script incluido no contiene operaciones de eliminación |
| 🚫 **Sin sobrescritura** | Cualquier conflicto en el destino detiene la ejecución antes de iniciar los movimientos |
| 🔗 **Protección de accesos directos** | `.lnk`, `.url` y `desktop.ini` permanecen intactos |
| 📥 **Destino alternativo seguro** | Los elementos desconocidos van a `00_Inbox_Review` |
| 📍 **Límite en la raíz** | Los destinos generados deben permanecer dentro de la carpeta seleccionada |
| 🔒 **Gestión de elementos bloqueados** | Se informa de los fallos; los elementos bloqueados permanecen en su ubicación |

La skill pública contiene únicamente reglas genéricas: no incluye nombres de usuario, nombres de archivos privados, nombres de proyectos, credenciales ni rutas absolutas específicas de una máquina. El script de PowerShell incluido realiza operaciones en el sistema de archivos local y no hace solicitudes de red.

---

## 🧭 Cómo funciona la clasificación

El script comprueba señales reutilizables en este orden:

1. **Marcadores de proyecto** como `.git`, `package.json`, `pyproject.toml`, `Cargo.toml` y archivos de solución.
2. **Palabras clave genéricas** para trabajo, aprendizaje, contenido multimedia, archivos comprimidos y código.
3. **Extensiones de archivo** para contenido multimedia, archivos comprimidos, instaladores, documentos y código fuente.
4. **Destino alternativo en la bandeja de revisión** para cualquier elemento dudoso.

| Carpeta predeterminada | Contenido habitual | Parámetro de sustitución |
|------------------------|-------------------|--------------------------|
| `00_Inbox_Review` | Archivos y carpetas dudosos | `-InboxFolder` |
| `01_Work_Career` | Currículos, portafolios, entrevistas, trabajo de producto e investigación | `-WorkFolder` |
| `02_Learning_Projects` | Cursos, tareas, tesis y proyectos finales | `-LearningFolder` |
| `03_Media_Assets` | Imágenes, capturas de pantalla, fuentes, audio y vídeo | `-AssetsFolder` |
| `04_Archives_Installers` | Archivos comprimidos, instaladores y copias de seguridad | `-ArchiveFolder` |
| `05_Code_Projects` | Repositorios, scripts y archivos de código fuente | `-CodeFolder` |

Usa la taxonomía como punto de partida. Pide al agente que cambie el nombre de las categorías o revise los supuestos y, después, comprueba la simulación actualizada antes de ejecutar los movimientos.

---

## 📂 Estructura del proyecto

```text
desktop-organizer/
├── README.md
├── LICENSE
└── skills/
    └── desktop-organizer/
        ├── SKILL.md
        ├── agents/
        │   └── openai.yaml
        └── scripts/
            └── desktop-organizer.ps1
```

La skill sigue la convención de carpetas de [AgentSkills](https://agentskills.io) e incluye metadatos de la interfaz de Codex en `agents/openai.yaml`.

---

## ⚠️ Notas

- Se recomienda Windows PowerShell 5.1 o una versión posterior.
- El script clasifica únicamente los elementos del nivel superior; el contenido de las carpetas comunes permanece intacto.
- La detección de proyectos de código solo lee marcadores ligeros situados directamente dentro de cada directorio candidato.
- Un conflicto detiene la ejecución completa antes de crear carpetas de destino o iniciar movimientos.
- Se informa de los elementos bloqueados y los demás movimientos sin conflictos continúan.
- Revisa la simulación cada vez que cambies la carpeta seleccionada o los nombres de las categorías.

Las incidencias y las pull requests son bienvenidas.

---

<div align="center">

**Un espacio de trabajo más tranquilo, con cada movimiento bajo tu aprobación.**

<br>

**Licencia MIT** © [okht](https://github.com/okht)

</div>
