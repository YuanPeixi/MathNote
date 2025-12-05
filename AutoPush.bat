@echo off
rem AutoPush.bat
rem 使用：AutoPush.bat [commit message]
rem 如果没有提供 commit message，会使用 "Auto commit <date> <time>"

setlocal enabledelayedexpansion

rem -------- 检查 git 是否可用 --------
where git >nul 2>&1
if errorlevel 1 (
  echo ERROR: git 未找到。請先安裝 Git 並確保 PATH 中有 git。
  exit /b 1
)

rem -------- 获取提交信息 --------
set "COMMIT_MSG=%*"
if "%COMMIT_MSG%"=="" (
  for /f "tokens=1-3 delims=/ " %%a in ("%DATE%") do set D=%%a-%%b-%%c
  set "COMMIT_MSG=Auto commit %D% %TIME%"
)

rem -------- 检查是否为 git 仓库 --------
git rev-parse --is-inside-work-tree >nul 2>&1
if errorlevel 1 (
  echo ERROR: 當前目錄不是 git 倉庫。
  exit /b 1
)

rem -------- 获取当前分支 --------
for /f "delims=" %%b in ('git rev-parse --abbrev-ref HEAD 2^>nul') do set "BRANCH=%%b"
if "%BRANCH%"=="" (
  echo ERROR: 無法獲取當前分支名稱。
  exit /b 1
)

echo 現在分支: %BRANCH%
echo 正在從 origin/%BRANCH% 拉取最新 (rebase)...
git pull --rebase origin %BRANCH%
if errorlevel 1 (
  echo ERROR: git pull --rebase 失敗。請先手動解決衝突。
  exit /b 1
)

echo 添加所有更改...
git add -A

rem 檢查是否有 staged 的變更
git diff --cached --quiet 2>nul
if errorlevel 1 (
  echo 有變更，正在提交: "%COMMIT_MSG%"
  git commit -m "%COMMIT_MSG%"
  if errorlevel 1 (
    echo ERROR: git commit 失敗。
    exit /b 1
  )
) else (
  echo 沒有需要提交的更改。
)

echo 正在推送到 origin/%BRANCH%...
git push origin %BRANCH%
if errorlevel 1 (
  echo ERROR: git push 失敗。請檢查權限或遠端分支狀態。
  exit /b 1
)

echo 推送完成。
endlocal
exit /b 0