param(
    [ValidateSet('minimal', 'editor', 'themes', 'performance')]
    [string]$Example = 'editor',
    [switch]$UseConnectedDevice
)
$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot
$exampleRoot = Join-Path $repoRoot 'example'
$entryPoint = switch ($Example) {
    'minimal'     { 'lib/01.minimal/main.dart' }
    'editor'      { 'lib/02.code_field/main.dart' }
    'themes'      { 'lib/03.change_language_theme/main.dart' }
    'performance' { 'lib/04.performance/main.dart' }
}
if (-not (Get-Command flutter -ErrorAction SilentlyContinue)) {
    throw 'Flutter SDK was not found. Install Flutter and add its bin directory to your PATH.'
}
Push-Location $exampleRoot
try {
    flutter pub get
    if ($LASTEXITCODE -ne 0) { throw 'flutter pub get failed.' }
    if ($UseConnectedDevice) {
        flutter run -t $entryPoint
    } else {
        flutter run -d chrome -t $entryPoint
    }
    if ($LASTEXITCODE -ne 0) { throw 'Flutter example failed to start.' }
}
finally {
    Pop-Location
}
