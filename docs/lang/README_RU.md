<div align="center">

# 🧹 desktop-organizer

### *Просматривайте каждое перемещение до того, как что-либо будет перемещено.*

[![Лицензия: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](../../LICENSE)
[![PowerShell 5.1+](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE?logo=powershell&logoColor=white)](../../skills/desktop-organizer/scripts/desktop-organizer.ps1)
[![Windows](https://img.shields.io/badge/Windows-ready-0078D4?logo=windows&logoColor=white)](../../skills/desktop-organizer/scripts/desktop-organizer.ps1)
[![AgentSkills](https://img.shields.io/badge/AgentSkills-compatible-22C55E)](https://agentskills.io)
[![Stars](https://img.shields.io/github/stars/okht/desktop-organizer?style=social)](https://github.com/okht/desktop-organizer/stargazers)

[![Codex Skill](https://img.shields.io/badge/Codex-Skill-111111)](../../skills/desktop-organizer)
[![Сначала Dry-run](https://img.shields.io/badge/Dry--run-first-2563EB)](#-безопасность-по-умолчанию)
[![Без удаления](https://img.shields.io/badge/Deletes-never-16A34A)](#-безопасность-по-умолчанию)
[![Защита от конфликтов](https://img.shields.io/badge/Conflicts-stop%20before%20moves-F59E0B)](#-безопасность-по-умолчанию)

<br>

<table>
<tr><td align="left">

🗂️ &nbsp;Документы, снимки экрана, установочные файлы, архивы и проекты с кодом заполнили ваш рабочий стол?<br>
👀 &nbsp;Хотите навести порядок, сохранив возможность сначала проверить каждое предложенное перемещение?<br>
🛡️ &nbsp;Нужна автоматизация, которая бережно обрабатывает неоднозначные файлы, ярлыки и конфликты?

</td></tr>
</table>

### ✨ desktop-organizer превращает беспорядок в план, который можно проверить.

**Папка → план Dry-run → ваше подтверждение → безопасные перемещения → проверка**

<br>

[✨ Основные возможности](#-основные-возможности) · [⚡ Установка](#-установка) · [🚀 Использование](#-использование) · [🎬 Демонстрация](#-демонстрация) · [🛡 Безопасность](#-безопасность-по-умолчанию) · [🧭 Классификация](#-как-работает-классификация) · [📂 Структура](#-структура-проекта)

[**English**](../../README.md) · [**中文**](README_ZH.md) · [**Español**](README_ES.md) · [**Deutsch**](README_DE.md) · [**日本語**](README_JA.md) · [**Русский**](README_RU.md) · [**Português**](README_PT.md) · [**한국어**](README_KO.md)

</div>

---

## ✨ Основные возможности

Desktop Organizer — это ориентированный на конфиденциальность Codex Skill для упорядочивания верхнего уровня рабочего стола Windows или другой локальной папки.

| Этап | Что происходит | Что остаётся под вашим контролем |
|------|----------------|----------------------------------|
| 🔎 **Проверка** | Читает элементы верхнего уровня и простые маркеры проектов | Файловая система не изменяется |
| 🧭 **Классификация** | Предлагает шесть папок назначения по типу содержимого | Неоднозначные элементы отправляются во входящую папку |
| 👀 **Предпросмотр** | Выводит полный план Dry-run | Ничего не перемещается |
| ✅ **Подтверждение** | Ожидает явного согласия | Требуется `-Execute` |
| 📦 **Перемещение** | Перемещает только элементы без конфликтов | Ничего не удаляется и не перезаписывается |
| 🔍 **Проверка результата** | Сообщает о перемещённых, пропущенных и не обработанных элементах | Заблокированные элементы остаются на месте |

> **Основной цикл:** Проверка → План → Подтверждение → Выполнение → Проверка результата

---

## ⚡ Установка

Передайте своему агенту эту строку:

> Установи для меня skill desktop-organizer: `https://github.com/okht/desktop-organizer/tree/main/skills/desktop-organizer`

Агент может поместить skill в активный каталог skills Codex. После установки начните новый ход Codex, затем вызовите `$desktop-organizer`.

<details>
<summary><b>🛠️ Предпочитаете установить самостоятельно? Открыть инструкции PowerShell</b></summary>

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

Место установки:

```text
%USERPROFILE%\.codex\skills\desktop-organizer
```

</details>

---

## 🚀 Использование

Для рабочего стола:

> Используй `$desktop-organizer`, чтобы просканировать мой рабочий стол, показать безопасный организационный план Dry-run и дождаться подтверждения перед любым перемещением.

Для другой папки:

> Используй `$desktop-organizer` для `C:\path\to\folder`. Сначала покажи полный план Dry-run и дождись моего подтверждения.

Ожидаемый диалог будет коротким:

| Шаг | Вы или агент |
|-----|--------------|
| 1 | Агент проверяет выбранную папку |
| 2 | Skill выводит количество элементов по категориям и предлагаемое распределение |
| 3 | Вы подтверждаете план или изменяете структуру категорий |
| 4 | Агент повторно запускает скрипт с `-Execute` |
| 5 | Агент проверяет итоговое состояние папки |

<details>
<summary><b>⌨️ Запустить включённый скрипт напрямую</b></summary>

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

## 🎬 Демонстрация

Предположим, в папке находятся следующие элементы:

| Элемент | Признак | Предлагаемое назначение |
|---------|---------|-------------------------|
| `product-research.pdf` | Ключевое слово, связанное с работой | `01_Work_Career` |
| `course-notes.docx` | Ключевое слово, связанное с обучением | `02_Learning_Projects` |
| `screenshot.png` | Расширение медиафайла | `03_Media_Assets` |
| `installer.exe` | Расширение установочного файла | `04_Archives_Installers` |
| `sample-app/` с `package.json` | Маркер кода | `05_Code_Projects` |
| `meeting-notes.pdf` | Неоднозначный документ | `00_Inbox_Review` |
| `project-shortcut.lnk` | Ярлык | Остаётся без изменений |

Первый запуск работает только в режиме чтения:

```text
Mode: DRY-RUN
Move candidate count: 6

No files were moved. Re-run with -Execute only after user confirmation.
```

---

## 🛡 Безопасность по умолчанию

| Ограничение | Поведение |
|-------------|-----------|
| 👀 **Сначала Dry-run** | Режим по умолчанию только выводит план |
| ✅ **Явное подтверждение** | Для перемещения требуется отдельный запуск с `-Execute` |
| 🗑️ **Без удаления** | Включённый скрипт не содержит операций удаления |
| 🚫 **Без перезаписи** | Любой конфликт в папке назначения останавливает запуск до начала перемещений |
| 🔗 **Защита ярлыков** | `.lnk`, `.url` и `desktop.ini` остаются без изменений |
| 📥 **Безопасный резервный вариант** | Неизвестные элементы отправляются в `00_Inbox_Review` |
| 📍 **Граница корневой папки** | Создаваемые папки назначения должны оставаться внутри выбранной папки |
| 🔒 **Обработка заблокированных элементов** | Ошибки фиксируются в отчёте; заблокированные элементы остаются на месте |

Публичный skill содержит только общие правила: без имён пользователей, приватных имён файлов, названий проектов, учётных данных и абсолютных путей, зависящих от компьютера. Включённый скрипт PowerShell выполняет локальные операции с файловой системой и не отправляет сетевых запросов.

---

## 🧭 Как работает классификация

Скрипт проверяет повторно используемые признаки в следующем порядке:

1. **Маркеры проектов**, включая `.git`, `package.json`, `pyproject.toml`, `Cargo.toml` и файлы решений.
2. **Общие ключевые слова** для работы, обучения, медиа, архивов и кода.
3. **Расширения файлов** для медиа, архивов, установочных файлов, документов и исходного кода.
4. **Перенос во входящую папку** для всего, что нельзя уверенно классифицировать.

| Папка по умолчанию | Типичное содержимое | Параметр переопределения |
|--------------------|---------------------|--------------------------|
| `00_Inbox_Review` | Неоднозначные файлы и папки | `-InboxFolder` |
| `01_Work_Career` | Резюме, портфолио, собеседования, продуктовая работа, исследования | `-WorkFolder` |
| `02_Learning_Projects` | Курсы, задания, дипломные работы, выпускные проекты | `-LearningFolder` |
| `03_Media_Assets` | Изображения, снимки экрана, шрифты, аудио, видео | `-AssetsFolder` |
| `04_Archives_Installers` | Архивы, установочные файлы, резервные копии | `-ArchiveFolder` |
| `05_Code_Projects` | Репозитории, скрипты, исходные файлы | `-CodeFolder` |

Используйте эту структуру категорий как отправную точку. Попросите агента переименовать категории или скорректировать предположения, затем перед выполнением проверьте обновлённый Dry-run.

---

## 📂 Структура проекта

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

Skill следует соглашению о структуре папок [AgentSkills](https://agentskills.io) и содержит метаданные интерфейса Codex в `agents/openai.yaml`.

---

## ⚠️ Примечания

- Рекомендуется Windows PowerShell 5.1 или новее.
- Скрипт классифицирует только элементы верхнего уровня и не реорганизует содержимое обычных папок.
- Определение проектов с кодом читает только простые маркеры непосредственно внутри проверяемого каталога.
- Конфликт останавливает всё выполнение до создания целевых папок или начала перемещений.
- Заблокированный элемент попадает в отчёт, а остальные перемещения без конфликтов продолжаются.
- Проверяйте Dry-run каждый раз при изменении выбранной папки или названий категорий.

Issues и Pull Requests приветствуются.

---

<div align="center">

**Более спокойное рабочее пространство, где каждое перемещение по-прежнему требует вашего подтверждения.**

<br>

**Лицензия MIT** © [okht](https://github.com/okht)

</div>
