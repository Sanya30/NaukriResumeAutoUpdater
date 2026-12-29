$ErrorActionPreference = 'Stop'
$project = $PSScriptRoot
$jar = Join-Path $project 'target\nakuri-1.0-SNAPSHOT.jar'
$logDir = Join-Path $env:LOCALAPPDATA 'NaukriResumeAutoUpdater\logs'
$log = Join-Path $logDir 'updater.log'
New-Item -ItemType Directory -Path $logDir -Force | Out-Null
if (-not (Test-Path -LiteralPath $jar)) { throw "Runnable JAR not found: $jar" }
$java = (Get-Command java.exe -ErrorAction Stop).Source
"`r`n===== $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss zzz') =====" | Out-File -LiteralPath $log -Append -Encoding utf8
& $java -jar $jar *>> $log
$exitCode = $LASTEXITCODE
"Exit code: $exitCode" | Out-File -LiteralPath $log -Append -Encoding utf8
exit $exitCode
