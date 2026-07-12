[CmdletBinding()]
param(
  [string]$DesktopPath = [Environment]::GetFolderPath('Desktop'),
  [switch]$Execute,
  [string]$InboxFolder = '00_Inbox_Review',
  [string]$WorkFolder = '01_Work_Career',
  [string]$LearningFolder = '02_Learning_Projects',
  [string]$AssetsFolder = '03_Media_Assets',
  [string]$ArchiveFolder = '04_Archives_Installers',
  [string]$CodeFolder = '05_Code_Projects'
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

if (-not (Test-Path -LiteralPath $DesktopPath -PathType Container)) {
  throw 'The selected folder does not exist or is not a directory.'
}

$root = (Resolve-Path -LiteralPath $DesktopPath).Path
$rootLabel = Split-Path -Leaf $root
if ([string]::IsNullOrWhiteSpace($rootLabel)) {
  $rootLabel = 'selected folder'
}

$folders = [ordered]@{
  Inbox    = $InboxFolder
  Work     = $WorkFolder
  Learning = $LearningFolder
  Assets   = $AssetsFolder
  Archive  = $ArchiveFolder
  Code     = $CodeFolder
}

$managedFolders = @($folders.Values)
$mediaExtensions = @('.png', '.jpg', '.jpeg', '.webp', '.gif', '.bmp', '.svg', '.mp3', '.wav', '.mp4', '.mov', '.mkv')
$archiveExtensions = @('.zip', '.rar', '.7z', '.tar', '.gz', '.exe', '.msi', '.dmg')
$codeExtensions = @('.ps1', '.py', '.js', '.jsx', '.ts', '.tsx', '.java', '.go', '.rs', '.cs', '.cpp', '.c', '.h', '.rb', '.php', '.swift', '.kt', '.sql', '.sh')
$documentExtensions = @('.md', '.doc', '.docx', '.pdf', '.xls', '.xlsx', '.ppt', '.pptx', '.html', '.txt', '.csv')

function Assert-UnderRoot {
  param(
    [string]$Path,
    [string]$Root
  )

  $fullPath = [System.IO.Path]::GetFullPath($Path)
  $fullRoot = [System.IO.Path]::GetFullPath($Root).TrimEnd([System.IO.Path]::DirectorySeparatorChar, [System.IO.Path]::AltDirectorySeparatorChar)
  $rootPrefix = $fullRoot + [System.IO.Path]::DirectorySeparatorChar

  if (($fullPath -ne $fullRoot) -and (-not $fullPath.StartsWith($rootPrefix, [System.StringComparison]::OrdinalIgnoreCase))) {
    throw 'A generated destination escaped the selected root folder.'
  }
}

function Test-CodeProjectDirectory {
  param([System.IO.DirectoryInfo]$Directory)

  $markers = @('.git', 'package.json', 'pyproject.toml', 'requirements.txt', 'Cargo.toml', 'go.mod', 'pom.xml', 'build.gradle', 'Gemfile', 'composer.json')
  foreach ($marker in $markers) {
    if (Test-Path -LiteralPath (Join-Path $Directory.FullName $marker)) {
      return $true
    }
  }

  $projectFiles = @(Get-ChildItem -LiteralPath $Directory.FullName -File -ErrorAction SilentlyContinue | Where-Object {
    $_.Extension -in @('.sln', '.csproj', '.fsproj', '.vbproj', '.xcodeproj')
  })
  return $projectFiles.Count -gt 0
}

function Get-DesktopOrganizerTarget {
  param([System.IO.FileSystemInfo]$Item)

  $name = $Item.Name
  $extension = if ($Item.PSIsContainer) { '' } else { $Item.Extension.ToLowerInvariant() }

  if (($extension -in @('.lnk', '.url')) -or ($name -ieq 'desktop.ini')) { return $null }
  if ($managedFolders -contains $name) { return $null }

  if ($Item.PSIsContainer -and (Test-CodeProjectDirectory -Directory $Item)) { return $folders.Code }
  if ($name -match '(?i)(^|[\s._-])(code|dev|developer|repo|repository|github|gitlab|source|src|script|scripts)([\s._-]|$)') { return $folders.Code }

  if ($name -match '(?i)(resume|curriculum[\s_-]*vitae|portfolio|interview|job[\s_-]*application|internship|career|product|prd|research|简历|求职|作品集|面试|申请|实习|产品|需求|调研)') { return $folders.Work }
  if ($name -match '(?i)(course|class|assignment|homework|thesis|capstone|university|school|lecture|learning|study|课程|作业|论文|毕设|学校|课堂|学习)') { return $folders.Learning }

  if ($Item.PSIsContainer -and $name -match '(?i)(asset|assets|image|images|photo|photos|screenshot|screenshots|font|fonts|media|素材|图片|照片|截图|字体|音频|视频)') { return $folders.Assets }
  if ($Item.PSIsContainer -and $name -match '(?i)(archive|archives|installer|installers|backup|backups|归档|安装包|备份)') { return $folders.Archive }

  if ($mediaExtensions -contains $extension) { return $folders.Assets }
  if ($archiveExtensions -contains $extension) { return $folders.Archive }
  if ($codeExtensions -contains $extension) { return $folders.Code }
  if ($documentExtensions -contains $extension) { return $folders.Inbox }

  return $folders.Inbox
}

$items = @(Get-ChildItem -LiteralPath $root -Force)
$plan = @(
  foreach ($item in $items) {
    $targetName = Get-DesktopOrganizerTarget -Item $item
    if ($null -eq $targetName) { continue }

    $targetDir = Join-Path $root $targetName
    $targetPath = Join-Path $targetDir $item.Name
    Assert-UnderRoot -Path $targetDir -Root $root
    Assert-UnderRoot -Path $targetPath -Root $root

    [pscustomobject]@{
      Type         = if ($item.PSIsContainer) { 'Folder' } else { 'File' }
      Name         = $item.Name
      Source       = $item.FullName
      TargetFolder = $targetName
      TargetDir    = $targetDir
      TargetPath   = $targetPath
      SizeMB       = if ($item.PSIsContainer) { $null } else { [math]::Round($item.Length / 1MB, 2) }
    }
  }
)

Write-Output ('Mode: ' + $(if ($Execute) { 'EXECUTE' } else { 'DRY-RUN' }))
Write-Output ("Root folder: $rootLabel")
Write-Output ("Move candidate count: $($plan.Count)")

$plan | Group-Object TargetFolder | Sort-Object Name | Select-Object Count, Name | Format-Table -AutoSize

if (-not $Execute) {
  Write-Output ''
  Write-Output '=== MOVE PLAN ==='
  $plan | Sort-Object TargetFolder, Type, Name | Select-Object TargetFolder, Type, Name, SizeMB | Format-Table -AutoSize
  Write-Output ''
  Write-Output 'No files were moved. Re-run with -Execute only after user confirmation.'
  exit 0
}

$conflicts = @($plan | Where-Object { Test-Path -LiteralPath $_.TargetPath })
if ($conflicts.Count -gt 0) {
  Write-Output 'Conflicts found. No files were moved.'
  $conflicts | Select-Object Name, TargetFolder | Format-Table -AutoSize
  exit 2
}

$targetFolders = @($plan.TargetFolder | Sort-Object -Unique)
foreach ($targetName in $targetFolders) {
  $targetDir = Join-Path $root $targetName
  Assert-UnderRoot -Path $targetDir -Root $root
  if (-not (Test-Path -LiteralPath $targetDir)) {
    New-Item -ItemType Directory -Path $targetDir | Out-Null
  }
}

$moved = @()
$failed = @()
foreach ($entry in $plan) {
  try {
    Move-Item -LiteralPath $entry.Source -Destination $entry.TargetDir -ErrorAction Stop
    $moved += $entry
  } catch {
    $message = $_.Exception.Message
    if (-not [string]::IsNullOrWhiteSpace($message)) {
      $message = $message.Replace($root, '.')
    }
    $failed += [pscustomobject]@{
      Name   = $entry.Name
      Target = $entry.TargetFolder
      Error  = $message
    }
  }
}

Write-Output ''
Write-Output ("Moved count: $($moved.Count)")
$moved | Group-Object TargetFolder | Sort-Object Name | Select-Object Count, Name | Format-Table -AutoSize

Write-Output ''
Write-Output ("Failed count: $($failed.Count)")
if ($failed.Count -gt 0) {
  $failed | Format-Table -AutoSize
}

Write-Output ''
Write-Output 'Shortcuts and desktop system files were left untouched by design.'
