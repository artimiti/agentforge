<#
.SYNOPSIS
Создаёт изолированную копию проекта, когда встроенный инструмент OpenCode
worktree_create не может найти git в PATH.

Использование:
  & .\scripts\create-worktree.ps1 -Name forge-demo-total
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$Name
)

$ErrorActionPreference = "Stop"

$git = & (Join-Path $PSScriptRoot 'find-git.ps1')
if (-not $git) { throw "git.exe не найден" }

$project = Split-Path -Parent $PSScriptRoot
$target = Join-Path $project (Join-Path '.worktrees' $Name)
$branch = $Name

& $git -C $project worktree add -b $branch $target HEAD
if ($LASTEXITCODE -ne 0) {
    throw "Не удалось создать worktree $Name"
}

Write-Output $target
