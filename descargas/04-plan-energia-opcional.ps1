# PixelNexo - Etapa 04: opcion de energia (opcional y reversible)
# No instala planes personalizados ni cambia valores ocultos del procesador.
$activeText = (& powercfg.exe /getactivescheme 2>&1 | Out-String)
$match = [regex]::Match($activeText, "[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}")
if (-not $match.Success) {
    Write-Host "No se pudo identificar el plan activo. No se hizo ningun cambio." -ForegroundColor Yellow
    exit 1
}
$originalGuid = $match.Value
$desktop = [Environment]::GetFolderPath("Desktop")
$restoreFile = Join-Path $desktop "PixelNexo-Restaurar-plan-energia.ps1"
$restoreScript = @'
# Restaura el plan de energia que estaba activo antes de usar PixelNexo.
& powercfg.exe /setactive __ORIGINAL_GUID__
if ($LASTEXITCODE -eq 0) {
    Write-Host "Plan de energia original restaurado." -ForegroundColor Green
} else {
    Write-Host "No se pudo restaurar automaticamente. Consulta los planes con: powercfg /list"
}
Read-Host "Pulsa Enter para cerrar"
'@
$restoreScript = $restoreScript.Replace("__ORIGINAL_GUID__", $originalGuid)
Set-Content -LiteralPath $restoreFile -Value $restoreScript -Encoding UTF8
Write-Host ("Plan actual: " + $activeText)
Write-Host ("Se guardo la forma de restaurarlo en: " + $restoreFile)
Write-Host ""
Write-Host "ATENCION: Alto rendimiento puede aumentar consumo, temperatura y ruido."
Write-Host "En portatiles, usalo conectado a la corriente y vuelve a Equilibrado al usar bateria."
Write-Host "No garantiza mas FPS: depende del limite real del equipo."
$answer = Read-Host "Para probar el plan integrado Alto rendimiento escribe PROBAR"
if ($answer -cne "PROBAR") {
    Write-Host "No se cambio el plan. El archivo de restauracion queda disponible."
    exit 0
}
& powercfg.exe /setactive SCHEME_MIN
if ($LASTEXITCODE -eq 0) {
    Write-Host "Plan Alto rendimiento activado. Comprueba temperaturas y estabilidad." -ForegroundColor Green
    Write-Host ("Para volver al plan anterior, ejecuta: " + $restoreFile)
} else {
    Write-Host "Windows no pudo activar ese plan. Se intentara restaurar el plan anterior." -ForegroundColor Yellow
    & powercfg.exe /setactive $originalGuid
    Write-Host "Consulta los planes disponibles con: powercfg /list"
}
Read-Host "Pulsa Enter para cerrar"