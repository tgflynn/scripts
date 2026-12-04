
[CmdletBinding()]
param(
    [switch]$IncludeSystemComponents,
    [switch]$IncludeProvisionedApps,
    [string]$ExportCsv
)

$Applications = [System.Collections.Generic.List[PSObject]]::new()

# Registry locations containing installed desktop applications
$RegistryPaths = @(
    'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*'
    'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*'
    'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*'
)

foreach ($Path in $RegistryPaths) {

    Get-ItemProperty -Path $Path -ErrorAction SilentlyContinue |
        Where-Object {
            $_.DisplayName -and
            ($IncludeSystemComponents -or
             $_.SystemComponent -ne 1)
        } |
        ForEach-Object {

            $Applications.Add([PSCustomObject]@{
                Name            = $_.DisplayName
                Version         = $_.DisplayVersion
                Publisher       = $_.Publisher
                InstallDate     = $_.InstallDate
                InstallLocation = $_.InstallLocation
                Source          = 'Win32'
            })
        }
}

# Microsoft Store / MSIX applications
Get-AppxPackage -ErrorAction SilentlyContinue |
    ForEach-Object {

        $Applications.Add([PSCustomObject]@{
            Name            = $_.Name
            Version         = $_.Version
            Publisher       = $_.Publisher
            InstallDate     = $null
            InstallLocation = $_.InstallLocation
            Source          = 'Appx'
        })
    }

# Optionally include applications provisioned for new users
if ($IncludeProvisionedApps) {

    Get-AppxProvisionedPackage -Online |
        ForEach-Object {

            $Applications.Add([PSCustomObject]@{
                Name            = $_.DisplayName
                Version         = $_.Version
                Publisher       = $_.PublisherId
                InstallDate     = $null
                InstallLocation = $null
                Source          = 'Provisioned'
            })
        }
}

# Sort and display results
$Applications = $Applications |
    Sort-Object Name, Source -Unique

$Applications | Format-Table Name, Version, Publisher, Source -AutoSize

# Optional CSV export
if ($ExportCsv) {
    $Applications |
        Export-Csv -Path $ExportCsv -NoTypeInformation -Encoding UTF8

    Write-Host "`nExported $($Applications.Count) applications to $ExportCsv"
}
else {
    Write-Host "`nTotal applications: $($Applications.Count)"
}
