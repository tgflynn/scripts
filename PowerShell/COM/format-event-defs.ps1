foreach ($name in $providers) {
    $provider = Get-WinEvent -ListProvider $name

    "`n========== $name =========="

    $provider.Keywords |
        Format-Table Name, Value, DisplayName -AutoSize
}