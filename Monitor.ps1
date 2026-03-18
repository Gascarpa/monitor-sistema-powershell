############################
#Autor: Gabriel Scarparo

############################


[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$logPath = "log.txt"

Clear-Host

while ($true) {

    #sobrescreve o painel ao invés de apagar e escrer de novo
    #deixa o programa rodando constante.
    [Console]::SetCursorPosition(0,0)

    Write-Host "MONITOR DE SISTEMA"
    Write-Host "-------------------"

    # CPU
    $cpuUso = (Get-CimInstance Win32_Processor | Measure-Object -Property LoadPercentage -Average).Average

    # Memória
    $mem = Get-CimInstance Win32_OperatingSystem
    $memTotal = $mem.TotalVisibleMemorySize
    $memLivre = $mem.FreePhysicalMemory
    $memUso = [math]::Round((($memTotal - $memLivre) / $memTotal) * 100, 2)

    Write-Host "Uso de CPU: $cpuUso %"
    Write-Host "Uso de Memoria: $memUso %"

    # ALERTAS
    if ($cpuUso -gt 80) {
        Write-Host "⚠ ALERTA: CPU MUITO ALTA!" -ForegroundColor Red
    } else {
        Write-Host ""
    }

    if ($memUso -gt 80) {
        Write-Host "⚠ ALERTA: MEMORIA MUITO ALTA!" -ForegroundColor Red
    } else {
        Write-Host ""
    }


    #lista os 10 processos que mais estao utilizando a CPU.
    Write-Host ""
    Write-Host "TOP 10 PROCESSOS (CPU)"
    Write-Host "----------------------"

    $processos = Get-Process | Sort-Object CPU -Descending | Select-Object -First 10

    foreach ($proc in $processos) {
        Write-Host "$($proc.ProcessName) - CPU: $([math]::Round($proc.CPU,2))"
    }

    # LOG
    $dataHora = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $linhaLog = "$dataHora | CPU: $cpuUso% | MEM: $memUso%"
    Add-Content -Path $logPath -Value $linhaLog

    Start-Sleep -Seconds 2
}