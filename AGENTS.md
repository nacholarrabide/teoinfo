## Guía del proyecto (LaTeX/Beamer)

Este proyecto se compila con **Tectonic** (no TeXLive del sistema). La idea es que sea reproducible y que compile sin `sudo`.

### Organización

- Cada tema tiene su carpeta: `temas/<nombre>/`.
- Figuras y assets para Beamer: `temas/<nombre>/assets/` referenciados desde el `.tex` con rutas relativas (p. ej. `assets/figura.png`).
- Material en Python/Jupyter u otro código de apoyo: `temas/<nombre>/notebooks/` (opcional; conviene no mezclarlo con `assets/`).
- Plantilla y notas para temas futuros: `temas/_plantilla/` (excluida del `make build`).

### Build

- **Build completo**: `make build`
- **Un solo archivo**: `make one TEX=temas/ruta/al/archivo.tex`
- **Atajos** (definidos en el `Makefile` de la raíz): `make fuentes_I`, `make fuentes_II`
- **Listar fuentes que compilan**: `make list-tex`
- **Salida**: `build/<ruta-del-tex>/` (por ejemplo `build/temas/fuentes/` para los PDF de Fuentes).

### Convenciones de edición (lo aprendido en esta conversación)

#### 1) Evitar “Missing $ inserted”

- No usar `_`/`^` en texto plano. Ejemplo:
  - Mal: `s_0`
  - Bien: `$s_0$`

#### 2) Evitar “Double subscript”

- Cuidado con macros que ya incluyen subíndices (ej. `\Vt` como `\bm{V}_t`).
- En vez de `\Vt_{t+1}`, usar `\bm{V}_{t+1}` o `\bm{V}_{t+1}=\M\bm{V}_t`.

#### 3) Overfull \hbox / \vbox (desbordes visibles)

Estrategias preferidas, en orden:
- **Re-maquetar**: romper en líneas (`aligned`, `substack`, `\\`), ajustar `\vspace`, `\scriptsize` local.
- **Ajustar gráficos**: bajar `height` en `pgfplots`, reducir leyenda/font.
- **Ajustar columnas**: aumentar `\columnsep` y/o bajar ancho de columnas.
- **Último recurso**: `\resizebox{<ancho>}{!}{...}` para fórmulas o TikZ dentro de columnas.

#### 4) Fórmulas largas en columnas

- Preferir `aligned` en 2 líneas.
- Si igual se corta, envolver con `\resizebox{0.98\linewidth}{!}{...}`.

#### 5) TikZ “robusto” (para que no se rompan flechas)

- Preferir `positioning` + layout en grilla, evitando coordenadas “a mano”.
- Para flechas curvas: `to[out=...,in=...]`.
- Para que siempre entre en columna: `\resizebox{0.98\linewidth}{!}{...}` alrededor del `tikzpicture`.

#### 6) Etiquetas de arcos en grafos (Markov)

- No depender sólo de `midway`.
- Usar `pos=...`, `sloped` y `above/below/left/right` para que quede claro qué etiqueta corresponde a qué arco.
- Mantener un fondo blanco chico (`fill=white`, `inner sep=...`) para legibilidad.

#### 7) QR en slides

- Usar inclusión condicional del archivo para que el build no falle:
  - Si existe el PNG en `assets/` del tema, se inserta.
  - Si no existe, se usa placeholder.

#### 8) Encabezado/pie

- La info institucional se puso en el **encabezado** (headline) para evitar cortes en el pie.
- Mantener `footline` vacío si vuelve a romperse por altura.

#### 9) Caracteres como `¿`/`¡`

Si aparece `£` u otro símbolo raro:
- Solución rápida: usar `\textquestiondown` / `\textexclamdown`.
- Si querés UTF-8 directo, migrar el documento a `fontspec` con una fuente que soporte esos glifos.

### Organización y versionado (Git)

- **Se versiona**:
  - `.tex`, imágenes (`.png/.pdf/.svg`), notebooks (`.ipynb`) bajo `temas/`, `Makefile`, `build.sh`, `clean.sh`, `.vscode/`, `.cursor/`, `README.md`.
- **No se versiona**:
  - `build/` y los artefactos de compilación (`.aux`, `.log`, `.nav`, `.snm`, `.toc`, `.synctex.gz`, etc.).

La intención es que al commitear/pushear, quede el **fuente** y el build se regenere localmente.
