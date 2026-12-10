param(
    [string]$Adb = (Join-Path $env:LOCALAPPDATA 'Android\Sdk\platform-tools\adb.exe'),
    [string]$Device = 'emulator-5554'
)

$ErrorActionPreference = 'Stop'
$package = 'edu.upm.ssw3401.lab1'
$component = "$package/.MainActivity"

function Invoke-Adb {
    param([string[]]$CommandArguments)
    $output = & $Adb -s $Device @CommandArguments 2>&1
    if ($LASTEXITCODE -ne 0) {
        throw "adb failed: $($CommandArguments -join ' ')`n$($output -join "`n")"
    }
    return $output
}

function Read-AppUi {
    Invoke-Adb @('shell', 'uiautomator', 'dump', '/sdcard/lab1-ui.xml') | Out-Null
    $xmlText = (Invoke-Adb @('exec-out', 'cat', '/sdcard/lab1-ui.xml')) -join "`n"
    return [xml]$xmlText
}

function Assert-Text {
    param([string]$ResourceName, [string]$Expected)
    $ui = Read-AppUi
    $node = $ui.SelectSingleNode("//node[@resource-id='$package`:id/$ResourceName']")
    if ($null -eq $node -or $node.text -ne $Expected) {
        throw "Expected $ResourceName to show '$Expected'; got '$($node.text)'."
    }
    Write-Output "PASS: $ResourceName = $Expected"
}

function Tap-View {
    param([string]$ResourceName)
    $ui = Read-AppUi
    $node = $ui.SelectSingleNode("//node[@resource-id='$package`:id/$ResourceName']")
    if ($null -eq $node -or $node.bounds -notmatch '\[(\d+),(\d+)\]\[(\d+),(\d+)\]') {
        throw "Cannot locate $ResourceName."
    }
    $x = [int](([int]$Matches[1] + [int]$Matches[3]) / 2)
    $y = [int](([int]$Matches[2] + [int]$Matches[4]) / 2)
    Invoke-Adb @('shell', 'input', 'tap', "$x", "$y") | Out-Null
}

function Wait-AppStopped {
    $deadline = [DateTime]::UtcNow.AddSeconds(15)
    $escapedPackage = [regex]::Escape($package)
    do {
        $activities = (Invoke-Adb @('shell', 'dumpsys', 'activity', 'activities')) -join "`n"
        if ($activities -match "(?s)packageName=$escapedPackage processName=$escapedPackage(?:(?!packageName=).)*?state=STOPPED") {
            return
        }
        Start-Sleep -Milliseconds 250
    } while ([DateTime]::UtcNow -lt $deadline)
    throw 'The Activity did not reach the stopped state.'
}

Invoke-Adb @('shell', 'am', 'force-stop', $package) | Out-Null
Invoke-Adb @('shell', 'am', 'start', '-W', '-n', $component) | Out-Null
Assert-Text 'greeting' 'Hello Android!'
Assert-Text 'tap_count' 'Button tapped 0 times'

1..3 | ForEach-Object { Tap-View 'greet_button' }
Assert-Text 'greeting' 'Hello, SSW3401!'
Assert-Text 'tap_count' 'Button tapped 3 times'

Invoke-Adb @('shell', 'input', 'keyevent', 'KEYCODE_HOME') | Out-Null
Wait-AppStopped
Invoke-Adb @('shell', 'am', 'start', '-W', '-n', $component) | Out-Null
Assert-Text 'tap_count' 'Button tapped 3 times'
$ui = Read-AppUi
$events = $ui.SelectSingleNode("//node[@resource-id='$package`:id/lifecycle_events']").text
foreach ($callback in @('onPause', 'onStop', 'onRestart', 'onStart', 'onResume')) {
    if ($events -notmatch $callback) { throw "Missing lifecycle callback: $callback" }
}
Write-Output 'PASS: Home and reopen lifecycle callbacks'

Invoke-Adb @('shell', 'input', 'keyevent', 'KEYCODE_HOME') | Out-Null
Wait-AppStopped
Invoke-Adb @('shell', 'am', 'kill', $package) | Out-Null
Invoke-Adb @('shell', 'am', 'start', '-W', '-n', $component) | Out-Null
Assert-Text 'tap_count' 'Button tapped 3 times'
Write-Output 'PASS: Counter restored after background process recreation'

Tap-View 'reset_button'
Assert-Text 'greeting' 'Hello Android!'
Assert-Text 'tap_count' 'Button tapped 0 times'

$log = (Invoke-Adb @('logcat', '-d', '-v', 'brief', '-s', 'ActivityLifecycle:D')) -join "`n"
foreach ($callback in @('onCreate', 'onStart', 'onResume', 'onPause', 'onStop', 'onRestart')) {
    if ($log -notmatch $callback) { throw "Missing Logcat callback: $callback" }
}
Write-Output 'PASS: Lifecycle callback messages are present in Logcat'
Write-Output 'All runtime checks passed.'
