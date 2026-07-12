<div align="center">

# 🧹 desktop-organizer

### *Jede Verschiebung sehen, bevor etwas verschoben wird.*

[![Lizenz: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](../../LICENSE)
[![PowerShell 5.1+](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE?logo=powershell&logoColor=white)](../../skills/desktop-organizer/scripts/desktop-organizer.ps1)
[![Windows](https://img.shields.io/badge/Windows-ready-0078D4?logo=windows&logoColor=white)](../../skills/desktop-organizer/scripts/desktop-organizer.ps1)
[![AgentSkills](https://img.shields.io/badge/AgentSkills-compatible-22C55E)](https://agentskills.io)
[![Stars](https://img.shields.io/github/stars/okht/desktop-organizer?style=social)](https://github.com/okht/desktop-organizer/stargazers)

[![Codex Skill](https://img.shields.io/badge/Codex-Skill-111111)](../../skills/desktop-organizer)
[![Dry-run zuerst](https://img.shields.io/badge/Dry--run-first-2563EB)](#-sicherheit-von-grund-auf)
[![Keine Löschungen](https://img.shields.io/badge/Deletes-never-16A34A)](#-sicherheit-von-grund-auf)
[![Konfliktsicher](https://img.shields.io/badge/Conflicts-stop%20before%20moves-F59E0B)](#-sicherheit-von-grund-auf)

<br>

<table>
<tr><td align="left">

🗂️ &nbsp;Dokumente, Screenshots, Installationsdateien, Archive und Codeprojekte haben Ihren Desktop übernommen?<br>
👀 &nbsp;Sie wünschen sich einen aufgeräumten Arbeitsbereich, möchten jedoch jede vorgeschlagene Verschiebung zuerst prüfen?<br>
🛡️ &nbsp;Sie brauchen eine Automatisierung, die mit unklaren Dateien, Verknüpfungen und Konflikten sorgfältig umgeht?

</td></tr>
</table>

### ✨ desktop-organizer verwandelt Unordnung in einen überprüfbaren Plan.

**Ordner → Dry-run-Plan → Ihre Freigabe → sichere Verschiebungen → Überprüfung**

<br>

[✨ Highlights](#-highlights) · [⚡ Installation](#-installation) · [🚀 Verwendung](#-verwendung) · [🎬 Demo](#-demo) · [🛡 Sicherheit](#-sicherheit-von-grund-auf) · [🧭 Klassifizierung](#-so-funktioniert-die-klassifizierung) · [📂 Struktur](#-projektstruktur)

[**English**](../../README.md) · [**中文**](README_ZH.md) · [**Español**](README_ES.md) · [**Deutsch**](README_DE.md) · [**日本語**](README_JA.md) · [**Русский**](README_RU.md) · [**Português**](README_PT.md) · [**한국어**](README_KO.md)

</div>

---

## ✨ Highlights

Desktop Organizer ist ein datenschutzfreundlicher Codex Skill zum Organisieren der obersten Ebene eines Windows-Desktops oder eines anderen lokalen Ordners.

| Phase | Was geschieht | Was unter Ihrer Kontrolle bleibt |
|-------|---------------|-----------------------------------|
| 🔎 **Prüfen** | Liest Elemente der obersten Ebene und einfache Projektmerkmale | Keine Änderungen am Dateisystem |
| 🧭 **Klassifizieren** | Schlägt sechs zweckbasierte Zielordner vor | Unklare Elemente kommen in den Posteingang |
| 👀 **Vorschau** | Gibt einen vollständigen Dry-run-Plan aus | Nichts wird verschoben |
| ✅ **Freigeben** | Wartet auf eine ausdrückliche Bestätigung | `-Execute` ist erforderlich |
| 📦 **Verschieben** | Verschiebt ausschließlich konfliktfreie Elemente | Keine Löschungen und kein Überschreiben |
| 🔍 **Überprüfen** | Meldet verschobene, übersprungene und fehlgeschlagene Elemente | Gesperrte Elemente bleiben an ihrem Platz |

> **Kernablauf:** Prüfen → Planen → Freigeben → Ausführen → Überprüfen

---

## ⚡ Installation

Geben Sie Ihrem Agenten diese Zeile:

> Installiere den desktop-organizer Skill für mich: `https://github.com/okht/desktop-organizer/tree/main/skills/desktop-organizer`

Der Agent kann den Skill im aktiven Codex-Skillverzeichnis ablegen. Starten Sie nach der Installation einen neuen Codex-Durchlauf und rufen Sie anschließend `$desktop-organizer` auf.

<details>
<summary><b>🛠️ Möchten Sie ihn lieber selbst installieren? PowerShell-Schritte öffnen</b></summary>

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

Installationsort:

```text
%USERPROFILE%\.codex\skills\desktop-organizer
```

</details>

---

## 🚀 Verwendung

Für Ihren Desktop:

> Verwende `$desktop-organizer`, um meinen Desktop zu prüfen, einen sicheren Dry-run-Organisationsplan anzuzeigen und vor jeder Verschiebung auf meine Bestätigung zu warten.

Für einen anderen Ordner:

> Verwende `$desktop-organizer` für `C:\path\to\folder`. Zeige zuerst den vollständigen Dry-run-Plan und warte auf meine Freigabe.

Der erwartete Dialog ist kurz:

| Schritt | Sie oder der Agent |
|---------|--------------------|
| 1 | Der Agent prüft den ausgewählten Ordner |
| 2 | Der Skill gibt die Anzahl je Kategorie und die vorgeschlagene Zuordnung aus |
| 3 | Sie geben den Plan frei oder ändern die Taxonomie |
| 4 | Der Agent führt das Skript erneut mit `-Execute` aus |
| 5 | Der Agent überprüft den entstandenen Ordnerzustand |

<details>
<summary><b>⌨️ Mitgeliefertes Skript direkt ausführen</b></summary>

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

## 🎬 Demo

Angenommen, ein Ordner enthält diese Elemente:

| Element | Merkmal | Vorgeschlagenes Ziel |
|---------|---------|----------------------|
| `product-research.pdf` | Arbeitsbezogenes Schlüsselwort | `01_Work_Career` |
| `course-notes.docx` | Lernbezogenes Schlüsselwort | `02_Learning_Projects` |
| `screenshot.png` | Medienerweiterung | `03_Media_Assets` |
| `installer.exe` | Installationsdatei-Erweiterung | `04_Archives_Installers` |
| `sample-app/` mit `package.json` | Code-Merkmal | `05_Code_Projects` |
| `meeting-notes.pdf` | Nicht eindeutig zuordenbares Dokument | `00_Inbox_Review` |
| `project-shortcut.lnk` | Verknüpfung | Bleibt unberührt |

Der erste Durchlauf bleibt schreibgeschützt:

```text
Mode: DRY-RUN
Move candidate count: 6

No files were moved. Re-run with -Execute only after user confirmation.
```

---

## 🛡 Sicherheit von Grund auf

| Schutzvorkehrung | Verhalten |
|------------------|-----------|
| 👀 **Dry-run zuerst** | Der Standardmodus gibt lediglich einen Plan aus |
| ✅ **Ausdrückliche Freigabe** | Das Verschieben erfordert einen separaten Durchlauf mit `-Execute` |
| 🗑️ **Keine Löschung** | Das mitgelieferte Skript enthält keinen Löschvorgang |
| 🚫 **Kein Überschreiben** | Jeder Zielkonflikt stoppt den Durchlauf, bevor Verschiebungen beginnen |
| 🔗 **Schutz von Verknüpfungen** | `.lnk`, `.url` und `desktop.ini` bleiben unberührt |
| 📥 **Sicheres Auffangziel** | Unbekannte Elemente kommen nach `00_Inbox_Review` |
| 📍 **Stammordnergrenze** | Erzeugte Zielordner müssen unter dem ausgewählten Ordner bleiben |
| 🔒 **Umgang mit gesperrten Elementen** | Fehler werden gemeldet; gesperrte Elemente bleiben an ihrem Platz |

Der öffentliche Skill enthält ausschließlich allgemeine Regeln: keine Benutzernamen, privaten Dateinamen, Projektnamen, Zugangsdaten oder computerspezifischen absoluten Pfade. Das mitgelieferte PowerShell-Skript führt lokale Dateisystemoperationen aus und stellt keine Netzwerkanfragen.

---

## 🧭 So funktioniert die Klassifizierung

Das Skript prüft wiederverwendbare Merkmale in dieser Reihenfolge:

1. **Projektmerkmale** wie `.git`, `package.json`, `pyproject.toml`, `Cargo.toml` und Projektmappendateien.
2. **Allgemeine Schlüsselwörter** für Arbeit, Lernen, Medien, Archive und Code.
3. **Dateierweiterungen** für Medien, Archive, Installationsdateien, Dokumente und Quellcode.
4. **Posteingang als Auffangziel** für alles, was unklar bleibt.

| Standardordner | Typische Inhalte | Parameter zum Überschreiben |
|----------------|------------------|------------------------------|
| `00_Inbox_Review` | Nicht eindeutig zuordenbare Dateien und Ordner | `-InboxFolder` |
| `01_Work_Career` | Lebensläufe, Portfolios, Vorstellungsgespräche, Produktarbeit, Recherche | `-WorkFolder` |
| `02_Learning_Projects` | Kurse, Aufgaben, Abschlussarbeiten, Abschlussprojekte | `-LearningFolder` |
| `03_Media_Assets` | Bilder, Screenshots, Schriftarten, Audio, Video | `-AssetsFolder` |
| `04_Archives_Installers` | Archive, Installationsdateien, Sicherungen | `-ArchiveFolder` |
| `05_Code_Projects` | Repositorys, Skripte, Quelldateien | `-CodeFolder` |

Betrachten Sie die Taxonomie als Ausgangspunkt. Bitten Sie den Agenten, Kategorien umzubenennen oder Annahmen anzupassen, und prüfen Sie anschließend den aktualisierten Dry-run vor der Ausführung.

---

## 📂 Projektstruktur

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

Der Skill folgt der Ordnerkonvention von [AgentSkills](https://agentskills.io) und enthält Codex-UI-Metadaten unter `agents/openai.yaml`.

---

## ⚠️ Hinweise

- Windows PowerShell 5.1 oder neuer wird empfohlen.
- Das Skript klassifiziert ausschließlich Elemente der obersten Ebene; die Inhalte gewöhnlicher Ordner werden nicht neu organisiert.
- Die Codeprojekterkennung liest ausschließlich einfache Merkmale direkt in einem möglichen Projektordner.
- Ein Konflikt stoppt die gesamte Ausführung, bevor Zielordner angelegt oder Verschiebungen vorgenommen werden.
- Ein gesperrtes Element wird gemeldet, während andere konfliktfreie Verschiebungen fortgesetzt werden.
- Prüfen Sie den Dry-run erneut, sobald Sie den ausgewählten Ordner oder Kategorienamen ändern.

Issues und Pull Requests sind willkommen.

---

<div align="center">

**Ein ruhigerer Arbeitsbereich, bei dem jede Verschiebung weiterhin Ihrer Freigabe unterliegt.**

<br>

**MIT-Lizenz** © [okht](https://github.com/okht)

</div>
