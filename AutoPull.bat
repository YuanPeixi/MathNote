@echo off
rem AutoPull.bat
rem 使用：AutoPull.bat
rem 會在必要時自動 stash 未提交改動，pull --rebase，然後 pop stash（若有的話）

setlocal enabledelayedexpansion

rem -------- 檢查 git --------
where git >nul 2>&1
if errorlevel 1 (
  echo ERROR: git 未找到。請先安裝 Git 並確保 PATH 中有 git。
  exit /b 1
)

rem -------- 檢查是否為 git 倉庫 --------
git rev-parse --is-inside-work-tree >nul 2>&1
if errorlevel 1 (
  echo ERROR: 當前目錄不是 git 倉庫。
  exit /b 1
)

rem -------- 獲取當前分支 --------
for /f "delims=" %%b in ('git rev-parse --abbrev-ref HEAD 2^>nul') do set "BRANCH=%%b"
if "%BRANCH%"=="" (
  echo ERROR: 無法獲取當前分支名稱。
  exit /b 1
)

echo 現在分支: %BRANCH%

rem 檢查工作樹是否乾淨
git status --porcelain > "%TEMP%\git_status.tmp"
set "STASHED=0"
for /f "usebackq delims=" %%s in ("%TEMP%\git_status.tmp") do (
  set "LINE=%%s"
  if defined LINE (
    set "STASHED=1"
    goto :DO_STASH
  )
)
:DO_STASH
if "%STASHED%"=="1" (
  rem 建立 stash 記錄
  for /f "tokens=1-3 delims=/ " %%a in ("%DATE%") do set D=%%a-%%b-%%c
  set "STASH_MSG=autopull-stash %D% %TIME%"
  echo 工作樹有未提交改動，正在自動 stash: "%STASH_MSG%"
  git stash push -u -m "%STASH_MSG%"
  if errorlevel 1 (
    echo ERROR: git stash 失敗，取消操作。
    del "%TEMP%\git_status.tmp" >nul 2>&1
    exit /b 1
  )
) else (
  echo 工作樹乾淨，無需 stash。
)

del "%TEMP%\git_status.tmp" >nul 2>&1

echo 正在從 origin/%BRANCH% 拉取最新 (rebase)...
git pull --rebase origin %BRANCH%
if errorlevel 1 (
  echo ERROR: git pull --rebase 失敗。請手動處理衝突或檢查網絡/權限。
  rem 如果剛才 stash 了，請手動 pop 或查看 stash
  exit /b 1
)

if "%STASHED%"=="1" (
  echo 拉取成功，正在 pop stash...
  git stash pop
  if errorlevel 1 (
    echo WARNING: git stash pop 可能導致衝突，請手動解決。
    exit /b 0
  )
)

echo 拉取並應用本地更改完成。
endlocal
exit /b 0