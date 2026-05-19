@echo off
:: ============================================================
:: veresiye-bildirim.bat
:: Python ile yerel sunucu baslatir, sayfayi http://localhost
:: uzerinden acar (Chrome bildirim iznini bu sekilde kalici kaydeder).
:: ============================================================

set "PORT=8791"
set "URL=http://localhost:%PORT%/veresiye-takip.html"

:: --- Google Chrome konumlari ---
set "C1=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
set "C2=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
set "C3=%LocalAppData%\Google\Chrome\Application\chrome.exe"

:: --- Microsoft Edge konumlari ---
set "E1=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
set "E2=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"

:: Bat dosyasinin bulundugu klasore gec, oradan sunucu baslat
cd /d "%~dp0"
start "" /B python -m http.server %PORT%

:: Sunucunun hazir olmasi icin 2 saniye bekle
timeout /t 2 /nobreak >nul

:: Tarayiciyi ac
if exist "%C1%" ( start "" "%C1%" --start-minimized "%URL%" & goto :bitti )
if exist "%C2%" ( start "" "%C2%" --start-minimized "%URL%" & goto :bitti )
if exist "%C3%" ( start "" "%C3%" --start-minimized "%URL%" & goto :bitti )
if exist "%E1%" ( start "" "%E1%" --start-minimized "%URL%" & goto :bitti )
if exist "%E2%" ( start "" "%E2%" --start-minimized "%URL%" & goto :bitti )

start "" "%URL%"

:bitti
