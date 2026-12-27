# Controlla se questo PC e' pronto per usare gli agenti. Legge soltanto: non installa e non modifica nulla.
# Uso, dalla cartella della libreria:
#   powershell -ExecutionPolicy Bypass -File .\configurazione\controlla-ambiente.ps1
# Testo senza lettere accentate: Windows PowerShell 5.1 le mostrerebbe male.

$ErrorActionPreference = 'Continue'
$script:mancanti = 0

function Write-Esito($stato, $nome, $dettaglio) {
    $colore = @{ 'OK' = 'Green'; 'MANCA' = 'Red'; 'FACOLT.' = 'Yellow' }[$stato]
    Write-Host ('[{0,-7}] ' -f $stato) -ForegroundColor $colore -NoNewline
    Write-Host ('{0,-24} {1}' -f $nome, $dettaglio)
    if ($stato -eq 'MANCA') { $script:mancanti++ }
}

function Get-Uscita($comando, $argomenti) {
    # Prima riga scritta dal comando, oppure $null se il comando non c'e' o fallisce.
    if (-not (Get-Command $comando -ErrorAction SilentlyContinue)) { return $null }
    try { $righe = & $comando @argomenti 2>$null } catch { return $null }
    if ($LASTEXITCODE -ne 0) { return $null }
    return ($righe | Select-Object -First 1)
}

Write-Host "`nNecessari per usare gli agenti con eco"

$claude = Get-Uscita 'claude' @('--version')
if ($claude) { Write-Esito 'OK' 'Claude Code' $claude }
else { Write-Esito 'MANCA' 'Claude Code' 'guida, passo 2' }

$python = $null
foreach ($prova in @(@('py', '-3'), @('python'))) {
    $argomenti = @($prova | Select-Object -Skip 1) + @('-c', 'import sys; print(sys.version.split()[0]); sys.exit(sys.version_info < (3, 9))')
    $python = Get-Uscita $prova[0] $argomenti
    if ($python) { break }
}
if ($python) { Write-Esito 'OK' 'Python 3.9+' $python }
else { Write-Esito 'MANCA' 'Python 3.9+' 'guida, passo 4' }

if (Get-Command 'eco.cmd' -ErrorAction SilentlyContinue) { Write-Esito 'OK' 'Comando eco' (Get-Command 'eco.cmd').Source }
else { Write-Esito 'MANCA' 'Comando eco' 'guida, passo 6 (oppure usa .\strumenti\eco.cmd)' }

Write-Host "`nConsigliati"

$git = Get-Uscita 'git' @('--version')
if ($git) { Write-Esito 'OK' 'Git' $git }
else { Write-Esito 'FACOLT.' 'Git' 'guida, passo 3. Serve per scaricare e aggiornare la libreria' }

$note = $false
$bm = Get-Uscita 'basic-memory' @('--version')
if ($bm) {
    Write-Esito 'OK' 'Basic Memory' $bm
    $progetti = (& basic-memory tool project-list 2>$null) -join "`n"
    $note = $progetti -match '(?m)^- note( |$)'
    if ($note) { Write-Esito 'OK' 'Progetto "note"' 'presente' }
    else { Write-Esito 'FACOLT.' 'Progetto "note"' 'guida, passo 8' }
}
else { Write-Esito 'FACOLT.' 'Basic Memory' 'guida, passo 8' }

$cartella = if ($env:CLAUDE_CONFIG_DIR) { $env:CLAUDE_CONFIG_DIR } else { Join-Path $HOME '.claude' }
$istruzioni = Join-Path $cartella 'CLAUDE.md'
if ((Test-Path $istruzioni) -and (Select-String -Path $istruzioni -Pattern 'progetto `note`' -SimpleMatch -Quiet)) {
    Write-Esito 'OK' 'Istruzioni personali' 'indicano il progetto note'
}
else { Write-Esito 'FACOLT.' 'Istruzioni personali' 'guida, passo 9: manca la riga sul progetto note' }

if ($claude) {
    foreach ($server in 'basic-memory', 'context7') {
        & claude mcp get $server *> $null
        if ($LASTEXITCODE -eq 0) { Write-Esito 'OK' "Connettore $server" 'registrato in Claude Code' }
        else { Write-Esito 'FACOLT.' "Connettore $server" 'non registrato con questo nome (guida, passi 8 e 10)' }
    }
}

if ($script:mancanti) { Write-Host "`nMancano $($script:mancanti) elementi necessari." -ForegroundColor Red; exit 1 }
Write-Host "`nIl necessario c'e'. Per iniziare: eco chat project-director" -ForegroundColor Green
exit 0
