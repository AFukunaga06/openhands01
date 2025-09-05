@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

REM === Docker Desktop 起動 ===
echo [*] Docker Desktop を起動します...
start "" "C:\Program Files\Docker\Docker\Docker Desktop.exe"

REM === Docker が応答するまで待機 ===
set /a count=0
:waitloop
docker info >nul 2>&1
if %ERRORLEVEL% neq 0 (
    set /a count+=2
    echo [*] Docker daemon の起動待ち中... !count! 秒経過
    timeout /t 2 >nul
    goto waitloop
)
echo [*] Docker が利用可能になりました。

REM === OpenHands ディレクトリへ移動（環境に合わせて修正） ===
cd /d %USERPROFILE%\OpenHands

REM === compose ファイルを確認して起動 ===
if exist docker-compose.dev.yml (
    docker compose -f docker-compose.dev.yml up
) else if exist docker-compose.yml (
    docker compose -f docker-compose.yml up
) else if exist compose.yaml (
    docker compose -f compose.yaml up
) else (
    echo [!] compose ファイルが見つかりません。ディレクトリを確認してください。
    pause
)

endlocal
