# install_buildtools.ps1 - Install prerequisites for .NET Framework 4.8 WinForms build
# Run as Administrator

Write-Host "=== Checking winget ==="
$hasWinget = (Get-Command winget -ErrorAction SilentlyContinue) -ne $null
if (-not $hasWinget) {
  Write-Host "[!] winget not found. Please install Visual Studio Build Tools manually from:" -ForegroundColor Yellow
  Write-Host "    https://visualstudio.microsoft.com/visual-cpp-build-tools/"
  Write-Host "Then select: .NET desktop build tools"
  exit 1
}

Write-Host "=== Installing Visual Studio Build Tools (MSBuild) ==="
winget install --id Microsoft.VisualStudio.2022.BuildTools -e --source winget --accept-package-agreements --accept-source-agreements

Write-Host "=== Installing .NET Framework 4.8 Developer Pack ==="
winget install --id Microsoft.DotNet.Framework.DeveloperPack_4 -e --source winget --accept-package-agreements --accept-source-agreements

Write-Host "All prerequisites installed. Now run build_and_install.bat"