$providers = @(
    'Microsoft-Windows-COMRuntime',
    'Microsoft-Windows-RPC'
)

foreach ($name in $providers) {
    $provider = Get-WinEvent -ListProvider $name

    "`n========== $name =========="

    $provider.Events |
        Select-Object Id, Version, Level, Task, Opcode, Description |
        Format-Table -AutoSize
}