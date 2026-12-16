# Script de instalación del entorno de edición de videos con IA (Windows)
Write-Host "Instalando herramientas base via winget..." -ForegroundColor Yellow
winget install --id Gyan.FFmpeg -e --accept-package-agreements --accept-source-agreements
winget install --id yt-dlp.yt-dlp -e --accept-package-agreements --accept-source-agreements
winget install --id DenoLand.Deno -e --accept-package-agreements --accept-source-agreements
winget install --id ImageMagick.ImageMagick -e --accept-package-agreements --accept-source-agreements

Write-Host "Instalando HyperFrames y Remotion CLI..." -ForegroundColor Yellow
npm install -g hyperframes @remotion/cli

Write-Host "Instalando PySceneDetect..." -ForegroundColor Yellow
pip install scenedetect opencv-python-headless

Write-Host "Listo. Para whisper.cpp con CUDA, descargar el release Windows CUDA de https://github.com/ggml-org/whisper.cpp/releases y definir HYPERFRAMES_WHISPER_PATH." -ForegroundColor Green
