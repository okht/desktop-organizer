<div align="center">

# 🧹 desktop-organizer

### *Veja cada movimentação antes que qualquer item seja movido.*

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](../../LICENSE)
[![PowerShell 5.1+](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE?logo=powershell&logoColor=white)](../../skills/desktop-organizer/scripts/desktop-organizer.ps1)
[![Windows](https://img.shields.io/badge/Windows-ready-0078D4?logo=windows&logoColor=white)](../../skills/desktop-organizer/scripts/desktop-organizer.ps1)
[![AgentSkills](https://img.shields.io/badge/AgentSkills-compatible-22C55E)](https://agentskills.io)
[![Stars](https://img.shields.io/github/stars/okht/desktop-organizer?style=social)](https://github.com/okht/desktop-organizer/stargazers)

[![Codex Skill](https://img.shields.io/badge/Codex-Skill-111111)](../../skills/desktop-organizer)
[![Dry-run First](https://img.shields.io/badge/Dry--run-first-2563EB)](#-segurança-por-design)
[![No Deletes](https://img.shields.io/badge/Deletes-never-16A34A)](#-segurança-por-design)
[![Conflict Safe](https://img.shields.io/badge/Conflicts-stop%20before%20moves-F59E0B)](#-segurança-por-design)

<br>

<table>
<tr><td align="left">

🗂️ &nbsp;Documentos, capturas de tela, instaladores, arquivos compactados e projetos de código tomaram conta da sua Área de Trabalho?<br>
👀 &nbsp;Você quer um espaço de trabalho organizado e revisar antecipadamente cada movimentação proposta?<br>
🛡️ &nbsp;Você precisa de uma automação que trate com cuidado arquivos incertos, atalhos e conflitos?

</td></tr>
</table>

### ✨ desktop-organizer transforma a bagunça em um plano que você pode revisar.

**Pasta → plano de simulação → sua aprovação → movimentações seguras → verificação**

<br>

[✨ Destaques](#-destaques) · [⚡ Instalação](#-instalação) · [🚀 Uso](#-uso) · [🎬 Demonstração](#-demonstração) · [🛡 Segurança](#-segurança-por-design) · [🧭 Classificação](#-como-funciona-a-classificação) · [📂 Estrutura](#-estrutura-do-projeto)

[**English**](../../README.md) · [**中文**](README_ZH.md) · [**Español**](README_ES.md) · [**Deutsch**](README_DE.md) · [**日本語**](README_JA.md) · [**Русский**](README_RU.md) · [**Português**](README_PT.md) · [**한국어**](README_KO.md)

</div>

---

## ✨ Destaques

Desktop Organizer é uma skill do Codex que preserva sua privacidade ao organizar o nível superior da Área de Trabalho do Windows ou de outra pasta local.

| Etapa | O que acontece | O que permanece sob seu controle |
|-------|----------------|-----------------------------------|
| 🔎 **Inspecionar** | Lê os itens do nível superior e marcadores leves de projetos | Não faz alterações no sistema de arquivos |
| 🧭 **Classificar** | Propõe seis destinos baseados em finalidade | Itens ambíguos vão para a caixa de revisão |
| 👀 **Visualizar** | Exibe um plano de simulação completo | Nenhum item é movido |
| ✅ **Aprovar** | Aguarda uma confirmação explícita | Requer `-Execute` |
| 📦 **Mover** | Move somente itens sem conflitos | Não exclui nem sobrescreve itens |
| 🔍 **Verificar** | Informa os itens movidos, ignorados e com falha | Itens bloqueados permanecem no lugar |

> **Fluxo principal:** Inspecionar → Planejar → Aprovar → Executar → Verificar

---

## ⚡ Instalação

Dê esta instrução ao seu agente:

> Instale a skill desktop-organizer: `https://github.com/okht/desktop-organizer/tree/main/skills/desktop-organizer`

O agente pode colocar a skill no diretório ativo de skills do Codex. Inicie um novo turno do Codex após a instalação e execute `$desktop-organizer`.

<details>
<summary><b>🛠️ Prefere instalar por conta própria? Abra as etapas do PowerShell</b></summary>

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

Local de instalação:

```text
%USERPROFILE%\.codex\skills\desktop-organizer
```

</details>

---

## 🚀 Uso

Para a sua Área de Trabalho:

> Use `$desktop-organizer` para analisar minha Área de Trabalho, mostrar um plano seguro de organização em modo de simulação e aguardar minha confirmação antes de mover qualquer item.

Para outra pasta:

> Use `$desktop-organizer` em `C:\path\to\folder`. Mostre primeiro o plano de simulação completo e aguarde minha aprovação.

A conversa esperada é curta:

| Etapa | Você ou o agente |
|-------|------------------|
| 1 | O agente inspeciona a pasta selecionada |
| 2 | A skill exibe as contagens por categoria e o mapeamento proposto |
| 3 | Você aprova o plano ou altera a taxonomia |
| 4 | O agente executa novamente o script com `-Execute` |
| 5 | O agente verifica o estado final da pasta |

<details>
<summary><b>⌨️ Executar diretamente o script incluído</b></summary>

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

## 🎬 Demonstração

Considere uma pasta com estes itens:

| Item | Sinal | Destino proposto |
|------|-------|------------------|
| `product-research.pdf` | Palavra-chave de trabalho | `01_Work_Career` |
| `course-notes.docx` | Palavra-chave de aprendizado | `02_Learning_Projects` |
| `screenshot.png` | Extensão de mídia | `03_Media_Assets` |
| `installer.exe` | Extensão de instalador | `04_Archives_Installers` |
| `sample-app/` com `package.json` | Marcador de código | `05_Code_Projects` |
| `meeting-notes.pdf` | Documento ambíguo | `00_Inbox_Review` |
| `project-shortcut.lnk` | Atalho | Permanece intocado |

A primeira execução permanece em modo somente leitura:

```text
Mode: DRY-RUN
Move candidate count: 6

No files were moved. Re-run with -Execute only after user confirmation.
```

---

## 🛡 Segurança por design

| Proteção | Comportamento |
|----------|---------------|
| 👀 **Simulação primeiro** | O modo padrão exibe apenas um plano |
| ✅ **Aprovação explícita** | A movimentação requer uma execução separada com `-Execute` |
| 🗑️ **Sem exclusão** | O script incluído não contém operações de exclusão |
| 🚫 **Sem sobrescrita** | Qualquer conflito no destino interrompe a execução antes do início das movimentações |
| 🔗 **Proteção de atalhos** | `.lnk`, `.url` e `desktop.ini` permanecem intactos |
| 📥 **Destino alternativo seguro** | Itens desconhecidos vão para `00_Inbox_Review` |
| 📍 **Limite da raiz** | Os destinos gerados devem permanecer dentro da pasta selecionada |
| 🔒 **Tratamento de itens bloqueados** | As falhas são informadas; itens bloqueados permanecem no lugar |

A skill pública contém apenas regras genéricas: não inclui nomes de usuário, nomes de arquivos privados, nomes de projetos, credenciais ou caminhos absolutos específicos de uma máquina. O script do PowerShell incluído realiza operações no sistema de arquivos local e não faz solicitações de rede.

---

## 🧭 Como funciona a classificação

O script verifica sinais reutilizáveis nesta ordem:

1. **Marcadores de projeto** como `.git`, `package.json`, `pyproject.toml`, `Cargo.toml` e arquivos de solução.
2. **Palavras-chave genéricas** para trabalho, aprendizado, mídia, arquivos compactados e código.
3. **Extensões de arquivo** para mídia, arquivos compactados, instaladores, documentos e código-fonte.
4. **Destino alternativo na caixa de revisão** para qualquer item incerto.

| Pasta padrão | Conteúdo típico | Parâmetro de substituição |
|--------------|-----------------|---------------------------|
| `00_Inbox_Review` | Arquivos e pastas ambíguos | `-InboxFolder` |
| `01_Work_Career` | Currículos, portfólios, entrevistas, trabalho de produto e pesquisa | `-WorkFolder` |
| `02_Learning_Projects` | Cursos, tarefas, teses e projetos finais | `-LearningFolder` |
| `03_Media_Assets` | Imagens, capturas de tela, fontes, áudio e vídeo | `-AssetsFolder` |
| `04_Archives_Installers` | Arquivos compactados, instaladores e backups | `-ArchiveFolder` |
| `05_Code_Projects` | Repositórios, scripts e arquivos de código-fonte | `-CodeFolder` |

Use a taxonomia como ponto de partida. Peça ao agente para renomear categorias ou revisar as premissas e, em seguida, confira a simulação atualizada antes da execução.

---

## 📂 Estrutura do projeto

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

A skill segue a convenção de pastas do [AgentSkills](https://agentskills.io) e inclui metadados da interface do Codex em `agents/openai.yaml`.

---

## ⚠️ Observações

- Recomenda-se o Windows PowerShell 5.1 ou uma versão mais recente.
- O script classifica somente itens do nível superior; o conteúdo das pastas comuns permanece intacto.
- A detecção de projetos de código lê apenas marcadores leves localizados diretamente dentro de cada diretório candidato.
- Um conflito interrompe toda a execução antes da criação das pastas de destino ou do início das movimentações.
- Um item bloqueado é informado enquanto as demais movimentações sem conflitos continuam.
- Revise a simulação sempre que alterar a pasta selecionada ou os nomes das categorias.

Contribuições por meio de issues e pull requests são bem-vindas.

---

<div align="center">

**Um espaço de trabalho mais tranquilo, com cada movimentação sob sua aprovação.**

<br>

**Licença MIT** © [okht](https://github.com/okht)

</div>
