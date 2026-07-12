<div align="center">

# 🧹 desktop-organizer

### *무언가 이동되기 전에 모든 이동을 확인하세요.*

[![라이선스: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](../../LICENSE)
[![PowerShell 5.1+](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE?logo=powershell&logoColor=white)](../../skills/desktop-organizer/scripts/desktop-organizer.ps1)
[![Windows](https://img.shields.io/badge/Windows-ready-0078D4?logo=windows&logoColor=white)](../../skills/desktop-organizer/scripts/desktop-organizer.ps1)
[![AgentSkills](https://img.shields.io/badge/AgentSkills-compatible-22C55E)](https://agentskills.io)
[![Stars](https://img.shields.io/github/stars/okht/desktop-organizer?style=social)](https://github.com/okht/desktop-organizer/stargazers)

[![Codex Skill](https://img.shields.io/badge/Codex-Skill-111111)](../../skills/desktop-organizer)
[![Dry-run 우선](https://img.shields.io/badge/Dry--run-first-2563EB)](#-처음부터-안전하게-설계)
[![삭제 없음](https://img.shields.io/badge/Deletes-never-16A34A)](#-처음부터-안전하게-설계)
[![충돌 안전](https://img.shields.io/badge/Conflicts-stop%20before%20moves-F59E0B)](#-처음부터-안전하게-설계)

<br>

<table>
<tr><td align="left">

🗂️ &nbsp;문서, 스크린샷, 설치 파일, 압축 파일, 코드 프로젝트가 데스크톱을 가득 채웠나요?<br>
👀 &nbsp;작업 공간을 정리하고 싶지만 제안된 모든 이동을 먼저 검토하고 싶나요?<br>
🛡️ &nbsp;분류가 애매한 파일, 바로가기, 충돌을 신중하게 처리하는 자동화가 필요한가요?

</td></tr>
</table>

### ✨ desktop-organizer는 어수선한 폴더를 검토 가능한 계획으로 바꿉니다.

**폴더 → Dry-run 계획 → 사용자 승인 → 안전한 이동 → 검증**

<br>

[✨ 주요 기능](#-주요-기능) · [⚡ 설치](#-설치) · [🚀 사용법](#-사용법) · [🎬 데모](#-데모) · [🛡 안전](#-처음부터-안전하게-설계) · [🧭 분류](#-분류-방식) · [📂 구조](#-프로젝트-구조)

[**English**](../../README.md) · [**中文**](README_ZH.md) · [**Español**](README_ES.md) · [**Deutsch**](README_DE.md) · [**日本語**](README_JA.md) · [**Русский**](README_RU.md) · [**Português**](README_PT.md) · [**한국어**](README_KO.md)

</div>

---

## ✨ 주요 기능

Desktop Organizer는 Windows 데스크톱이나 다른 로컬 폴더의 최상위 항목을 정리하는 개인정보 보호 중심의 Codex Skill입니다.

| 단계 | 수행 내용 | 사용자가 계속 제어하는 부분 |
|------|-----------|------------------------------|
| 🔎 **검사** | 최상위 항목과 간단한 프로젝트 표식을 읽습니다 | 파일 시스템을 변경하지 않습니다 |
| 🧭 **분류** | 용도에 따른 여섯 개의 대상 폴더를 제안합니다 | 애매한 항목은 받은 편지함으로 보냅니다 |
| 👀 **미리 보기** | 전체 Dry-run 계획을 출력합니다 | 아무것도 이동하지 않습니다 |
| ✅ **승인** | 명시적인 확인을 기다립니다 | `-Execute`가 필요합니다 |
| 📦 **이동** | 충돌이 없는 항목만 이동합니다 | 삭제하거나 덮어쓰지 않습니다 |
| 🔍 **검증** | 이동, 건너뜀, 실패 항목을 보고합니다 | 잠긴 항목은 원래 위치에 남습니다 |

> **핵심 흐름:** 검사 → 계획 → 승인 → 실행 → 검증

---

## ⚡ 설치

Agent에게 다음 한 줄을 전달하세요:

> desktop-organizer skill을 설치해 주세요: `https://github.com/okht/desktop-organizer/tree/main/skills/desktop-organizer`

Agent는 활성 Codex skills 디렉터리에 skill을 배치할 수 있습니다. 설치 후 새 Codex 턴을 시작한 다음 `$desktop-organizer`를 호출하세요.

<details>
<summary><b>🛠️ 직접 설치하고 싶나요? PowerShell 단계 열기</b></summary>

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

설치 위치:

```text
%USERPROFILE%\.codex\skills\desktop-organizer
```

</details>

---

## 🚀 사용법

데스크톱에 사용할 때:

> `$desktop-organizer`를 사용해 내 데스크톱을 검사하고, 안전한 Dry-run 정리 계획을 보여 준 다음, 무언가 이동하기 전에 내 확인을 기다려 주세요.

다른 폴더에 사용할 때:

> `C:\path\to\folder`에서 `$desktop-organizer`를 사용하세요. 전체 Dry-run 계획을 먼저 보여 주고 내 승인을 기다려 주세요.

예상되는 대화는 간단합니다:

| 단계 | 사용자 또는 Agent |
|------|-------------------|
| 1 | Agent가 선택한 폴더를 검사합니다 |
| 2 | Skill이 카테고리별 개수와 제안된 매핑을 출력합니다 |
| 3 | 사용자가 계획을 승인하거나 분류 체계를 변경합니다 |
| 4 | Agent가 `-Execute`로 스크립트를 다시 실행합니다 |
| 5 | Agent가 최종 폴더 상태를 검증합니다 |

<details>
<summary><b>⌨️ 포함된 스크립트를 직접 실행하기</b></summary>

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

## 🎬 데모

다음 항목이 들어 있는 폴더를 가정해 보겠습니다:

| 항목 | 신호 | 제안 대상 |
|------|------|-----------|
| `product-research.pdf` | 업무 키워드 | `01_Work_Career` |
| `course-notes.docx` | 학습 키워드 | `02_Learning_Projects` |
| `screenshot.png` | 미디어 확장자 | `03_Media_Assets` |
| `installer.exe` | 설치 파일 확장자 | `04_Archives_Installers` |
| `package.json`이 있는 `sample-app/` | 코드 표식 | `05_Code_Projects` |
| `meeting-notes.pdf` | 애매한 문서 | `00_Inbox_Review` |
| `project-shortcut.lnk` | 바로가기 | 그대로 둠 |

첫 실행은 읽기 전용 상태를 유지합니다:

```text
Mode: DRY-RUN
Move candidate count: 6

No files were moved. Re-run with -Execute only after user confirmation.
```

---

## 🛡 처음부터 안전하게 설계

| 안전장치 | 동작 |
|----------|------|
| 👀 **Dry-run 우선** | 기본 모드는 계획만 출력합니다 |
| ✅ **명시적 승인** | 이동하려면 별도로 `-Execute`를 실행해야 합니다 |
| 🗑️ **삭제 없음** | 포함된 스크립트에는 삭제 작업이 없습니다 |
| 🚫 **덮어쓰기 없음** | 대상 충돌이 하나라도 있으면 이동을 시작하기 전에 실행을 중단합니다 |
| 🔗 **바로가기 보호** | `.lnk`, `.url`, `desktop.ini`는 그대로 둡니다 |
| 📥 **안전한 기본 대상** | 알 수 없는 항목은 `00_Inbox_Review`로 보냅니다 |
| 📍 **루트 경계** | 생성되는 대상 폴더는 선택한 폴더 아래에 있어야 합니다 |
| 🔒 **잠긴 항목 처리** | 실패를 보고하며 잠긴 항목은 원래 위치에 남깁니다 |

공개 skill에는 일반 규칙만 들어 있으며 사용자 이름, 비공개 파일 이름, 프로젝트 이름, 자격 증명, 특정 컴퓨터의 절대 경로는 포함하지 않습니다. 포함된 PowerShell 스크립트는 로컬 파일 시스템 작업만 수행하며 네트워크 요청을 보내지 않습니다.

---

## 🧭 분류 방식

스크립트는 재사용 가능한 신호를 다음 순서로 확인합니다:

1. `.git`, `package.json`, `pyproject.toml`, `Cargo.toml`, 솔루션 파일과 같은 **프로젝트 표식**.
2. 업무, 학습, 미디어, 압축 파일, 코드에 관한 **일반 키워드**.
3. 미디어, 압축 파일, 설치 파일, 문서, 소스 코드의 **파일 확장자**.
4. 확실하지 않은 모든 항목을 위한 **받은 편지함 기본 분류**.

| 기본 폴더 | 일반적인 내용 | 재정의 매개변수 |
|-----------|---------------|-----------------|
| `00_Inbox_Review` | 분류가 애매한 파일과 폴더 | `-InboxFolder` |
| `01_Work_Career` | 이력서, 포트폴리오, 면접, 제품 업무, 조사 | `-WorkFolder` |
| `02_Learning_Projects` | 강의, 과제, 학위 논문, 졸업 프로젝트 | `-LearningFolder` |
| `03_Media_Assets` | 이미지, 스크린샷, 글꼴, 오디오, 비디오 | `-AssetsFolder` |
| `04_Archives_Installers` | 압축 파일, 설치 파일, 백업 | `-ArchiveFolder` |
| `05_Code_Projects` | 저장소, 스크립트, 소스 파일 | `-CodeFolder` |

이 분류 체계를 출발점으로 사용하세요. Agent에게 카테고리 이름을 바꾸거나 가정을 수정하도록 요청한 다음, 실행하기 전에 업데이트된 Dry-run을 검토하세요.

---

## 📂 프로젝트 구조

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

Skill은 [AgentSkills](https://agentskills.io) 폴더 규칙을 따르며 `agents/openai.yaml`에 Codex UI 메타데이터를 포함합니다.

---

## ⚠️ 참고 사항

- Windows PowerShell 5.1 이상을 권장합니다.
- 스크립트는 최상위 항목만 분류하며 일반 폴더의 내부 내용은 재정리하지 않습니다.
- 코드 프로젝트 감지는 후보 디렉터리 바로 안에 있는 간단한 표식만 읽습니다.
- 충돌이 발생하면 대상 폴더를 만들거나 이동을 시작하기 전에 전체 실행을 중단합니다.
- 잠긴 항목은 보고하며 충돌이 없는 다른 이동은 계속 진행합니다.
- 선택한 폴더나 카테고리 이름을 변경할 때마다 Dry-run을 검토하세요.

Issues와 Pull Requests를 환영합니다.

---

<div align="center">

**모든 이동을 계속 직접 승인할 수 있는 더 차분한 작업 공간.**

<br>

**MIT 라이선스** © [okht](https://github.com/okht)

</div>
