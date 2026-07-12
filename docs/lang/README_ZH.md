<div align="center">

# 🧹 desktop-organizer

### *移动之前，先看清每一步。*

[![许可证：MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](../../LICENSE)
[![PowerShell 5.1+](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE?logo=powershell&logoColor=white)](../../skills/desktop-organizer/scripts/desktop-organizer.ps1)
[![Windows](https://img.shields.io/badge/Windows-ready-0078D4?logo=windows&logoColor=white)](../../skills/desktop-organizer/scripts/desktop-organizer.ps1)
[![AgentSkills](https://img.shields.io/badge/AgentSkills-compatible-22C55E)](https://agentskills.io)
[![Stars](https://img.shields.io/github/stars/okht/desktop-organizer?style=social)](https://github.com/okht/desktop-organizer/stargazers)

[![Codex Skill](https://img.shields.io/badge/Codex-Skill-111111)](../../skills/desktop-organizer)
[![优先干跑](https://img.shields.io/badge/Dry--run-first-2563EB)](#-安全设计)
[![绝不删除](https://img.shields.io/badge/Deletes-never-16A34A)](#-安全设计)
[![冲突安全](https://img.shields.io/badge/Conflicts-stop%20before%20moves-F59E0B)](#-安全设计)

<br>

<table>
<tr><td align="left">

🗂️ &nbsp;文档、截图、安装包、压缩文件和代码项目占满了你的桌面？<br>
👀 &nbsp;想清理工作区，同时希望先审阅每一项拟议的移动操作？<br>
🛡️ &nbsp;需要一套谨慎处理不确定文件、快捷方式和冲突的自动化方案？

</td></tr>
</table>

### ✨ desktop-organizer 将杂乱内容转化为可审阅的整理方案。

**文件夹 → 干跑方案 → 你的批准 → 安全移动 → 验证**

<br>

[✨ 亮点](#-亮点) · [⚡ 安装](#-安装) · [🚀 使用方法](#-使用方法) · [🎬 演示](#-演示) · [🛡 安全设计](#-安全设计) · [🧭 分类原理](#-分类原理) · [📂 项目结构](#-项目结构)

[**English**](../../README.md) · [**中文**](README_ZH.md) · [**Español**](README_ES.md) · [**Deutsch**](README_DE.md) · [**日本語**](README_JA.md) · [**Русский**](README_RU.md) · [**Português**](README_PT.md) · [**한국어**](README_KO.md)

</div>

---

## ✨ 亮点

Desktop Organizer 是一款注重隐私安全的 Codex Skill，用于整理 Windows 桌面顶层内容或其他本地文件夹。

| 阶段 | 执行内容 | 仍由你掌控的事项 |
|------|----------|------------------|
| 🔎 **检查** | 读取顶层项目和轻量级项目标记 | 不修改文件系统 |
| 🧭 **分类** | 提议六个按用途划分的目标位置 | 有歧义的项目进入待审收件箱 |
| 👀 **预览** | 输出完整的干跑方案 | 不移动任何内容 |
| ✅ **批准** | 等待明确确认 | 必须提供 `-Execute` |
| 📦 **移动** | 仅移动没有冲突的项目 | 不删除，也不覆盖 |
| 🔍 **验证** | 报告已移动、已跳过和失败的项目 | 锁定项目保留在原位 |

> **核心循环：** 检查 → 规划 → 批准 → 执行 → 验证

---

## ⚡ 安装

把下面这句话交给你的 Agent：

> 请帮我安装 desktop-organizer Skill：`https://github.com/okht/desktop-organizer/tree/main/skills/desktop-organizer`

Agent 可以将 Skill 放入当前使用的 Codex skills 目录。安装完成后新开一轮 Codex 对话，再调用 `$desktop-organizer`。

<details>
<summary><b>🛠️ 想自己安装？展开 PowerShell 步骤</b></summary>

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

安装位置：

```text
%USERPROFILE%\.codex\skills\desktop-organizer
```

</details>

---

## 🚀 使用方法

整理桌面：

> 使用 `$desktop-organizer` 扫描我的桌面，展示安全的干跑整理方案，并在移动任何内容前等待我的确认。

整理其他文件夹：

> 在 `C:\path\to\folder` 上使用 `$desktop-organizer`。先展示完整的干跑方案，再等待我的批准。

整个对话流程很简短：

| 步骤 | 你或 Agent 的操作 |
|------|-------------------|
| 1 | Agent 检查所选文件夹 |
| 2 | Skill 输出分类数量和拟议的映射关系 |
| 3 | 你批准方案或调整分类体系 |
| 4 | Agent 使用 `-Execute` 重新运行脚本 |
| 5 | Agent 验证整理后的文件夹状态 |

<details>
<summary><b>⌨️ 直接运行随附脚本</b></summary>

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

## 🎬 演示

假设文件夹中包含以下项目：

| 项目 | 判断信号 | 拟议目标位置 |
|------|----------|--------------|
| `product-research.pdf` | 工作关键词 | `01_Work_Career` |
| `course-notes.docx` | 学习关键词 | `02_Learning_Projects` |
| `screenshot.png` | 媒体扩展名 | `03_Media_Assets` |
| `installer.exe` | 安装包扩展名 | `04_Archives_Installers` |
| 含 `package.json` 的 `sample-app/` | 代码标记 | `05_Code_Projects` |
| `meeting-notes.pdf` | 有歧义的文档 | `00_Inbox_Review` |
| `project-shortcut.lnk` | 快捷方式 | 保持原位 |

首次运行保持只读：

```text
Mode: DRY-RUN
Move candidate count: 6

No files were moved. Re-run with -Execute only after user confirmation.
```

---

## 🛡 安全设计

| 防护措施 | 行为 |
|----------|------|
| 👀 **优先干跑** | 默认模式只输出方案 |
| ✅ **明确批准** | 移动操作需要单独使用 `-Execute` 运行 |
| 🗑️ **不做删除** | 随附脚本不包含删除操作 |
| 🚫 **不做覆盖** | 任何目标冲突都会在移动开始前终止运行 |
| 🔗 **保护快捷方式** | `.lnk`、`.url` 和 `desktop.ini` 保持原位 |
| 📥 **安全兜底** | 未知项目进入 `00_Inbox_Review` |
| 📍 **根目录边界** | 生成的目标位置必须位于所选文件夹之下 |
| 🔒 **锁定项目处理** | 报告失败情况；锁定项目保留在原位 |

公开 Skill 只包含通用规则：不含用户名、私人文件名、项目名称、凭据或特定机器的绝对路径。随附 PowerShell 脚本仅在本地执行文件系统操作，不会发起网络请求。

---

## 🧭 分类原理

脚本按以下顺序检查可复用信号：

1. **项目标记**，例如 `.git`、`package.json`、`pyproject.toml`、`Cargo.toml` 和解决方案文件。
2. **通用关键词**，用于识别工作、学习、媒体、归档和代码内容。
3. **文件扩展名**，用于识别媒体、压缩文件、安装包、文档和源代码。
4. **收件箱兜底**，用于处理所有不确定项目。

| 默认文件夹 | 常见内容 | 覆盖参数 |
|------------|----------|----------|
| `00_Inbox_Review` | 有歧义的文件和文件夹 | `-InboxFolder` |
| `01_Work_Career` | 简历、作品集、面试、产品工作、研究 | `-WorkFolder` |
| `02_Learning_Projects` | 课程、作业、论文、毕业项目 | `-LearningFolder` |
| `03_Media_Assets` | 图片、截图、字体、音频、视频 | `-AssetsFolder` |
| `04_Archives_Installers` | 压缩文件、安装包、备份 | `-ArchiveFolder` |
| `05_Code_Projects` | 代码仓库、脚本、源文件 | `-CodeFolder` |

可以把这套分类体系作为起点。请 Agent 重命名分类或调整假设，再在执行前审阅更新后的干跑方案。

---

## 📂 项目结构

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

此 Skill 遵循 [AgentSkills](https://agentskills.io) 文件夹规范，并在 `agents/openai.yaml` 中提供 Codex UI 元数据。

---

## ⚠️ 注意事项

- 建议使用 Windows PowerShell 5.1 或更高版本。
- 脚本只分类顶层项目；普通文件夹内部的内容不会被重新整理。
- 代码项目检测只读取候选目录中的轻量级标记。
- 发生冲突时，完整执行会在创建目标文件夹或移动内容之前停止。
- 锁定项目会被报告，其他没有冲突的移动仍会继续。
- 每次更改所选文件夹或分类名称后，请重新审阅干跑方案。

欢迎提交 Issue 和 Pull Request。

---

<div align="center">

**更从容的工作区，每一步移动仍由你批准。**

<br>

**MIT License** © [okht](https://github.com/okht)

</div>
