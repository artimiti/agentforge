<#
.SYNOPSIS
Находит git.exe и печатает путь. Используется перед созданием worktree.

Порядок:
1. $env:AGENTFORGE_GIT (если задан и файл существует)
2. git из PATH
3. известные портативные размещения
#>
$ErrorActionPreference = "Stop"

if ($env:AGENTFORGE_GIT -and (Test-Path -LiteralPath $env:AGENTFORGE_GIT)) {
    Write-Output $env:AGENTFORGE_GIT
    exit 0
}

$inPath = Get-Command git.exe -ErrorAction SilentlyContinue
if ($inPath) {
    Write-Output $inPath.Source
    exit 0
}

$candidates = @(
    'D:\Portable\PortableApps\PortableGit\cmd\git.exe',
    'D:\Portable\PortableApps\Git\cmd\git.exe',
    'C:\Program Files\Git\cmd\git.exe',
    'C:\Program Files (x86)\Git\cmd\git.exe'
)

foreach ($candidate in $candidates) {
    if (Test-Path -LiteralPath $candidate) {
        Write-Output $candidate
        exit 0
    }
}

Write-Error "git.exe не найден. Укажите путь через AGENTFORGE_GIT."
exit 1
