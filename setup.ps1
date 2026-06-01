# Script de Instalação/Atualização do Antigravity Agent Template
param(
    [string]$TargetDir = "."
)

$ResolvedTarget = Resolve-Path $TargetDir
Write-Host "Instalando regras e skills do agente em: $ResolvedTarget" -ForegroundColor Cyan

# 1. Copiar AGENTS.md
$SourceAgents = Join-Path $PSScriptRoot "AGENTS.md"
$DestAgents = Join-Path $ResolvedTarget "AGENTS.md"
if (Test-Path $SourceAgents) {
    Copy-Item -Path $SourceAgents -Destination $DestAgents -Force
    Write-Host "[OK] AGENTS.md copiado com sucesso!" -ForegroundColor Green
} else {
    Write-Warning "Arquivo AGENTS.md de origem não encontrado!"
}

# 2. Copiar pasta .agent
$SourceAgentFolder = Join-Path $PSScriptRoot ".agent"
$DestAgentFolder = Join-Path $ResolvedTarget ".agent"
if (Test-Path $SourceAgentFolder) {
    # Garante que a pasta de destino exista
    if (!(Test-Path $DestAgentFolder)) {
        New-Item -ItemType Directory -Path $DestAgentFolder -Force | Out-Null
    }
    Copy-Item -Path "$SourceAgentFolder\*" -Destination $DestAgentFolder -Recurse -Force
    Write-Host "[OK] Habilidades customizadas (.agent/) copiadas com sucesso!" -ForegroundColor Green
} else {
    Write-Warning "Pasta .agent de origem não encontrada!"
}

Write-Host "`nInstalação concluída com sucesso! Abra o projeto no Antigravity para iniciar." -ForegroundColor Green
