<#
.SYNOPSIS
Создаёт изолированную копию проекта, когда встроенный инструмент OpenCode
worktree_create не может найти git в PATH.

Использование:
  & .\.opencode\skills\agentforge\scripts\create-worktree.ps1 -Name forge-demo-total
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$Name
)

$ErrorActionPreference = "Stop"

$git = & (Join-Path $PSScriptRoot 'find-git.ps1')
if (-not $git) { throw "git.exe не найден" }

# Корень проекта ищем вверх от скилла по наличию .opencode — так скрипт
# работает и в клоне AgentForge, и после копирования одной папки .opencode
# в любой другой проект.
$project = $PSScriptRoot
while ($project -and -not (Test-Path -LiteralPath (Join-Path $project '.opencode'))) {
    $project = Split-Path -Parent $project
}
if (-not $project) { throw "Не найден корень проекта с каталогом .opencode" }

$target = Join-Path $project (Join-Path '.worktrees' $Name)
$branch = $Name

& $git -C $project worktree add -b $branch $target HEAD
if ($LASTEXITCODE -ne 0) {
    throw "Не удалось создать worktree $Name"
}

Write-Output $target
