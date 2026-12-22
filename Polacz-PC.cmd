@echo off
setlocal
set "BRIDGE_DIR=%~dp0"
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; $d=$env:BRIDGE_DIR; $dest=Join-Path $d 'BRIDGE_3.4.15_Updater.exe'; if(Test-Path -LiteralPath $dest){throw 'Plik docelowy juz istnieje. Przenies go i sprobuj ponownie.'}; $tmp=$dest+'.tmp'; if(Test-Path -LiteralPath $tmp){throw 'Plik tymczasowy juz istnieje.'}; $s=[IO.File]::Open($tmp,[IO.FileMode]::CreateNew); try{for($i=0;$i -lt 16;$i++){ $p=Join-Path (Join-Path $d 'PC') ('pc-{0:D2}.part' -f $i); $f=[IO.File]::OpenRead($p); try{$f.CopyTo($s)}finally{$f.Dispose()} }}finally{$s.Dispose()}; $hash=(Get-FileHash -LiteralPath $tmp -Algorithm SHA256).Hash; if($hash -ne '8741F51F55A34457A95F071567ACFD8E7CFA98DF400C7DD1B1F4C01DA4168E3E'){throw 'Nieprawidlowa suma SHA256. Nie uruchamiaj pliku .tmp.'}; [IO.File]::Move($tmp,$dest); Write-Host ('Gotowe: '+$dest)"
if errorlevel 1 (echo Nie udalo sie polaczyc plikow. & pause & exit /b 1)
pause
