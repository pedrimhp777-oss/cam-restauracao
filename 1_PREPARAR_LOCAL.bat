@echo off
chcp 65001 >nul
title CAM - Limpeza rapida local (FFmpeg)
setlocal

echo ================================================
echo   LIMPEZA RAPIDA LOCAL - CAM / VIDEO BAIXO
echo   Roda no notebook, sem GPU, 100%% gratuito
echo ================================================
echo.

where ffmpeg >nul 2>nul
if errorlevel 1 (
  echo [ERRO] FFmpeg nao encontrado no PATH.
  echo Instale gratis com este comando (abre o terminal como usuario normal):
  echo   winget install Gyan.FFmpeg
  echo Depois feche esta janela, abra outra e tente de novo.
  echo.
  pause
  exit /b 1
)

if not "%~1"=="" (
  set "ENTRADA=%~1"
) else (
  set /p "ENTRADA=Arraste o arquivo MP4 para esta janela e pressione Enter: "
)
set "ENTRADA=%ENTRADA:"=%"

if not exist "%ENTRADA%" (
  echo [ERRO] Arquivo nao encontrado: %ENTRADA%
  echo.
  pause
  exit /b 1
)

set "SAIDA=%~dp0limpo_local.mp4"
echo.
echo Entrada: %ENTRADA%
echo Saida  : %SAIDA%
echo.
echo Processando... (pode demorar alguns minutos)
echo.

ffmpeg -y -hide_banner -i "%ENTRADA%" ^
  -vf "deshake,hqdn3d=1.5:1.5:6:6,unsharp=5:5:0.5,eq=contrast=1.05:saturation=1.05" ^
  -af "highpass=f=80,lowpass=f=14000,afftdn=nf=-25,acompressor=threshold=-20dB:ratio=2:attack=20:release=250,loudnorm=I=-16:TP=-1.5:LRA=11" ^
  -c:v libx264 -preset fast -crf 18 ^
  -c:a aac -b:a 192k ^
  "%SAIDA%"

if errorlevel 1 (
  echo.
  echo [ERRO] O FFmpeg falhou. Copie a mensagem acima e me mande.
  echo.
  pause
  exit /b 1
)

echo.
echo ================================================
echo   PRONTO! Arquivo gerado:
echo   %SAIDA%
echo ================================================
echo.
echo Este foi so o passo 1 (limpeza basica).
echo Para a parte com IA (DeepFilterNet + Demucs + Real-ESRGAN),
echo use o notebook CAM_Restauracao_Colab.ipynb - veja LEIA-ME.txt
echo.
pause
