$traceDir = 'C:\Temp\COMDiagnostics'

New-Item -ItemType Directory -Force $traceDir

$traceFile = "$traceDir\Excel-COM-RPC.etl"

logman start ExcelCOMTrace `
    -ets `
    -o $traceFile `
    -p Microsoft-Windows-COMRuntime 0xffffffffffffffff 5 `
    -p Microsoft-Windows-RPC 0xffffffffffffffff 5
    
    