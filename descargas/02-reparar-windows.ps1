# PixelNexo - Etapa 02: reparar componentes de Windows
# Ejecutar como administrador. Usa herramientas integradas de Microsoft.
$principal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host "Abre PowerShell como administrador y vuelve a ejecutar este archivo." -ForegroundColor Yellow
    Read-Host "Pulsa Enter para salir"
    exit 1
}
$desktop = [Environment]::GetFolderPath("Desktop")
$log = Join-Path $desktop ("PixelNexo-Reparacion-" + (Get-Date -Format "yyyyMMdd-HHmmss") + ".log")
"PIXELNEXO - REPARACION DE WINDOWS" | Set-Content -LiteralPath $log -Encoding UTF8
("Inicio: " + (Get-Date)) | Add-Content -LiteralPath $log
"Este proceso puede tardar. No apagues el equipo." | Add-Content -LiteralPath $log
Write-Host "Se ejecutara DISM /RestoreHealth y despues SFC /scannow." -ForegroundColor Cyan
Write-Host "No se borraran documentos, juegos ni configuraciones personales."
$confirm = Read-Host "Escribe REPARAR para continuar"
if ($confirm -cne "REPARAR") {
    Write-Host "Cancelado. No se hicieron cambios."
    exit 0
}
Write-Host ""
Write-Host "[1/2] Reparando la imagen de Windows con DISM..." -ForegroundColor Cyan
& DISM.exe /Online /Cleanup-Image /RestoreHealth 2>&1 | Tee-Object -FilePath $log -Append
$dismCode = $LASTEXITCODE
Write-Host ""
Write-Host "[2/2] Comprobando archivos protegidos con SFC..." -ForegroundColor Cyan
& sfc.exe /scannow 2>&1 | Tee-Object -FilePath $log -Append
$sfcCode = $LASTEXITCODE
("Codigo de salida DISM: " + $dismCode) | Add-Content -LiteralPath $log
("Codigo de salida SFC: " + $sfcCode) | Add-Content -LiteralPath $log
("Fin: " + (Get-Date)) | Add-Content -LiteralPath $log
Write-Host ""
Write-Host "Proceso terminado. Revisa el resultado y el registro:" -ForegroundColor Green
Write-Host $log
Write-Host "Reinicia Windows si el sistema lo solicita. No se fuerza un reinicio."
Read-Host "Pulsa Enter para cerrar"