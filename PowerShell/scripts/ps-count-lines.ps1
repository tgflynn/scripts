
param(
    [Parameter(Mandatory = $true)]
    [string] $Path
)

# Search recursively.
(Get-Content $Path).Count 