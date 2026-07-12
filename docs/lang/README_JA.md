<div align="center">

# 🧹 desktop-organizer

### *移動する前に、すべての操作を確認。*

[![ライセンス：MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](../../LICENSE)
[![PowerShell 5.1+](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE?logo=powershell&logoColor=white)](../../skills/desktop-organizer/scripts/desktop-organizer.ps1)
[![Windows](https://img.shields.io/badge/Windows-ready-0078D4?logo=windows&logoColor=white)](../../skills/desktop-organizer/scripts/desktop-organizer.ps1)
[![AgentSkills](https://img.shields.io/badge/AgentSkills-compatible-22C55E)](https://agentskills.io)
[![Stars](https://img.shields.io/github/stars/okht/desktop-organizer?style=social)](https://github.com/okht/desktop-organizer/stargazers)

[![Codex Skill](https://img.shields.io/badge/Codex-Skill-111111)](../../skills/desktop-organizer)
[![ドライラン優先](https://img.shields.io/badge/Dry--run-first-2563EB)](#-安全設計)
[![削除なし](https://img.shields.io/badge/Deletes-never-16A34A)](#-安全設計)
[![競合を安全に処理](https://img.shields.io/badge/Conflicts-stop%20before%20moves-F59E0B)](#-安全設計)

<br>

<table>
<tr><td align="left">

🗂️ &nbsp;ドキュメント、スクリーンショット、インストーラー、アーカイブ、コードプロジェクトでデスクトップが埋まっていませんか？<br>
👀 &nbsp;ワークスペースを整理しつつ、提案された移動を一つずつ事前に確認したいですか？<br>
🛡️ &nbsp;不確かなファイル、ショートカット、競合を慎重に扱う自動化が必要ですか？

</td></tr>
</table>

### ✨ desktop-organizer が散らかったファイルを確認可能な整理プランに変えます。

**フォルダー → ドライランプラン → 承認 → 安全な移動 → 検証**

<br>

[✨ 特長](#-特長) · [⚡ インストール](#-インストール) · [🚀 使い方](#-使い方) · [🎬 デモ](#-デモ) · [🛡 安全設計](#-安全設計) · [🧭 分類の仕組み](#-分類の仕組み) · [📂 プロジェクト構成](#-プロジェクト構成)

[**English**](../../README.md) · [**中文**](README_ZH.md) · [**Español**](README_ES.md) · [**Deutsch**](README_DE.md) · [**日本語**](README_JA.md) · [**Русский**](README_RU.md) · [**Português**](README_PT.md) · [**한국어**](README_KO.md)

</div>

---

## ✨ 特長

Desktop Organizer は、Windows デスクトップの最上位階層や任意のローカルフォルダーを整理する、プライバシーに配慮した Codex Skill です。

| 段階 | 実行内容 | ユーザーが管理できること |
|------|----------|--------------------------|
| 🔎 **検査** | 最上位の項目と軽量なプロジェクトマーカーを読み取る | ファイルシステムを変更しない |
| 🧭 **分類** | 用途別の移動先を 6 つ提案する | 判断が難しい項目は確認用受信箱に入る |
| 👀 **プレビュー** | 完全なドライランプランを表示する | 何も移動しない |
| ✅ **承認** | 明示的な確認を待つ | `-Execute` が必要 |
| 📦 **移動** | 競合のない項目だけを移動する | 削除も上書きもしない |
| 🔍 **検証** | 移動済み、スキップ、失敗した項目を報告する | ロック中の項目は元の場所に残る |

> **基本ループ：** 検査 → 計画 → 承認 → 実行 → 検証

---

## ⚡ インストール

Agent に次の一文を渡してください：

> desktop-organizer Skill をインストールしてください：`https://github.com/okht/desktop-organizer/tree/main/skills/desktop-organizer`

Agent は、使用中の Codex skills ディレクトリに Skill を配置できます。インストール後に新しい Codex ターンを開始し、`$desktop-organizer` を呼び出してください。

<details>
<summary><b>🛠️ 自分でインストールする場合は、PowerShell の手順を開く</b></summary>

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

インストール先：

```text
%USERPROFILE%\.codex\skills\desktop-organizer
```

</details>

---

## 🚀 使い方

デスクトップの場合：

> `$desktop-organizer` でデスクトップをスキャンし、安全なドライラン整理プランを表示してください。何かを移動する前に、私の確認を待ってください。

別のフォルダーの場合：

> `C:\path\to\folder` で `$desktop-organizer` を使用してください。最初に完全なドライランプランを表示し、私の承認を待ってください。

想定される会話は短くまとまります：

| 手順 | ユーザーまたは Agent の操作 |
|------|-----------------------------|
| 1 | Agent が選択したフォルダーを検査する |
| 2 | Skill がカテゴリーごとの件数と提案された対応関係を表示する |
| 3 | ユーザーがプランを承認するか、分類体系を変更する |
| 4 | Agent が `-Execute` を付けてスクリプトを再実行する |
| 5 | Agent が整理後のフォルダー状態を検証する |

<details>
<summary><b>⌨️ 付属スクリプトを直接実行する</b></summary>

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

## 🎬 デモ

次の項目を含むフォルダーを例にします：

| 項目 | 判定シグナル | 提案される移動先 |
|------|--------------|------------------|
| `product-research.pdf` | 仕事用キーワード | `01_Work_Career` |
| `course-notes.docx` | 学習用キーワード | `02_Learning_Projects` |
| `screenshot.png` | メディア拡張子 | `03_Media_Assets` |
| `installer.exe` | インストーラー拡張子 | `04_Archives_Installers` |
| `package.json` を含む `sample-app/` | コードマーカー | `05_Code_Projects` |
| `meeting-notes.pdf` | 判断が難しいドキュメント | `00_Inbox_Review` |
| `project-shortcut.lnk` | ショートカット | そのまま残す |

初回実行は読み取り専用です：

```text
Mode: DRY-RUN
Move candidate count: 6

No files were moved. Re-run with -Execute only after user confirmation.
```

---

## 🛡 安全設計

| ガードレール | 動作 |
|--------------|------|
| 👀 **ドライラン優先** | デフォルトモードではプランだけを表示する |
| ✅ **明示的な承認** | 移動には `-Execute` を付けた別の実行が必要 |
| 🗑️ **削除なし** | 付属スクリプトに削除処理は含まれない |
| 🚫 **上書きなし** | 移動開始前に、移動先の競合が一つでもあれば実行を停止する |
| 🔗 **ショートカットの保護** | `.lnk`、`.url`、`desktop.ini` はそのまま残す |
| 📥 **安全なフォールバック** | 不明な項目は `00_Inbox_Review` に入る |
| 📍 **ルート境界** | 生成する移動先は選択したフォルダーの配下に限定する |
| 🔒 **ロック項目の処理** | 失敗を報告し、ロック中の項目は元の場所に残す |

公開 Skill に含まれるのは汎用ルールだけです。ユーザー名、個人用ファイル名、プロジェクト名、認証情報、マシン固有の絶対パスは含まれていません。付属の PowerShell スクリプトはローカルファイルシステムだけを操作し、ネットワークリクエストを送信しません。

---

## 🧭 分類の仕組み

スクリプトは、再利用可能なシグナルを次の順序で確認します：

1. `.git`、`package.json`、`pyproject.toml`、`Cargo.toml`、ソリューションファイルなどの **プロジェクトマーカー**。
2. 仕事、学習、メディア、アーカイブ、コードを識別する **汎用キーワード**。
3. メディア、アーカイブ、インストーラー、ドキュメント、ソースコードを識別する **ファイル拡張子**。
4. 判断が難しい項目を受け入れる **受信箱フォールバック**。

| デフォルトフォルダー | 主な内容 | 上書き用パラメーター |
|----------------------|----------|----------------------|
| `00_Inbox_Review` | 判断が難しいファイルとフォルダー | `-InboxFolder` |
| `01_Work_Career` | 履歴書、ポートフォリオ、面接、プロダクト業務、調査 | `-WorkFolder` |
| `02_Learning_Projects` | 講座、課題、論文、卒業制作 | `-LearningFolder` |
| `03_Media_Assets` | 画像、スクリーンショット、フォント、音声、動画 | `-AssetsFolder` |
| `04_Archives_Installers` | アーカイブ、インストーラー、バックアップ | `-ArchiveFolder` |
| `05_Code_Projects` | リポジトリ、スクリプト、ソースファイル | `-CodeFolder` |

この分類体系は出発点として利用できます。Agent にカテゴリー名や前提の変更を依頼し、実行前に更新後のドライランを確認してください。

---

## 📂 プロジェクト構成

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

この Skill は [AgentSkills](https://agentskills.io) のフォルダー規約に準拠し、`agents/openai.yaml` に Codex UI メタデータを収録しています。

---

## ⚠️ 注意事項

- Windows PowerShell 5.1 以降を推奨します。
- スクリプトが分類するのは最上位階層の項目だけです。通常のフォルダー内部は整理しません。
- コードプロジェクトの検出では、候補ディレクトリ直下の軽量なマーカーだけを読み取ります。
- 競合が発生すると、移動先フォルダーの作成や移動の開始前に実行全体を停止します。
- ロック中の項目は報告され、競合のない他の移動は続行します。
- 選択するフォルダーやカテゴリー名を変更した場合は、毎回ドライランを確認してください。

Issue と Pull Request を歓迎します。

---

<div align="center">

**すべての移動を自分で承認できる、穏やかなワークスペースへ。**

<br>

**MIT License** © [okht](https://github.com/okht)

</div>
