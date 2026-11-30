
param(
    [Parameter(Mandatory = $true)]
    [string] $Path,

    [Parameter(Mandatory = $true)]
    [string] $Pattern,

    [switch] $CaseSensitive
)

# Configure matching options.
$regexOptions = [System.Text.RegularExpressions.RegexOptions]::None

if (-not $CaseSensitive) {
    $regexOptions = [System.Text.RegularExpressions.RegexOptions]::IgnoreCase
}

# Search recursively.
Get-Content $Path |
    Where-Object {
        [regex]::IsMatch($_, $Pattern, $regexOptions)
    }