$traceDir = 'C:\Temp\COMDiagnostics'
$traceFile = 'C:\Temp\COMDiagnostics\Excel-COM-RPC.etl'


$events = Get-WinEvent -Path $traceFile -Oldest

<#
$events |
    Select-Object TimeCreated,
                  ProviderName,
                  Id,
                  LevelDisplayName,
                  ProcessId,
                  ThreadId,
                  Message |
    Format-List  
  
    
$events |
    Where-Object {
        $_.ProviderName -match 'COMRuntime|RPC'
    } |
    Select-Object TimeCreated,
                  ProviderName,
                  Id,
                  ProcessId,
                  ThreadId,
                  Message |
    Format-List    
    
#>    
    
$events |
    Where-Object {
        $_.ProviderName -match 'COMRuntime|RPC'
    } |
    Where-Object { 
      [regex]::IsMatch($_,"Excel", "IgnoreCase")
    } |
    ForEach-Object {
        $_.ToXml()
    }    