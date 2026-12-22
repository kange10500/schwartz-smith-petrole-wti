@echo off
chcp 65001 >nul
title CRUDE OIL ANALYSIS — Schwartz & Smith Model

setlocal EnableDelayedExpansion

cls
echo.
echo  ======================================================
echo     CRUDE OIL MARKET ANALYSIS
echo     Schwartz ^& Smith Two-Factor Model
echo  ======================================================
echo.

echo  [1/5] Verification de Python...
python --version >nul 2>&1
if errorlevel 1 (
    echo  [ERREUR] Python introuvable.
    echo  Installez Python 3.9+ depuis : https://www.python.org/downloads/
    pause
    exit /b 1
)
for /f "tokens=*" %%v in ('python --version 2^>^&1') do set PY_VER=%%v
echo  [OK] !PY_VER! detecte

echo.
echo  [2/5] Verification des donnees...
if not exist "Db_CL.xlsx" (
    echo  [ERREUR] Fichier Db_CL.xlsx introuvable !
    echo  Dossier courant : %CD%
    pause
    exit /b 1
)
echo  [OK] Db_CL.xlsx trouve

echo.
echo  [3/5] Verification des librairies Python...
set "PACKAGES=pandas numpy scipy matplotlib plotly openpyxl statsmodels"
set "MISSING="
for %%p in (%PACKAGES%) do (
    python -c "import %%p" >nul 2>&1
    if errorlevel 1 set "MISSING=!MISSING! %%p"
)
if not "!MISSING!"=="" (
    echo  [INFO] Installation de :!MISSING!
    pip install !MISSING! --quiet --upgrade
    if errorlevel 1 (
        echo  [ERREUR] Echec installation. Essayez : pip install !MISSING!
        pause
        exit /b 1
    )
)
echo  [OK] Toutes les librairies sont presentes

echo.
echo  [4/5] Preparation du dossier de sortie...
if not exist "outputs" mkdir outputs
echo  [OK] Dossier outputs/ pret

echo.
echo  [5/5] Lancement de l'analyse...
echo.
echo  ======================================================
echo.

python schwartz_smith_oil.py
set EXIT_CODE=%errorlevel%

echo.
echo  ======================================================
echo.

if %EXIT_CODE% equ 0 (
    echo  [SUCCES] Analyse terminee avec succes !
    echo.
    echo  Fichiers generes :
    echo    - INDEX.html                     (Page d'accueil)
    echo    - outputs\01_candlestick.html
    echo    - outputs\02_decomposition.html
    echo    - outputs\03_forecast_12m.html
    echo    - outputs\04_risk_profile.html
    echo    - outputs\05_stress_test.html
    echo    - outputs\06_backtest.html
    echo    - outputs\PowerBI_Oil_TimeSeries.csv
    echo    - outputs\PowerBI_Oil_Metrics.csv
    echo.
    echo  Ouverture de la page d'accueil...
    timeout /t 2 /nobreak >nul
    if exist "INDEX.html" start "" "INDEX.html"
) else (
    echo  [ERREUR] L'analyse a echoue (code : %EXIT_CODE%)
    echo.
    echo  Verifiez que Db_CL.xlsx contient :
    echo  Date, Symbol, Open, High, Low, Close, Volume
)

echo.
echo  ──────────────────────────────────────────────────────
echo  Appuyez sur une touche pour fermer...
pause >nul
endlocal
