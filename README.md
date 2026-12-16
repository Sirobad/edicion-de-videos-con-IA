# Edición de Videos con IA — B&M Neumáticos

Repositorio central con toda la configuración, identidad de marca, logos, plantillas editables de HyperFrames y guía de herramientas necesarias para editar videos verticales (9:16) de **B&M Neumáticos** con IA.

## Estructura del workspace

```text
Editor de videos IA/
├── Hoja_de_Marca.md              # Guía oficial de estilo, colores, tipografías, ritmo y audio
├── Material crudo/               # Clips y fotos crudas de cada video (ignorado en Git)
├── Referencias/
│   ├── logo_bm.png               # Logo oficial B&M transparente
│   ├── logo_aplus.png            # Logo oficial APLUS
│   └── referencias_urls.txt      # Links de los 7 reels de referencia (@bym.srl)
├── Proyectos/                    # Plantillas y proyectos editables en HyperFrames (HTML/CSS/GSAP)
│   ├── Dia_del_Camionero_Logistica/
│   └── Llegada_Neumaticos_Aplus/
├── Exportaciones/                # Renders finales listos para publicar (ignorado en Git)
└── scripts/
    └── setup_herramientas.ps1    # Script de instalación rápida de herramientas en Windows
```

## Reglas rápidas de marca (resumen de `Hoja_de_Marca.md`)

- **Formato:** `1080 × 1920` (9:16 Reels) · `30 fps` · MP4 (H.264 + AAC) · Audio normalizado a **`-14.0 LUFS`**.
- **Colores:** Amarillo B&M `#FFD300` · Blanco `#FFFFFF` · Negro `#000000` · Rojo sketch `#F91F20`.
- **Tipografías:** Display condensada Black en MAYÚSCULAS (`Oswald` / `Anton`) + geométrica limpia (`Montserrat` / `Inter`).
- **Ubicación en placa final:** `Corral de Bustos (Casa Central) · Rosario y Zona`.
- **Control de calidad:** Descartar tomas con sobreexposición/contraluz fuerte y priorizar luz pareja.

## Stack de herramientas

1. **HyperFrames** (`npm i -g hyperframes`) — Composiciones HTML/GSAP renderizadas a video.
2. **Remotion** (`npm i -g @remotion/cli`) — Alternativa React para video programático.
3. **FFmpeg & FFprobe** — Procesamiento de video, normalización `-14 LUFS` y encoding.
4. **whisper.cpp (CUDA)** — Transcripción acelerada por GPU NVIDIA para subtítulos.
5. **yt-dlp + Deno** — Descarga de reels y referencias.
6. **ImageMagick (`magick`)** — Conversión HEIC, retoque sutil de color y fondos blur.
7. **PySceneDetect (`scenedetect`)** — Detección automática de cortes y ritmo.

Para instalar el entorno en otra PC con Windows:

```powershell
.\scripts\setup_herramientas.ps1
```

Para volver a descargar los 7 reels de referencia en `Referencias/`:

```powershell
Get-Content Referencias\referencias_urls.txt | ForEach-Object -Begin {$i=1} -Process {
  if ($_ -match '^https://') {
    $p = "{0:D2}" -f $i++
    yt-dlp -f "bestvideo+bestaudio/best" --merge-output-format mp4 -o "Referencias\${p}_bym_%(id)s.%(ext)s" $_
  }
}
```
