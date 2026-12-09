# Builds a signed APK without Gradle: aapt2 + the original classes.dex + apksigner.
# Usage: powershell -ExecutionPolicy Bypass -File build-apk.ps1 [-Sdk <android-sdk>]
param(
    [string]$Sdk = 'E:\Android\android-sdk',
    [string]$Out = ''
)
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
if (-not $Out) { $Out = Join-Path $root 'build\FakeCrossProfileTest-ru.apk' }

$bt = Join-Path $Sdk 'build-tools\34.0.0'
$aapt2 = Join-Path $bt 'aapt2.exe'
$zipalign = Join-Path $bt 'zipalign.exe'
$apksigner = Join-Path $bt 'apksigner.bat'
$androidJar = Join-Path $Sdk 'platforms\android-33\android.jar'
foreach ($p in @($aapt2, $zipalign, $apksigner, $androidJar)) {
    if (-not (Test-Path $p)) { throw "Not found: $p" }
}
if (-not $env:JAVA_HOME) {
    $env:JAVA_HOME = 'C:\Program Files\Eclipse Adoptium\jre-21.0.13.10002-hotspot'
}

$build = Join-Path $root 'build'
New-Item -ItemType Directory -Path $build -Force | Out-Null
$srcApk = Join-Path $root 'app\release\FakeCrossProfileTest.apk'
$resDir = Join-Path $root 'app\src\main\res'
$manifest = Join-Path $root 'app\src\main\AndroidManifest.xml'

Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip = [IO.Compression.ZipFile]::OpenRead($srcApk)
try {
    $entry = $zip.GetEntry('classes.dex')
    if (-not $entry) { throw 'classes.dex not found in the source APK' }
    [IO.Compression.ZipFileExtensions]::ExtractToFile($entry, (Join-Path $build 'classes.dex'), $true)
} finally { $zip.Dispose() }

& $aapt2 compile --dir $resDir -o (Join-Path $build 'res.zip')
if ($LASTEXITCODE -ne 0) { throw 'aapt2 compile failed' }

& $aapt2 link -o (Join-Path $build 'base.apk') -I $androidJar --manifest $manifest --min-sdk-version 26 --target-sdk-version 33 (Join-Path $build 'res.zip')
if ($LASTEXITCODE -ne 0) { throw 'aapt2 link failed' }

$zip = [IO.Compression.ZipFile]::Open((Join-Path $build 'base.apk'), 'Update')
try {
    [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, (Join-Path $build 'classes.dex'), 'classes.dex', [IO.Compression.CompressionLevel]::Optimal)
} finally { $zip.Dispose() }

& $zipalign -f 4 (Join-Path $build 'base.apk') (Join-Path $build 'aligned.apk')
if ($LASTEXITCODE -ne 0) { throw 'zipalign failed' }

New-Item -ItemType Directory -Path (Split-Path $Out) -Force | Out-Null
& $apksigner sign --key (Join-Path $root 'test-key\testkey.pk8') --cert (Join-Path $root 'test-key\testkey.x509.pem') --out $Out (Join-Path $build 'aligned.apk')
if ($LASTEXITCODE -ne 0) { throw 'apksigner sign failed' }

& $apksigner verify --print-certs $Out
if ($LASTEXITCODE -ne 0) { throw 'apksigner verify failed' }
Write-Host "Built: $Out"
