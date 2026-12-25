# deemo-wechat background starter: wx daemon + AstrBot, skip already-listening parts.
# Place at %USERPROFILE%\deemo-wechat\start-deemo.ps1
# Scheduled task: logon + 30s delay, powershell -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File "<root>\start-deemo.ps1"
$ErrorActionPreference = 'Continue'
$root = Join-Path $env:USERPROFILE 'deemo-wechat'
$logs = Join-Path $root 'logs'
New-Item -ItemType Directory -Force -Path $logs | Out-Null
$log = Join-Path $logs ("autostart-" + (Get-Date -Format 'yyyyMMdd') + ".log")
function Log($m) { "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') $m" | Tee-Object -FilePath $log -Append }
function Listening($port) {
  [bool](Get-NetTCPConnection -State Listen -LocalPort $port -ErrorAction SilentlyContinue |
    Where-Object { $_.LocalAddress -eq '127.0.0.1' })
}

Log 'start-deemo begin'

if (Listening 6174) {
  Log 'wx daemon already listening 6174, skip'
} else {
  $env:AGENT_WECHAT_DATA_DIR = Join-Path $root 'data'
  & (Join-Path $root 'bin\wx.exe') --listen 127.0.0.1:6174 daemon start | Out-Null
  $deadline = (Get-Date).AddSeconds(30)
  while (-not (Listening 6174) -and (Get-Date) -lt $deadline) { Start-Sleep -Seconds 1 }
  if (Listening 6174) { Log 'wx daemon up 6174' } else { Log 'wx daemon FAILED to listen 6174' }
}

if (Listening 6185) {
  Log 'astrbot already listening 6185, skip'
} else {
  $astrbot = Join-Path $env:USERPROFILE '.local\bin\astrbot.exe'
  # Working directory MUST be <root>\astrbot, otherwise AstrBot creates a fresh empty data instance.
  Start-Process -FilePath $astrbot -ArgumentList 'run' -WorkingDirectory (Join-Path $root 'astrbot') `
    -WindowStyle Hidden `
    -RedirectStandardOutput (Join-Path $logs 'astrbot-out.log') `
    -RedirectStandardError  (Join-Path $logs 'astrbot-err.log')
  $deadline = (Get-Date).AddSeconds(90)
  while (-not (Listening 6185) -and (Get-Date) -lt $deadline) { Start-Sleep -Seconds 2 }
  if (Listening 6185) {
    Log 'astrbot up'
  } else {
    Log 'astrbot FAILED to listen 6185, tail of astrbot-err.log:'
    Get-Content (Join-Path $logs 'astrbot-err.log') -Tail 20 -ErrorAction SilentlyContinue |
      ForEach-Object { Log "  $_" }
  }
}

Log 'start-deemo done'
