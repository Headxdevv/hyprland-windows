param([string]$WindhawkRoot = (Join-Path $env:ProgramFiles 'Windhawk'))
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$build = Join-Path $root 'build'
$source = Join-Path $root 'psychons-hyprland-windows.wh.cpp'
$compilerRoot = Join-Path $WindhawkRoot 'Compiler'
$clang = Join-Path $compilerRoot 'bin\clang++.exe'
$include = Join-Path $compilerRoot 'include'
$engineRoot = Join-Path $WindhawkRoot 'Engine'
$implib = Get-ChildItem -LiteralPath $engineRoot -Directory | Where-Object { $_.Name -as [version] } |
  Sort-Object { [version]$_.Name } -Descending | ForEach-Object { Join-Path $_.FullName '64\windhawk.lib' } |
  Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
if (!(Test-Path -LiteralPath $clang) -or !$implib) { throw 'Windhawk x64 compiler or engine library not found.' }
New-Item -ItemType Directory -Path $build -Force | Out-Null
$flags = @('-x','c++','-std=c++23','-target','x86_64-w64-mingw32','-DUNICODE','-D_UNICODE',
  '-DWINVER=0x0A00','-D_WIN32_WINNT=0x0A00','-D_WIN32_IE=0x0A00','-DNTDDI_VERSION=0x0A000008',
  '-D__USE_MINGW_ANSI_STDIO=0','-DWH_MOD','-include','windhawk_api.h',"-I$include")
$libs = @('-ldwmapi','-lshell32','-lshcore','-lgdi32','-ladvapi32','-lgdiplus','-luser32')
& $clang @flags '-DWH_MOD_ID=L"psychons-hyprland-windows"' -O2 -shared $source @libs -Xlinker $implib -o (Join-Path $build 'psychons-hyprland-windows.build-check.dll')
if ($LASTEXITCODE -ne 0) { throw "Windhawk DLL build failed: $LASTEXITCODE" }
$cpp = [IO.File]::ReadAllText($source)
$boundary = $cpp.IndexOf('// 90_toolmod.cpp', [StringComparison]::Ordinal)
if ($boundary -lt 0) { throw 'Standalone test boundary not found.' }
$test = [IO.File]::ReadAllText((Join-Path $root 'tests\smoke.inc.cpp'))
$testSource = Join-Path $build 'smoke.generated.cpp'
[IO.File]::WriteAllText($testSource, $cpp.Substring(0,$boundary) + [Environment]::NewLine + $test)
$exe = Join-Path $build 'smoke.exe'
& $clang @flags -DWH_EDITING -DHT_STANDALONE -O2 -static $testSource @libs -o $exe
if ($LASTEXITCODE -ne 0) { throw "Smoke test build failed: $LASTEXITCODE" }
& $exe
if ($LASTEXITCODE -ne 0) { throw "Smoke tests failed: $LASTEXITCODE" }
