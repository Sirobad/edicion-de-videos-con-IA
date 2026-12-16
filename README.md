# Edición de Videos con IA — B&M Neumáticos

Repositorio con las herramientas, guías y recursos base necesarios para editar videos y piezas gráficas de **B&M Neumáticos** con IA. *(Las producciones finales, material crudo, carruseles y proyectos generados permanecen únicamente en local y están excluidos en `.gitignore`.)*

## Contenido del repositorio

```text
Editor de videos IA/
├── Hoja_de_Marca.md              # Guía oficial de estilo, colores, tipografías, ritmo y audio
├── Referencias/
│   ├── logo_bm.png               # Logo oficial B&M transparente
│   ├── logo_aplus.png            # Logo oficial APLUS
│   └── referencias_urls.txt      # Links de los 7 reels de referencia (@bym.srl)
├── scripts/
│   └── setup_herramientas.ps1    # Script de instalación rápida de herramientas en Windows
├── Material crudo/               # Carpeta local de material crudo (ignorada en Git)
└── Exportaciones/                # Carpeta local de entregas finales (ignorada en Git)
```

## Stack de herramientas

1. **HyperFrames** (`npm i -g hyperframes`) — Composiciones HTML/GSAP renderizadas a video y placas PNG.
2. **Remotion** (`npm i -g @remotion/cli`) — Alternativa React para video programático.
3. **FFmpeg & FFprobe** — Procesamiento de video, normalización `-14 LUFS` y encoding.
4. **whisper.cpp (CUDA)** — Transcripción acelerada por GPU NVIDIA para subtítulos.
5. **yt-dlp + Deno** — Descarga de reels y referencias.
6. **ImageMagick (`magick`)** — Conversión HEIC, retoque sutil de color y fondos blur.
7. **PySceneDetect (`scenedetect`)** — Detección automática de cortes y ritmo.

### Instalación rápida en Windows

```powershell
.\scripts\setup_herramientas.ps1
```

### Descargar los 7 reels de referencia en `Referencias/`

```powershell
Get-Content Referencias\referencias_urls.txt | ForEach-Object -Begin {$i=1} -Process {
  if ($_ -match '^https://') {
    $p = "{0:D2}" -f $i++
    yt-dlp -f "bestvideo+bestaudio/best" --merge-output-format mp4 -o "Referencias\${p}_bym_%(id)s.%(ext)s" $_
  }
}
```
