# PixelNexo - Etapa 03: limpieza prudente de temporales del usuario
# Solo analiza TEMP del usuario actual y solo borra archivos con mas de 14 dias.
$ErrorActionPreference = "Continue"
$tempPath = $env:TEMP
if ([string]::IsNullOrWhiteSpace($tempPath) -or -not (Test-Path -LiteralPath $tempPath -PathType Container)) {
    Write-Host "No se encontro la carpeta TEMP del usuario. No se hizo ningun cambio." -ForegroundColor Yellow
    exit 1
}
$cutoff = (Get-Date).AddDays(-14)
Write-Host ("Carpeta que se revisara: " + $tempPath)
Write-Host "Criterio: solo archivos de mas de 14 dias. No se toca Descargas, Documentos, juegos ni navegadores."
$files = @(Get-ChildItem -LiteralPath $tempPath -File -Recurse -Force -ErrorAction SilentlyContinue | Where-Object { $_.LastWriteTime -lt $cutoff })
$totalBytes = ($files | Measure-Object -Property Length -Sum).Sum
if ($null -eq $totalBytes) { $totalBytes = 0 }
$sizeMB = [math]::Round($totalBytes / 1MB, 1)
Write-Host ("Archivos candidatos: " + $files.Count)
Write-Host ("Espacio potencial: " + $sizeMB + " MB")
Write-Host "Windows puede tener archivos temporales bloqueados; esos se omitiran."
$answer = Read-Host "Para borrar solamente esos archivos escribe LIMPIAR"
if ($answer -cne "LIMPIAR") {
    Write-Host "Cancelado. No se borro nada."
    exit 0
}
$deleted = 0
$failed = 0
foreach ($file in $files) {
    try {
        Remove-Item -LiteralPath $file.FullName -Force -ErrorAction Stop
        $deleted++
    } catch { $failed++ }
}
Write-Host ""
Write-Host ("Archivos eliminados: " + $deleted) -ForegroundColor Green
Write-Host ("Archivos omitidos/bloqueados: " + $failed)
Write-Host "No se vacio la Papelera y no se eliminaron carpetas completas."
Read-Host "Pulsa Enter para cerrar"