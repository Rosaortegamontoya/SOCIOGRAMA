$ErrorActionPreference = 'Stop'
$log = Join-Path $env:TEMP 'sociograma_instalacion.txt'
Start-Transcript -Path $log -Force | Out-Null
try {
  $src  = Split-Path -Parent $MyInvocation.MyCommand.Path
  $dest = Join-Path $env:LOCALAPPDATA 'SociogramaCEIP'
  New-Item -ItemType Directory -Force -Path $dest | Out-Null
  foreach ($f in 'Sociograma_CEIP_v2.html','sociograma.ico','Abrir_Sociograma.vbs') {
    Copy-Item -LiteralPath (Join-Path $src $f) -Destination $dest -Force
    Unblock-File -LiteralPath (Join-Path $dest $f) -ErrorAction SilentlyContinue
  }
  $vbs = Join-Path $dest 'Abrir_Sociograma.vbs'
  $ico = Join-Path $dest 'sociograma.ico'
  $wscript = Join-Path $env:WINDIR 'System32\wscript.exe'
  $ws = New-Object -ComObject WScript.Shell
  $desk = [Environment]::GetFolderPath('Desktop')
  $menu = [Environment]::GetFolderPath('Programs')
  $nombre = 'Sociograma CEIP Alcazar y Serrano.lnk'
  # borrar accesos directos antiguos (version anterior)
  foreach ($d in @($desk,$menu)) { Get-ChildItem -LiteralPath $d -Filter 'Sociograma CEIP*.lnk' -ErrorAction SilentlyContinue | Remove-Item -Force -ErrorAction SilentlyContinue }
  foreach ($d in @($desk,$menu)) {
    $lnk = $ws.CreateShortcut((Join-Path $d $nombre))
    $lnk.TargetPath = $wscript
    $lnk.Arguments = '"' + $vbs + '"'
    $lnk.WorkingDirectory = $dest
    $lnk.IconLocation = $ico + ',0'
    $lnk.Description = 'Sociograma - CEIP Alcazar y Serrano - Orientacion educativa'
    $lnk.Save()
    Write-Host ('Acceso directo creado en: ' + $d)
  }
  Write-Host ''
  Write-Host 'Sociograma instalado correctamente.' -ForegroundColor Green
  Write-Host 'Abre el icono "Sociograma CEIP Alcazar y Serrano" del Escritorio.'
  Write-Host ''
  $r = Read-Host 'Quieres abrirlo ahora? (S/N)'
  if ($r -match '^[sS]') { Start-Process -FilePath $wscript -ArgumentList ('"' + $vbs + '"') }
}
catch {
  Write-Host ''
  Write-Host ('ERROR: ' + $_.Exception.Message) -ForegroundColor Red
  Write-Host ('Envia a orientacion el archivo: ' + $log)
  Read-Host 'Pulsa Intro para cerrar'
}
finally { Stop-Transcript | Out-Null }
