@echo off
SET DIR=%~dp0
SET FILE=%DIR%GreenGold_Billing.vbs
SET SHORTCUT=%USERPROFILE%\Desktop\GreenGold Billing.lnk
powershell -Command "$ws = New-Object -ComObject WScript.Shell; $s = $ws.CreateShortcut('%SHORTCUT%'); $s.TargetPath = '%FILE%'; $s.Description = 'GreenGold Billing Software'; $s.Save()"
echo Desktop shortcut ban gaya!
pause
