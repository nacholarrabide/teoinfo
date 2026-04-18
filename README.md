# Teoría de la Información — clases (Beamer)

Material de teoría en **Beamer**, organizado por **tema** bajo `temas/`. Cada tema puede incluir además **notebooks** (Python/Jupyter) en `temas/<tema>/notebooks/`. El repositorio puede llamarse, por ejemplo, `TeoriaDeLaInformacion-Clases` al publicarlo en GitHub (nombre sugerido; renombrá la carpeta local al clonar si querés que coincida).

## Estructura

```
temas/
  fuentes/           # tema actual: Fuentes
    assets/          # figuras, QR, etc. (referencias desde .tex)
    notebooks/       # Jupyter u otro material de código (opcional)
    fuentes_I.tex
    fuentes_II.tex
  _plantilla/        # ejemplo y notas para temas nuevos (no entra en `make build`)
build/               # salida (no versionar): refleja rutas, p. ej. build/temas/fuentes/*.pdf
```

## Compilar

Requisito: [Tectonic](https://tectonic-typesetting.github.io/) en el `PATH`.

```bash
make build          # todos los decks de todos los temas
make fuentes_I      # atajo al tema Fuentes
make fuentes_II
make one TEX=temas/mi_tema/mi_archivo.tex
make list-tex       # lista de .tex que entran en build
```

Salida: PDF (y auxiliares) en `build/<misma-ruta-que-el-.tex>/`, por ejemplo `build/temas/fuentes/fuentes_I.pdf`.

## Limpiar

```bash
make clean    # borra build/
```

## VS Code / Cursor

Extensión recomendada: **LaTeX Workshop** (`James-Yu.latex-workshop`). La receta por defecto usa `build.sh` y el mismo esquema de carpetas bajo `build/` que `make`.

## Instalar Tectonic sin admin

```bash
mkdir -p "$HOME/.local/bin"
tmpdir="$(mktemp -d)" && cd "$tmpdir"
curl --proto '=https' --tlsv1.2 -fsSL https://drop-sh.fullyjustified.net | sh
chmod +x tectonic
mv tectonic "$HOME/.local/bin/tectonic"
```

Si `~/.local/bin` no está en el `PATH`, agregalo (por ejemplo en `~/.bashrc`):

```bash
export PATH="$HOME/.local/bin:$PATH"
```

## Tema nuevo

Ver `temas/_plantilla/README.md` y `ejemplo-clase.tex`.
