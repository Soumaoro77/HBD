@echo off
cd /d "%~dp0"

echo Conversion des images JPG en WEBP...
for %%i in (*.jpg) do (
  squoosh-cli --webp "{quality:75}" "%%i"
)

echo Conversion des vidéos MP4 en WEBM...
for %%i in (*.mp4) do (
  ffmpeg -i "%%i" -c:v libvpx-vp9 -b:v 1M -c:a libopus "%%~ni.webm"
)

echo Conversion terminée !
pause
