# PixelNexo Toolkit - rendimiento responsable

Kit inicial para Windows 10/11. Los scripts son texto PowerShell visible y se alojan en este repositorio para que cualquiera pueda revisarlos antes de ejecutarlos.

## Orden recomendado

1. 01-diagnostico.ps1 - solo lectura. Genera un informe local en el Escritorio.
2. 02-reparar-windows.ps1 - usa DISM y SFC para reparar componentes/archivos de Windows. Requiere Administrador; puede tardar y necesita Internet en algunos casos.
3. 03-limpiar-temporales.ps1 - analiza TEMP del usuario y solo elimina archivos con mas de 14 dias despues de escribir LIMPIAR.
4. 04-plan-energia-opcional.ps1 - opcional. Guarda un script para volver al plan previo antes de ofrecer Alto rendimiento. En portatiles aumenta consumo/calor; no garantiza FPS.
5. 05-ajustes-para-jugar.ps1 - abre pantallas de Configuracion para que el usuario elija; no cambia Registro ni servicios.

No ejecutes todas las etapas a ciegas. Lee el script, explica que hara y consigue autorizacion del dueño del equipo. Cierra programas, guarda el trabajo y crea una copia de seguridad de los archivos importantes antes de tareas de mantenimiento.

## Como ejecutar

Abre Windows PowerShell desde la carpeta donde descargaste el archivo. Si tu politica permite scripts locales, ejecuta el archivo con su ruta relativa, por ejemplo: .\01-diagnostico.ps1

Si Windows marca el archivo descargado como procedente de Internet, primero abre y revisa el codigo. Solo si confias en ese archivo, puedes desbloquear ese archivo individual desde la carpeta de descarga con Unblock-File -LiteralPath .\\01-diagnostico.ps1. Si la politica de ejecucion sigue bloqueando los scripts locales, Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned afecta solo a esa ventana de PowerShell y no cambia la politica global. Repite el procedimiento para cada script que revises. No uses Unrestricted o Bypass, ni cambies la politica de todo el equipo.

## Controladores oficiales

- AMD Ryzen / Radeon: https://www.amd.com/en/support/download/drivers.html
- NVIDIA: https://www.nvidia.com/en-us/drivers/
- Intel Driver & Support Assistant: https://www.intel.com/content/www/us/en/support/detect.html
- Windows Update: Configuracion > Windows Update > Buscar actualizaciones.

Instala solo controladores que correspondan al modelo exacto del equipo y crea un punto de restauracion antes de cambios importantes. En portatiles, el fabricante del equipo puede ofrecer controladores validados para ese modelo.

## Medir antes y despues

- Usa el mismo juego, escena, resolucion y ajustes.
- Haz dos o tres pasadas y compara promedio de FPS y 1% lows, no solo el pico maximo.
- Vigila temperaturas, clocks y uso de CPU/GPU. El sobrecalentamiento y el throttling pueden limitar el rendimiento.
- CapFrameX (GitHub): https://github.com/CXWorld/CapFrameX
- LibreHardwareMonitor (GitHub): https://github.com/LibreHardwareMonitor/LibreHardwareMonitor

## Limites y seguridad

No existe un script universal que convierta cualquier PC en una maquina nueva ni que garantice aumentos enormes de FPS. El resultado depende del CPU, GPU, RAM (capacidad, frecuencia y canales), temperatura, almacenamiento, drivers, juego y resolucion. Si el cuello de botella es la GPU o el hardware no llega al requisito del juego, una limpieza de Windows no puede eliminar ese limite.

Este kit no desactiva Microsoft Defender, Firewall, Windows Update, servicios esenciales, mitigaciones de seguridad ni tareas de mantenimiento del sistema. No aplica cambios de Registro masivos, temporizadores, HPET, prioridad de procesos, overclock o undervolt automaticos. Esas modificaciones pueden causar inestabilidad, fallos, perdida de seguridad o rendimiento peor.

El diagnostico se guarda localmente y no se sube automaticamente. Antes de compartirlo, revisa el contenido porque describe el hardware y la version de Windows del equipo.