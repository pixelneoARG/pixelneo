# PixelNexo - Etapa 05: asistente de ajustes de juego
# Abre paginas oficiales de Configuracion; el usuario decide cada cambio.
function Open-SettingsPage {
    param([string]$Uri, [string]$Title, [string]$Advice)
    Write-Host ""
    Write-Host ("--- " + $Title + " ---") -ForegroundColor Cyan
    Write-Host $Advice
    $go = Read-Host "Pulsa Enter para abrir esta pagina de Configuracion, o X para saltarla"
    if ($go -notmatch "^[Xx]$") {
        Start-Process $Uri
        Read-Host "Cuando termines de revisar esta pantalla, pulsa Enter para continuar"
    }
}
Write-Host "PIXELNEXO - AJUSTES DE JUEGO"
Write-Host "Este asistente no modifica el Registro ni desactiva servicios."
Open-SettingsPage "ms-settings:gaming-gamemode" "Modo Juego" "En equipos compatibles, activa Modo Juego para priorizar la experiencia de juego."
Open-SettingsPage "ms-settings:gaming-captures" "Capturas y grabacion" "Si no usas grabacion en segundo plano, desactiva la captura en segundo plano. Conserva las funciones que necesites."
Open-SettingsPage "ms-settings:startupapps" "Aplicaciones de inicio" "Desactiva solo aplicaciones que reconozcas y no necesites al iniciar. No desactives controladores, audio, seguridad ni utilidades esenciales."
Open-SettingsPage "ms-settings:powersleep" "Energia" "En una PC de escritorio o portatil conectada, puedes probar Mejor rendimiento. En bateria, Equilibrado suele ser mas razonable."
Open-SettingsPage "ms-settings:display-advancedgraphics" "Graficos por aplicacion" "Si aparece esta opcion, elige la GPU de alto rendimiento para cada juego. En equipos con una sola GPU puede no cambiar nada."
Write-Host ""
Write-Host "Listo. Reinicia si Windows o el instalador de un controlador lo solicita."
Write-Host "Mide el mismo juego, escena, resolucion y ajustes antes y despues para comparar."
Read-Host "Pulsa Enter para cerrar"