$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true

$archiveName = 'cmake-3.29.0-macos-universal'
$archivePath = Join-Path $env:RUNNER_TEMP "$archiveName.tar.gz"
# From Kitware's cmake-3.29.0-SHA-256.txt release manifest.
$expectedHash = '4adc9d97242e18b47a4c4fa4c7d09200e4b9550cba6116e4522a7525639f436a'

curl --fail --location --retry 4 --retry-all-errors --connect-timeout 15 --max-time 180 `
    --output $archivePath "https://cmake.org/files/v3.29/$archiveName.tar.gz"
if ((Get-FileHash -LiteralPath $archivePath -Algorithm SHA256).Hash -ne $expectedHash) {
    throw "Checksum mismatch for $archiveName.tar.gz"
}

tar -xzf $archivePath -C $env:RUNNER_TEMP
$bin = Join-Path $env:RUNNER_TEMP "$archiveName/CMake.app/Contents/bin"
& "$bin/cmake" --version
$bin >> $env:GITHUB_PATH
