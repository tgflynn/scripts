# Check if the current session is running as Administrator
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

if (-not $isAdmin) {
    # Relaunch the script as Administrator
    Start-Process pwsh.exe -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    exit
}

# Your elevated script code starts here



$traceDir = 'C:\Temp\COMDiagnostics'

New-Item -ItemType Directory -Force $traceDir

$traceFile = "$traceDir\Excel-COM-RPC.etl"

<#
logman start ExcelCOMTrace `
    -ets `
    -o $traceFile `
    -p Microsoft-Windows-COMRuntime 0xffffffffffffffff 5 `
    -p Microsoft-Windows-RPC 0xffffffffffffffff 5
 #>  
    
logman start ExcelCOMTrace `
    -ets `
    -o $traceFile `
    -p Microsoft-Windows-COMRuntime 0xffffffffffffffff 5 `
