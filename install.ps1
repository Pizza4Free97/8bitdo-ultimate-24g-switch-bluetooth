# Guided installer for the 8BitDo Ultimate 2.4G (81HA) Switch Bluetooth patch.
# It only swaps the firmware file cached by the official updater, then puts the original back.
# It never writes to the controller, downloads nothing and does not need administrator rights.
param([string]$UpdaterFolder = '', [switch]$NoLaunch)
$ErrorActionPreference = 'Stop'
$ExeName = '8BitDo Firmware Updater.exe'
$It = (Get-UICulture).TwoLetterISOLanguageName -eq 'it'

function T([string]$en, [string]$it) { if ($script:It) { $it } else { $en } }
function Say([string]$text, [string]$color = 'Gray') { Write-Host $text -ForegroundColor $color }
function Get-Sha([byte[]]$bytes) {
    $h = [Security.Cryptography.SHA256]::Create()
    try { ([BitConverter]::ToString($h.ComputeHash($bytes)) -replace '-', '').ToLower() } finally { $h.Dispose() }
}
function Get-FileSha([string]$path) { Get-Sha ([IO.File]::ReadAllBytes($path)) }
function Wait-Enter([string]$text) { [void](Read-Host $text) }

function Find-Dat([string]$folder, [string[]]$hashes) {
    $dir = Join-Path $folder 'updateFile'
    if (-not (Test-Path -LiteralPath $dir)) { return $null }
    foreach ($f in Get-ChildItem -LiteralPath $dir -File) {
        if ($f.Length -eq $script:Patch.size -and $hashes -contains (Get-FileSha $f.FullName)) { return $f.FullName }
    }
}

function Find-Updater {
    $found = @()
    $found += Get-Process -Name '8BitDo Firmware Updater' -ErrorAction SilentlyContinue | ForEach-Object { if ($_.Path) { Split-Path $_.Path } }
    $places = @((Join-Path $HOME 'Downloads'), [Environment]::GetFolderPath('Desktop'), [Environment]::GetFolderPath('MyDocuments'))
    $places += Get-ChildItem -LiteralPath $HOME -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -match '8bitdo' } | ForEach-Object FullName
    foreach ($p in $places | Where-Object { $_ -and (Test-Path -LiteralPath $_) } | Select-Object -Unique) {
        $found += Get-ChildItem -LiteralPath $p -Filter $ExeName -File -Recurse -Depth 4 -ErrorAction SilentlyContinue | ForEach-Object DirectoryName
    }
    $found = @($found | Select-Object -Unique)
    foreach ($f in $found) { if (Find-Dat $f @($script:Patch.sha256_official, $script:Patch.sha256_patched)) { return $f } }
    if ($found.Count) { return $found[0] }
    Say (T "I could not find the 8BitDo updater. Choose the folder that contains '$ExeName'." "Non trovo il programma 8BitDo. Scegli la cartella che contiene '$ExeName'.") Yellow
    Add-Type -AssemblyName System.Windows.Forms
    $d = New-Object Windows.Forms.FolderBrowserDialog
    if ($d.ShowDialog() -eq 'OK') { return $d.SelectedPath }
    throw (T 'No folder chosen.' 'Nessuna cartella scelta.')
}

# Path is empty when the updater runs as administrator and this script does not: treat it as open.
function Wait-UpdaterClosed([string]$folder) {
    while (Get-Process -Name '8BitDo Firmware Updater' -ErrorAction SilentlyContinue | Where-Object { -not $_.Path -or (Split-Path $_.Path) -eq $folder }) {
        Wait-Enter (T 'Close the 8BitDo updater, then press ENTER' 'Chiudi il programma 8BitDo, poi premi INVIO')
    }
}

function Restore-Official([string]$dat, [string]$backup) {
    if ((Get-FileSha $backup) -ne $script:Patch.sha256_official) { throw (T "The backup is damaged: $backup" "La copia di sicurezza è rovinata: $backup") }
    while ($true) {
        try { Copy-Item -LiteralPath $backup -Destination $dat -Force; break }
        catch { Wait-Enter (T 'The file is in use. Close the 8BitDo updater, then press ENTER' 'Il file è in uso. Chiudi il programma 8BitDo, poi premi INVIO') }
    }
    if ((Get-FileSha $dat) -ne $script:Patch.sha256_official) { throw (T 'The official file was not restored correctly.' 'Il file ufficiale non è stato ripristinato correttamente.') }
    Say (T 'OK: the updater contains the official firmware again.' 'OK: il programma 8BitDo contiene di nuovo il firmware ufficiale.') Green
}

function Test-BootMode {
    [bool](Get-CimInstance Win32_PnPEntity -Filter "DeviceID LIKE 'USB\\VID_2DC8&PID_3208%'" -ErrorAction SilentlyContinue)
}

$code = 0
try {
    $Patch = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'patch_v204.json') -Raw -Encoding UTF8 | ConvertFrom-Json
    Say ''
    Say '  8BitDo Ultimate 2.4G (81HA) -> Nintendo Switch, Bluetooth' Cyan
    Say (T '  Unofficial and experimental. You use it at your own risk.' '  Non ufficiale e sperimentale. Lo usi a tuo rischio.') Yellow
    Say ''

    $folder = if ($UpdaterFolder) { $UpdaterFolder } else { Find-Updater }
    $folder = (Resolve-Path -LiteralPath $folder).ProviderPath.TrimEnd('\')
    Say ((T 'Updater folder: ' 'Cartella del programma: ') + $folder)
    $backupDir = Join-Path $folder 'switch_bt_backup'
    $backup = Join-Path $backupDir 'official_v204.dat'

    # A previous run was interrupted: put the official file back before anything else.
    $dat = Find-Dat $folder @($Patch.sha256_patched)
    if ($dat) {
        Say (T 'The updater still contains the modified file from an earlier run.' 'Nel programma è rimasto il file modificato di una prova precedente.') Yellow
        if (-not (Test-Path -LiteralPath $backup)) { throw (T "No official backup found in $backupDir" "Manca la copia ufficiale in $backupDir") }
        Wait-UpdaterClosed $folder
        Restore-Official $dat $backup
    }

    $dat = Find-Dat $folder @($Patch.sha256_official)
    if (-not $dat) {
        throw (T 'The official 2.04 firmware is not in the updater yet. Do step 1 of the guide first: install the official 2.04 once.' 'Il firmware ufficiale 2.04 non è ancora nel programma. Fai prima il passo 1 della guida: installa una volta la 2.04 ufficiale.')
    }
    Say (T 'OK: official 2.04 firmware found and verified.' 'OK: firmware ufficiale 2.04 trovato e verificato.') Green

    Say ''
    Say (T 'ONLY for the Ultimate 2.4G Wireless, model 81HA, with the X/D slider.' 'SOLO per Ultimate 2.4G Wireless, modello 81HA, con selettore X/D.') Yellow
    $answer = Read-Host (T 'Is this your controller? Type YES to continue' 'È il tuo controller? Scrivi SI per continuare')
    if ($answer.Trim() -notmatch '^(yes|si|sì)$') { Say (T 'Cancelled. Nothing was changed.' 'Annullato. Non è stato cambiato nulla.'); exit 0 }

    # Build the patched file in memory and check it before writing anything.
    [byte[]]$data = [IO.File]::ReadAllBytes($dat)
    foreach ($c in $Patch.changes) {
        for ($i = 0; $i -lt $c.new.Length; $i += 2) { $data[$c.offset + $i / 2] = [Convert]::ToByte($c.new.Substring($i, 2), 16) }
    }
    if ((Get-Sha $data) -ne $Patch.sha256_patched) { throw (T 'The patched file is not the tested one. Nothing was changed.' 'Il file modificato non è quello provato. Non è stato cambiato nulla.') }

    Wait-UpdaterClosed $folder
    [void](New-Item -ItemType Directory -Force -Path $backupDir)
    Copy-Item -LiteralPath $dat -Destination $backup -Force
    if ((Get-FileSha $backup) -ne $Patch.sha256_official) { throw (T 'Backup failed. Nothing was changed.' 'Copia di sicurezza non riuscita. Non è stato cambiato nulla.') }

    try {
        [IO.File]::WriteAllBytes($dat, $data)
        if ((Get-FileSha $dat) -ne $Patch.sha256_patched) { throw (T 'The modified file was not written correctly.' 'Il file modificato non è stato scritto correttamente.') }
        Say (T 'OK: modified firmware ready.' 'OK: firmware modificato pronto.') Green
        Say ''
        Say (T 'NOW, WITHOUT CLOSING THIS WINDOW:' 'ORA, SENZA CHIUDERE QUESTA FINESTRA:') Cyan
        Say (T '1. Turn the controller off: hold HOME for about 8 seconds.' '1. Spegni il controller: tieni premuto HOME per circa 8 secondi.') White
        Say (T '2. Hold ONLY L1 + R1, plug in the USB cable, release after 2 seconds.' '2. Tieni premuti SOLO L1 + R1, collega il cavo USB, rilascia dopo 2 secondi.') White
        while ($true) {
            $r = Read-Host (T 'Press ENTER when done (type S to skip the check)' "Premi INVIO quando hai fatto (scrivi S per saltare il controllo)")
            if ($r.Trim() -match '^s$') { break }
            if (Test-BootMode) { Say (T 'OK: controller in update mode.' 'OK: controller in modalità aggiornamento.') Green; break }
            Say (T 'Not detected. Unplug it, turn it off and try again, also on another USB port.' "Non rilevato. Scollegalo, spegnilo e riprova, anche con un'altra porta USB.") Yellow
        }
        if (-not $NoLaunch) { Start-Process -FilePath (Join-Path $folder $ExeName) -WorkingDirectory $folder }
        Say (T '3. In the 8BitDo updater choose "Ultimate 2.4g", then V2.04, and update.' '3. Nel programma 8BitDo scegli "Ultimate 2.4g", poi V2.04, e aggiorna.') White
        Say (T '   It shows 2.04 as usual. Do not unplug the cable until it has finished.' '   Mostra 2.04 come sempre. Non scollegare il cavo finché non ha finito.') White
        Wait-Enter (T 'Press ENTER only when the update has finished' "Premi INVIO solo quando l'aggiornamento è finito")
    }
    finally { Restore-Official $dat $backup }

    Say ''
    Say (T 'DONE. How to connect to the Switch:' 'FATTO. Per collegarti alla Switch:') Cyan
    Say (T '1. Slider on D: hold PROFILE about 5 seconds until ONE vibration.' '1. Selettore su D: tieni PROFILE circa 5 secondi, fino a UNA vibrazione.') White
    Say (T '2. Slider on X.' '2. Selettore su X.') White
    Say (T '3. Switch: Controllers > Change Grip/Order, then hold STAR about 3 seconds.' '3. Switch: Controller > Cambia impugnatura/ordine, poi tieni la STELLA circa 3 secondi.') White
}
catch {
    Say ''
    Say ('STOP: ' + $_.Exception.Message) Red
    $code = 1
}
exit $code
