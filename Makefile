# Temas bajo temas/<nombre>/ (excluye temas/_plantilla).
TOPIC_DIRS := $(filter-out temas/_plantilla,$(wildcard temas/*))
TEX_SOURCES := $(sort $(foreach d,$(TOPIC_DIRS),$(wildcard $(d)/*.tex)))

.PHONY: build clean list-tex one fuentes_I fuentes_II

build:
	@set -e; for t in $(TEX_SOURCES); do ./build.sh "$$t"; done

list-tex:
	@printf '%s\n' $(TEX_SOURCES)

# Compilar un solo deck: make one TEX=temas/mi_tema/clase_I.tex
one:
	@test -n "$(TEX)" || { echo "Uso: make one TEX=temas/..."; exit 1; }
	./build.sh "$(TEX)"

clean:
	./clean.sh

# Atajos (agregar aquí otros decks mientras no haya colisión de nombres)
fuentes_I:
	./build.sh temas/fuentes/fuentes_I.tex

fuentes_II:
	./build.sh temas/fuentes/fuentes_II.tex
