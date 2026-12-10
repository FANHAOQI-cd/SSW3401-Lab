param(
    [Parameter(Mandatory = $true)][string]$OutputPath,
    [string]$Adb = (Join-Path $env:LOCALAPPDATA 'Android\Sdk\platform-tools\adb.exe'),
    [string]$Device = 'emulator-5554'
)

$ErrorActionPreference = 'Stop'
$package = 'edu.upm.ssw3401.lab1'
$component = "$package/.MainActivity"
$directory = Split-Path -Parent ([IO.Path]::GetFullPath($OutputPath))
New-Item -ItemType Directory -Path $directory -Force | Out-Null
if (Test-Path -LiteralPath $OutputPath) { throw 'Recording output already exists.' }

function Invoke-Adb {
    param([string[]]$CommandArguments)
    $output = & $Adb -s $Device @CommandArguments 2>&1
    if ($LASTEXITCODE -ne 0) { throw ($output -join "`n") }
    return $output
}

function Get-ViewPosition {
    param([xml]$Ui, [string]$ResourceName)
    $node = $Ui.SelectSingleNode("//node[@resource-id='$package`:id/$ResourceName']")
    if ($null -eq $node -or $node.bounds -notmatch '\[(\d+),(\d+)\]\[(\d+),(\d+)\]') {
        throw "Cannot locate $ResourceName."
    }
    $x = [int](([int]$Matches[1] + [int]$Matches[3]) / 2)
    $y = [int](([int]$Matches[2] + [int]$Matches[4]) / 2)
    return @("$x", "$y")
}

Invoke-Adb @('shell', 'am', 'force-stop', $package) | Out-Null
Invoke-Adb @('shell', 'am', 'start', '-W', '-n', $component) | Out-Null
Start-Sleep -Seconds 1
Invoke-Adb @('shell', 'uiautomator', 'dump', '/sdcard/lab1-demo-ui.xml') | Out-Null
[xml]$ui = (Invoke-Adb @('exec-out', 'cat', '/sdcard/lab1-demo-ui.xml')) -join "`n"
$greetPosition = Get-ViewPosition $ui 'greet_button'
$resetPosition = Get-ViewPosition $ui 'reset_button'

$recording = Start-Process -FilePath $Adb -ArgumentList @(
    '-s', $Device, 'shell', 'screenrecord', '--size', '720x1600',
    '--bit-rate', '4000000', '--time-limit', '60', '/sdcard/lab1-task2-demo.mp4'
) -WindowStyle Hidden -PassThru

Start-Sleep -Seconds 3
1..3 | ForEach-Object {
    Invoke-Adb (@('shell', 'input', 'tap') + $greetPosition) | Out-Null
    Start-Sleep -Seconds 2
}
Start-Sleep -Seconds 4
Invoke-Adb @('shell', 'input', 'keyevent', 'KEYCODE_HOME') | Out-Null
Start-Sleep -Seconds 4
Invoke-Adb @('shell', 'am', 'start', '-W', '-n', $component) | Out-Null
Start-Sleep -Seconds 5
Invoke-Adb (@('shell', 'input', 'tap') + $resetPosition) | Out-Null
Start-Sleep -Seconds 5
$recorderProcess = ((Invoke-Adb @('shell', 'pidof', 'screenrecord')) -join '').Trim()
if ($recorderProcess -notmatch '^\d+$') { throw 'Cannot identify the screen recorder process.' }
Invoke-Adb @('shell', 'kill', '-2', $recorderProcess) | Out-Null

if (-not $recording.WaitForExit(10000)) { throw 'Screen recording did not finish.' }
if ($recording.ExitCode -ne 0) { throw 'Screen recording failed.' }
Invoke-Adb @('pull', '/sdcard/lab1-task2-demo.mp4', $OutputPath) | Out-Null
Get-Item -LiteralPath $OutputPath | Select-Object FullName, Length
