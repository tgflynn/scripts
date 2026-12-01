function Add-ExcelTrustedLocation {
    param(
        [Parameter(Mandatory)]
        [string]$Path,

        [string]$Name = "PowerShellTrustedTarot",

        [switch]$AllowSubfolders
    )

    if (!(Test-Path -LiteralPath $Path -PathType Container)) {
        throw "Directory does not exist: $Path"
    }

    $baseKey = "HKCU:\Software\Microsoft\Office\16.0\Excel\Security\Trusted Locations"

    $locationKey = Join-Path $baseKey $Name

    New-Item -Path $locationKey -Force | Out-Null

    New-ItemProperty -Path $locationKey `
        -Name "Path" `
        -Value ((Resolve-Path $Path).Path + "\") `
        -PropertyType String -Force | Out-Null

    New-ItemProperty -Path $locationKey `
        -Name "AllowSubfolders" `
        -Value ([int]$AllowSubfolders.IsPresent) `
        -PropertyType DWord -Force | Out-Null

    New-ItemProperty -Path $locationKey `
        -Name "Description" `
        -Value "Added by PowerShell" `
        -PropertyType String -Force | Out-Null
}

Add-ExcelTrustedLocation -Path "C:\Users\tgf31\Projects\Tarot-Github" -AllowSubFolders True