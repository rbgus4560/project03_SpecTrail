<#
1. 목적
   정기 수집에 사용할 명령과 로그 기록

2. 입력
   Python 실행 경로, 프로젝트 폴더

3. 주요 기능
   수집 모듈 실행, 실행 시각과 종료 코드 기록
#>

param([string]$PythonPath = "python")

$ErrorActionPreference = "Stop"

$ProjectPath = $PSScriptRoot
$LogDirectory = Join-Path $ProjectPath "logs"

if (-not (Test-Path $LogDirectory)) {
    New-Item -ItemType Directory -Path $LogDirectory | Out-Null
}

$Timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$LogPath = Join-Path $LogDirectory "daily_crawl_$Timestamp.log"

Set-Location $ProjectPath

"============================================================" | Tee-Object -FilePath $LogPath -Append
"Daily crawl started: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" | Tee-Object -FilePath $LogPath -Append
"Project: $ProjectPath" | Tee-Object -FilePath $LogPath -Append
"============================================================" | Tee-Object -FilePath $LogPath -Append

& $PythonPath -u -m SpecTrail_Crawler.main --seller ALL --category ALL --limit 20 2>&1 |
    Tee-Object -FilePath $LogPath -Append

$ExitCode = $LASTEXITCODE

"============================================================" | Tee-Object -FilePath $LogPath -Append
"Daily crawl finished: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" | Tee-Object -FilePath $LogPath -Append
"Exit code: $ExitCode" | Tee-Object -FilePath $LogPath -Append
"============================================================" | Tee-Object -FilePath $LogPath -Append

exit $ExitCode
