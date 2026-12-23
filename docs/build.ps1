[CmdletBinding()] param (
    [string[]]$docfxArgs
)
Set-StrictMode -Version 3.0
$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true

Push-Location $PSScriptRoot
try {
    if (Test-Path "..\artifacts\docs") {
        Remove-Item "..\artifacts\docs\*" -Recurse -Force
    }

    dotnet package download Microsoft.NETFramework.ReferenceAssemblies.net45@1.0.3 --output ..\artifacts\packages
    dotnet docfx metadata
    dotnet docfx build $docfxArgs
} finally {
    Pop-Location
}
