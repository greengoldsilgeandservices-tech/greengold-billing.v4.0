@echo off
SET DIR=%~dp0
SET FILE=%DIR%GreenGoldBilling.html
start msedge --app="file:///%FILE%" --window-size=1280,800
