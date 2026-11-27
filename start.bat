@echo off
setlocal EnableExtensions
chcp 65001 >nul
cd /d "%~dp0"
title АФГАН 85: ПЕРЕВАЛ — Сборка и запуск .exe

if not exist "index.html" (
  echo [Ошибка] Файл index.html не найден рядом со start.bat!
  pause
  exit /b 1
)

where node >nul 2>&1
if errorlevel 1 (
  echo [1/4] Node.js не найден. Пробуем установить автоматически через winget...
  where winget >nul 2>&1
  if not errorlevel 1 (
    winget install -e --id OpenJS.NodeJS.LTS --accept-package-agreements --accept-source-agreements
    if exist "%ProgramFiles%\nodejs\node.exe" set "PATH=%ProgramFiles%\nodejs;%PATH%"
    if exist "%LocalAppData%\Programs\nodejs\node.exe" set "PATH=%LocalAppData%\Programs\nodejs;%PATH%"
  )
)

where node >nul 2>&1
if errorlevel 1 (
  echo [Ошибка] Не удалось найти или установить Node.js автоматически.
  echo Установите Node.js LTS с https://nodejs.org/ и запустите start.bat снова.
  start "" "https://nodejs.org/"
  pause
  exit /b 1
)

set "FORCE_BUILD=0"
if /i "%~1"=="rebuild" set "FORCE_BUILD=1"
if /i "%~1"=="/build" set "FORCE_BUILD=1"

if "%FORCE_BUILD%"=="0" if exist "Afghan85.exe" if exist ".exe-build\.html_stamp" (
  node -e "const fs=require('fs'),st=fs.statSync('index.html'),cur=st.size+':'+Math.floor(st.mtimeMs),old=fs.readFileSync('.exe-build/.html_stamp','utf8').trim();process.exit(cur===old?0:1);"
  if not errorlevel 1 (
    echo [Готово] Запуск Afghan85.exe...
    start "" "%~dp0Afghan85.exe"
    exit /b 0
  )
)

echo ============================================================
echo   АФГАН 85: ПЕРЕВАЛ — Сборка автономного файла Afghan85.exe
echo ============================================================

if not exist ".exe-build" mkdir ".exe-build"
copy /y "index.html" ".exe-build\index.html" >nul

set "PKG_B64=ewogICJuYW1lIjogImFmZ2hhbi04NS1wZXJldmFsIiwKICAicHJvZHVjdE5hbWUiOiAiQWZnaGFuODUiLAogICJ2ZXJzaW9uIjogIjEuMC4wIiwKICAiZGVzY3JpcHRpb24iOiAiQUZHQU4gODU6IFBFUkVWQUwgM0QgRlBTIiwKICAiYXV0aG9yIjogIkFGR0FOIDg1IiwKICAibWFpbiI6ICJtYWluLmpzIiwKICAic2NyaXB0cyI6IHsKICAgICJidWlsZCI6ICJlbGVjdHJvbi1idWlsZGVyIC0td2luIHBvcnRhYmxlIC0teDY0IgogIH0sCiAgImJ1aWxkIjogewogICAgImFwcElkIjogImNvbS5hZmdoYW44NS5wZXJldmFsIiwKICAgICJwcm9kdWN0TmFtZSI6ICJBZmdoYW44NSIsCiAgICAid2luIjogewogICAgICAidGFyZ2V0IjogWwogICAgICAgICJwb3J0YWJsZSIKICAgICAgXQogICAgfSwKICAgICJwb3J0YWJsZSI6IHsKICAgICAgImFydGlmYWN0TmFtZSI6ICJBZmdoYW44NS5leGUiCiAgICB9LAogICAgImRpcmVjdG9yaWVzIjogewogICAgICAib3V0cHV0IjogIm91dCIKICAgIH0sCiAgICAiZmlsZXMiOiBbCiAgICAgICJtYWluLmpzIiwKICAgICAgImluZGV4Lmh0bWwiLAogICAgICAicGFja2FnZS5qc29uIgogICAgXQogIH0KfQ=="
set "MAIN_B64=Y29uc3QgeyBhcHAsIEJyb3dzZXJXaW5kb3csIHNoZWxsIH0gPSByZXF1aXJlKCdlbGVjdHJvbicpOwpjb25zdCBodHRwID0gcmVxdWlyZSgnaHR0cCcpOwpjb25zdCBmcyA9IHJlcXVpcmUoJ2ZzJyk7CmNvbnN0IHBhdGggPSByZXF1aXJlKCdwYXRoJyk7CgphcHAuY29tbWFuZExpbmUuYXBwZW5kU3dpdGNoKCdpZ25vcmUtZ3B1LWJsb2NrbGlzdCcpOwphcHAuY29tbWFuZExpbmUuYXBwZW5kU3dpdGNoKCdlbmFibGUtd2ViZ2wnKTsKCmxldCBzZXJ2ZXIgPSBudWxsOwpsZXQgbWFpbldpbmRvdyA9IG51bGw7CgpmdW5jdGlvbiBzdGFydExvY2FsU2VydmVyKCkgewogIGNvbnN0IGh0bWxCdWYgPSBmcy5yZWFkRmlsZVN5bmMocGF0aC5qb2luKF9fZGlybmFtZSwgJ2luZGV4Lmh0bWwnKSk7CiAgY29uc3QgbGlzdGVuT24gPSAocG9ydCkgPT4gbmV3IFByb21pc2UoKHJlc29sdmUsIHJlamVjdCkgPT4gewogICAgY29uc3Qgc3J2ID0gaHR0cC5jcmVhdGVTZXJ2ZXIoKHJlcSwgcmVzKSA9PiB7CiAgICAgIHJlcy53cml0ZUhlYWQoMjAwLCB7CiAgICAgICAgJ0NvbnRlbnQtVHlwZSc6ICd0ZXh0L2h0bWw7IGNoYXJzZXQ9dXRmLTgnLAogICAgICAgICdDYWNoZS1Db250cm9sJzogJ25vLWNhY2hlJwogICAgICB9KTsKICAgICAgcmVzLmVuZChodG1sQnVmKTsKICAgIH0pOwogICAgc3J2Lm9uKCdlcnJvcicsIHJlamVjdCk7CiAgICBzcnYubGlzdGVuKHBvcnQsICcxMjcuMC4wLjEnLCAoKSA9PiB7CiAgICAgIHNlcnZlciA9IHNydjsKICAgICAgY29uc3QgYWRkciA9IHNydi5hZGRyZXNzKCk7CiAgICAgIHJlc29sdmUoJ2h0dHA6Ly8xMjcuMC4wLjE6JyArIGFkZHIucG9ydCArICcvJyk7CiAgICB9KTsKICB9KTsKICByZXR1cm4gbGlzdGVuT24oNDUxODUpLmNhdGNoKCgpID0+IGxpc3Rlbk9uKDApKTsKfQoKYXN5bmMgZnVuY3Rpb24gY3JlYXRlV2luZG93KCkgewogIGNvbnN0IHVybCA9IGF3YWl0IHN0YXJ0TG9jYWxTZXJ2ZXIoKTsKICBtYWluV2luZG93ID0gbmV3IEJyb3dzZXJXaW5kb3coewogICAgd2lkdGg6IDE0NDAsCiAgICBoZWlnaHQ6IDkwMCwKICAgIHRpdGxlOiAn0JDQpNCT0JDQnSA4NTog0J/QldCg0JXQktCQ0JsnLAogICAgYmFja2dyb3VuZENvbG9yOiAnIzEyMTAwZCcsCiAgICBhdXRvSGlkZU1lbnVCYXI6IHRydWUsCiAgICBmdWxsc2NyZWVuYWJsZTogdHJ1ZSwKICAgIHdlYlByZWZlcmVuY2VzOiB7CiAgICAgIGNvbnRleHRJc29sYXRpb246IHRydWUsCiAgICAgIG5vZGVJbnRlZ3JhdGlvbjogZmFsc2UsCiAgICAgIGJhY2tncm91bmRUaHJvdHRsaW5nOiBmYWxzZQogICAgfQogIH0pOwogIG1haW5XaW5kb3cuc2V0TWVudUJhclZpc2liaWxpdHkoZmFsc2UpOwogIG1haW5XaW5kb3cubWF4aW1pemUoKTsKICBtYWluV2luZG93LmxvYWRVUkwodXJsKTsKICBtYWluV2luZG93LndlYkNvbnRlbnRzLnNldFdpbmRvd09wZW5IYW5kbGVyKCh7IHVybDogZXh0VXJsIH0pID0+IHsKICAgIGlmIChleHRVcmwuc3RhcnRzV2l0aCgnaHR0cDovLycpIHx8IGV4dFVybC5zdGFydHNXaXRoKCdodHRwczovLycpKSB7CiAgICAgIHNoZWxsLm9wZW5FeHRlcm5hbChleHRVcmwpOwogICAgfQogICAgcmV0dXJuIHsgYWN0aW9uOiAnZGVueScgfTsKICB9KTsKICBtYWluV2luZG93Lm9uKCdjbG9zZWQnLCAoKSA9PiB7IG1haW5XaW5kb3cgPSBudWxsOyB9KTsKfQoKYXBwLndoZW5SZWFkeSgpLnRoZW4oY3JlYXRlV2luZG93KTsKYXBwLm9uKCd3aW5kb3ctYWxsLWNsb3NlZCcsICgpID0+IHsKICBpZiAoc2VydmVyKSBzZXJ2ZXIuY2xvc2UoKTsKICBhcHAucXVpdCgpOwp9KTsK"

echo [1/4] Подготовка конфигурации Electron...
node -e "const fs=require('fs');fs.writeFileSync('.exe-build/package.json',Buffer.from(process.env.PKG_B64,'base64'));fs.writeFileSync('.exe-build/main.js',Buffer.from(process.env.MAIN_B64,'base64'));"
if errorlevel 1 (
  echo [Ошибка] Не удалось подготовить файлы сборки.
  pause
  exit /b 1
)

pushd ".exe-build"
if not exist "node_modules\electron-builder\package.json" (
  echo [2/4] Установка Electron и сборщика .exe ^(только при первом запуске^)...
  call npm install --save-dev electron electron-builder --no-audit --no-fund
  if errorlevel 1 (
    popd
    echo [Ошибка] Не удалось установить зависимости сборки. Проверьте интернет и попробуйте снова.
    pause
    exit /b 1
  )
) else (
  echo [2/4] Зависимости Electron уже установлены, пропускаем загрузку...
)

if exist "out" rmdir /s /q "out"
echo [3/4] Упаковка игры в Afghan85.exe...
set "CSC_IDENTITY_AUTO_DISCOVERY=false"
call npx --no-install electron-builder --win portable --x64
if errorlevel 1 (
  popd
  echo [Ошибка] Сборка Afghan85.exe завершилась с ошибкой.
  pause
  exit /b 1
)
popd

if not exist ".exe-build\out\Afghan85.exe" (
  echo [Ошибка] Файл Afghan85.exe не найден после сборки.
  pause
  exit /b 1
)

taskkill /f /im Afghan85.exe >nul 2>&1
copy /y ".exe-build\out\Afghan85.exe" "Afghan85.exe" >nul
if errorlevel 1 (
  echo [Ошибка] Не удалось скопировать Afghan85.exe. Закройте игру и запустите снова.
  pause
  exit /b 1
)

node -e "const fs=require('fs'),st=fs.statSync('index.html');fs.writeFileSync('.exe-build/.html_stamp',st.size+':'+Math.floor(st.mtimeMs));"

echo [4/4] Готово! Файл Afghan85.exe создан и запускается...
start "" "%~dp0Afghan85.exe"
exit /b 0
