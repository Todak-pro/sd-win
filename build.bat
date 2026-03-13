@echo off
chcp 65001 >nul
title 스톡 다이어리 — 빌드

echo.
echo  ╔══════════════════════════════════════════════╗
echo  ║      스톡 다이어리  빌드 도구 v1.0          ║
echo  ║      by Todak-pro                           ║
echo  ╚══════════════════════════════════════════════╝
echo.

where node >nul 2>&1
if %errorlevel% neq 0 (
    echo  [오류] Node.js 가 설치되어 있지 않습니다.
    echo   다운로드: https://nodejs.org  (LTS 권장)
    pause & exit /b 1
)
for /f "tokens=*" %%v in ('node --version') do set NODEVER=%%v
echo  Node.js %NODEVER% 확인됨
echo.

if not exist "node_modules\" (
    echo  [1/2] 패키지 설치 중 (최초 1회, 5~10분 소요)...
    call npm install
    if %errorlevel% neq 0 ( echo  [오류] npm install 실패 & pause & exit /b 1 )
    echo.
) else (
    echo  [1/2] node_modules 존재 — 설치 건너뜀
    echo.
)

echo  [2/2] EXE 빌드 중 (2~5분 소요)...
call npm run build
if %errorlevel% neq 0 ( echo  [오류] 빌드 실패 & pause & exit /b 1 )

echo.
echo  ╔══════════════════════════════════════════════════════════╗
echo  ║  빌드 완료!                                              ║
echo  ╠══════════════════════════════════════════════════════════╣
echo  ║  [설치형]  dist\스톡 다이어리 Setup 1.0.0.exe           ║
echo  ║  [포터블]  dist\스톡 다이어리 1.0.0.exe                 ║
echo  ╚══════════════════════════════════════════════════════════╝
echo.
echo  데이터: %APPDATA%\stock-diary\
echo.
start dist
pause
