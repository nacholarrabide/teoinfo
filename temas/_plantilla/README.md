# Plantilla para un tema nuevo

1. Copiar la carpeta de un tema existente (por ejemplo `temas/fuentes`) o crear:

   `temas/<nombre-del-tema>/`

2. Dentro del tema, conviene mantener:

   - `*.tex` — un archivo por clase / deck
   - `assets/` — figuras, QR, etc. referenciados con rutas relativas al `.tex` (p. ej. `assets/foo.png`)
   - `notebooks/` — (opcional) Jupyter o scripts de apoyo a la clase; no participan del `make build`

3. **Nombre de archivos**: usá prefijos únicos por tema (`mitema_clase01.tex`) o rutas bajo `temas/...` para evitar que dos decks distintos generen el mismo `clase01.pdf` en `build/`.

4. Compilar desde la raíz del repo:

   ```bash
   make one TEX=temas/<nombre-del-tema>/archivo.tex
   make build    # todos los .tex de todos los temas (excepto _plantilla)
   ```

5. Atajos `make fuentes_I`: agregalos en el `Makefile` de la raíz si querés nombres cortos.

6. Ver `ejemplo-clase.tex` en esta carpeta como esqueleto mínimo (no se compila con `make build` porque `_plantilla` está excluida).
