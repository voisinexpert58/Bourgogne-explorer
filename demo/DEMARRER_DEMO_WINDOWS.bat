@echo off
chcp 65001 >nul
cd /d "%~dp0.."
where npm >nul 2>nul
if errorlevel 1 (
  echo Installez Node.js 22 puis relancez ce fichier.
  pause
  exit /b 1
)
if not exist node_modules (
  echo Installez les dependances avec npm ci depuis ce dossier.
  pause
  exit /b 1
)
echo Explorer : http://127.0.0.1:5173/index.html
echo Pro : http://127.0.0.1:5173/pro.html
echo Espace particulier : http://127.0.0.1:5173/particulier.html
echo Reservations recues : http://127.0.0.1:5173/reservations.html
echo Livrets d'accueil : http://127.0.0.1:5173/livrets.html
echo Voir SUPABASE-INTEGRATION.md pour configurer la connexion.
call npm run dev -- --port 5173 --strictPort
pause

