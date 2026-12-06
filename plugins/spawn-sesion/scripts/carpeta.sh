#!/usr/bin/env bash
# Resuelve dónde abrir una sesión: una ruta existente tal cual, o un fragmento del nombre de un repo.
#
# Uso: carpeta.sh <ruta-o-fragmento>
#   0  imprime la carpeta absoluta
#   2  no hay una sola: imprime «ambiguo:» con los candidatos, uno por línea, o «sin coincidencias»
#
# Los repos se descubren buscando .git cada vez en CARPETA_RAICES (default: ~/Proyectos ~/cuenta-norte):
# el sistema de archivos es el registro, sin lista a mano que se pudra. Ante duda nunca elige: el que
# pregunta es quien llama. Corre igual en otra máquina: ssh <maquina> bash -s -- <fragmento> < carpeta.sh
set -euo pipefail

buscado=${1:?uso: carpeta.sh <ruta-o-fragmento>}

if [ -d "$buscado" ]; then
  (cd "$buscado" && pwd)
  exit 0
fi

aguja=$(printf '%s' "$buscado" | tr '[:upper:]' '[:lower:]')
candidatos=()
for raiz in ${CARPETA_RAICES:-$HOME/Proyectos $HOME/cuenta-norte}; do
  [ -d "$raiz" ] || continue
  while IFS= read -r git; do
    repo=${git%/.git}
    case "$(basename "$repo" | tr '[:upper:]' '[:lower:]')" in
      *"$aguja"*) candidatos+=("$repo") ;;
    esac
  done < <(find "$raiz" -maxdepth 7 -name .git -type d 2>/dev/null | sort)
done

case ${#candidatos[@]} in
  1) printf '%s\n' "${candidatos[0]}" ;;
  0) echo "sin coincidencias"; exit 2 ;;
  *) echo "ambiguo:"; printf '%s\n' "${candidatos[@]}"; exit 2 ;;
esac
