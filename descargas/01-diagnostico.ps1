# PixelNexo - Etapa 01: diagnóstico local (solo lectura)
# Compatible con Windows PowerShell 5.1 / Windows 10 y 11.
$ErrorActionPreference = "Stop"
try {
    $desktop = [Environment]::GetFolderPath("Desktop")
    $folder = Join-Path $desktop ("PixelNexo-Reporte-" + (Get-Date -Format "yyyyMMdd-HHmmss"))
    New-Item -Path $folder -ItemType Directory -Force | Out-Null
    $report = Join-Path $folder "diagnostico.txt"
    $os = Get-CimInstance -ClassName Win32_OperatingSystem
    $cs = Get-CimInstance -ClassName Win32_ComputerSystem
    $cpu = Get-CimInstance -ClassName Win32_Processor
    $gpus = @(Get-CimInstance -ClassName Win32_VideoController -ErrorAction SilentlyContinue)
    $bios = Get-CimInstance -ClassName Win32_BIOS -ErrorAction SilentlyContinue

    $lines = New-Object System.Collections.Generic.List[string]
    $lines.Add("PIXELNEXO - INFORME DE DIAGNOSTICO")
    $lines.Add("Fecha: " + (Get-Date -Format "yyyy-MM-dd HH:mm:ss"))
    $lines.Add("Este informe se guarda localmente. No se envia a ningun servidor.")
    $lines.Add("")
    $lines.Add("[WINDOWS]")
    $lines.Add("Edicion: " + $os.Caption)
    $lines.Add("Version: " + $os.Version + " | Compilacion: " + $os.BuildNumber)
    $lines.Add("Arquitectura: " + $os.OSArchitecture)
    $lines.Add("")
    $lines.Add("[EQUIPO]")
    $lines.Add("Fabricante: " + $cs.Manufacturer)
    $lines.Add("Modelo: " + $cs.Model)
    $lines.Add("RAM instalada (GB): " + [math]::Round($cs.TotalPhysicalMemory / 1GB, 1))
    if ($bios) { $lines.Add("BIOS: " + $bios.SMBIOSBIOSVersion) }
    $lines.Add("")
    $lines.Add("[PROCESADOR]")
    foreach ($item in $cpu) {
        $lines.Add("Modelo: " + $item.Name)
        $lines.Add("Nucleos: " + $item.NumberOfCores + " | Hilos: " + $item.NumberOfLogicalProcessors)
        $lines.Add("Frecuencia maxima informada (MHz): " + $item.MaxClockSpeed)
    }
    $lines.Add("")
    $lines.Add("[GRAFICOS]")
    foreach ($gpu in $gpus) {
        $vram = "No disponible"
        if ($gpu.AdapterRAM) { $vram = [math]::Round($gpu.AdapterRAM / 1GB, 2).ToString() + " GB (dato WMI aproximado)" }
        $lines.Add("GPU: " + $gpu.Name)
        $lines.Add("Driver: " + $gpu.DriverVersion + " | Fecha: " + $gpu.DriverDate)
        $lines.Add("Memoria informada: " + $vram)
        $lines.Add("")
    }
    $lines.Add("[DISCOS FISICOS]")
    try {
        foreach ($disk in (Get-PhysicalDisk -ErrorAction Stop)) {
            $lines.Add($disk.FriendlyName + " | Tipo: " + $disk.MediaType + " | Salud: " + $disk.HealthStatus + " | Tamano GB: " + [math]::Round($disk.Size / 1GB, 1))
        }
    } catch { $lines.Add("No se pudo consultar Get-PhysicalDisk en este equipo.") }
    $lines.Add("")
    $lines.Add("[UNIDADES Y ESPACIO]")
    foreach ($volume in (Get-Volume -ErrorAction SilentlyContinue | Where-Object { $_.DriveLetter })) {
        $free = [math]::Round($volume.SizeRemaining / 1GB, 1)
        $size = [math]::Round($volume.Size / 1GB, 1)
        $lines.Add($volume.DriveLetter + ":\ | " + $volume.FileSystem + " | Libre: " + $free + " GB de " + $size + " GB")
    }
    $lines.Add("")
    $lines.Add("[APLICACIONES CONFIGURADAS PARA INICIAR]")
    try {
        foreach ($startup in (Get-CimInstance -ClassName Win32_StartupCommand -ErrorAction Stop | Select-Object -First 40)) {
            $lines.Add($startup.Name + " | Ubicacion: " + $startup.Location)
        }
    } catch { $lines.Add("No se pudo consultar la lista de inicio.") }
    $lines.Add("")
    $lines.Add("[PROCESOS CON MAYOR USO DE MEMORIA EN ESTE MOMENTO]")
    foreach ($process in (Get-Process -ErrorAction SilentlyContinue | Sort-Object WorkingSet64 -Descending | Select-Object -First 10)) {
        $lines.Add($process.ProcessName + " | Memoria MB: " + [math]::Round($process.WorkingSet64 / 1MB, 1) + " | CPU acumulada s: " + [math]::Round($process.CPU, 1))
    }
    $lines.Add("")
    $lines.Add("[PLAN DE ENERGIA]")
    $lines.Add((& powercfg.exe /getactivescheme 2>&1 | Out-String).Trim())
    $lines.Add("")
    $lines.Add("[NOTAS]")
    $lines.Add("- La memoria de video informada por WMI puede no ser exacta, especialmente en graficos integrados.")
    $lines.Add("- Este diagnostico no cambia configuraciones ni desinstala programas.")
    $lines.Add("- Comparte el informe solo con alguien de confianza; puede revelar detalles del hardware.")
    $lines | Set-Content -LiteralPath $report -Encoding UTF8
    Write-Host ""
    Write-Host "Diagnostico terminado." -ForegroundColor Green
    Write-Host ("Informe guardado en: " + $report)
    Start-Process explorer.exe -ArgumentList $folder
} catch {
    Write-Host ("No se pudo completar el diagnostico: " + $_.Exception.Message) -ForegroundColor Red
    exit 1
}