# PixelNexo Toolkit - guía para usuarios

Kit inicial de herramientas PowerShell para Windows 10/11. Los scripts son archivos de texto con instrucciones para Windows; no son instaladores. Si haces doble clic y se abren en Bloc de notas o en otro editor, no están rotos: se abrieron para leerlos.

## Antes de empezar

- Descarga el archivo desde la web oficial de PixelNexo y guárdalo en la carpeta Descargas.
- No abras el .ps1 con doble clic ni edites su contenido.
- No ejecutes scripts que no conozcas o cuyo origen no puedas verificar.
- Empieza por 01-diagnostico.ps1. No tienes que ejecutar todas las etapas.
- Guarda tu trabajo antes de mantenimiento y pide ayuda si no entiendes un mensaje.

## Cómo ejecutar un archivo paso a paso

1. Descarga, por ejemplo, 01-diagnostico.ps1 desde PixelNexo.
2. Abre Inicio, escribe PowerShell y abre Windows PowerShell o Terminal.
3. En la consola, escribe el siguiente comando y pulsa Enter para entrar en Descargas:

   `cd "$env:USERPROFILE\Downloads"`

4. Si Windows marca el archivo descargado como procedente de Internet, revisa que lo descargaste de PixelNexo. Después quita la marca de procedencia solo de ese archivo:

   `Unblock-File -LiteralPath .\01-diagnostico.ps1`

5. Ejecuta el script:

   ` .\01-diagnostico.ps1 `

6. Sigue lo que aparece en pantalla. El diagnóstico guarda su informe localmente en el Escritorio; no lo envía automáticamente a PixelNexo.

Para otra etapa, reemplaza el nombre del archivo en los comandos. Por ejemplo, para limpieza usa `03-limpiar-temporales.ps1` en lugar de `01-diagnostico.ps1`. Cada archivo debe descargarse y revisarse por separado.

### Si aparece “la ejecución de scripts está deshabilitada”

Solo en esa ventana de PowerShell, puedes escribir:

`Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned`

Pulsa Enter y, si pregunta, confirma con `Y`. Luego repite el comando `Unblock-File` del archivo que descargaste y vuelve a ejecutarlo. El ajuste de política dura únicamente hasta que cierres esa ventana. No uses `Unrestricted` ni `Bypass`, y no cambies la política de todo el equipo. Si una política de administración lo impide, no intentes saltártela: consulta al administrador.

### ¿Cuándo abrir PowerShell como administrador?

Solo la Etapa 02 (reparar Windows con DISM y SFC) solicita permisos de administrador. Para esa etapa, cierra la consola, abre Inicio, escribe PowerShell, haz clic derecho y selecciona “Ejecutar como administrador”. Después ve a Descargas con el comando del paso 3 y ejecuta el nombre del script de la Etapa 02. Las demás etapas no necesitan permisos elevados.

## Orden recomendado

1. **01-diagnostico.ps1** - solo lectura. Informa sobre Windows, CPU, RAM, gráficos, discos, espacio, aplicaciones de inicio y procesos con mayor uso de memoria.
2. **02-reparar-windows.ps1** - usa DISM y SFC para revisar y reparar componentes/archivos de Windows. Requiere Administrador; puede tardar y necesitar Internet.
3. **03-limpiar-temporales.ps1** - analiza TEMP del usuario y solo elimina archivos de más de 14 días después de escribir LIMPIAR.
4. **04-plan-energia-opcional.ps1** - permite probar Alto rendimiento y crea un script para volver al plan anterior. En portátiles puede aumentar consumo, temperatura y ruido; no garantiza FPS.
5. **05-ajustes-para-jugar.ps1** - abre pantallas de Configuración para que el usuario elija; no cambia Registro ni desactiva servicios.

## Controladores oficiales

- AMD Ryzen / Radeon: https://www.amd.com/en/support/download/drivers.html
- NVIDIA: https://www.nvidia.com/en-us/drivers/
- Intel Driver & Support Assistant: https://www.intel.com/content/www/us/en/support/detect.html
- Windows Update: Configuración > Windows Update > Buscar actualizaciones.

Instala solo controladores que correspondan al modelo exacto del equipo. En portátiles, el fabricante puede ofrecer controladores validados para ese modelo. Crea un punto de restauración antes de cambios importantes.

## Medir antes y después

- Usa el mismo juego, escena, resolución y ajustes.
- Haz dos o tres pasadas y compara FPS promedio y 1% lows, no solo el pico máximo.
- Vigila temperaturas, frecuencias y uso de CPU/GPU. El sobrecalentamiento y el throttling pueden limitar el rendimiento.
- CapFrameX: https://github.com/CXWorld/CapFrameX
- LibreHardwareMonitor: https://github.com/LibreHardwareMonitor/LibreHardwareMonitor

## Límites y seguridad

No existe un script universal que convierta cualquier PC en una máquina nueva ni que garantice grandes aumentos de FPS. El resultado depende de CPU, GPU, RAM (capacidad, frecuencia y canales), temperaturas, almacenamiento, drivers, juego y resolución. Si el cuello de botella es la GPU o el hardware no alcanza los requisitos, limpiar Windows no elimina ese límite.

Este kit no desactiva Microsoft Defender, Firewall, Windows Update, servicios esenciales ni mitigaciones de seguridad. No aplica cambios masivos de Registro, temporizadores, HPET, prioridad de procesos, overclock o undervolt automáticos. Esas modificaciones pueden causar inestabilidad, fallos, pérdida de seguridad o peor rendimiento.

El diagnóstico se guarda localmente y no se sube automáticamente. Antes de compartirlo, revisa el informe porque describe el hardware y la versión de Windows del equipo.
