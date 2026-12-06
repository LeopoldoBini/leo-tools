#!/usr/bin/env bash
# Prueba de carpeta.sh: bash scripts/carpeta.test.sh (sale 0 si todo pasa).
set -uo pipefail
aqui=$(cd "$(dirname "$0")" && pwd)
t=$(mktemp -d); trap 'rm -rf "$t"' EXIT
mkdir -p "$t/a/radar/.git" "$t/a/radar-web/.git" "$t/b/Acervo/app/.git" "$t/b/suelta"
export CARPETA_RAICES="$t/a $t/b $t/no-existe"
fallas=0
es() { # es <descripción> <código esperado> <salida esperada> -- <args>
  local d=$1 c=$2 s=$3; shift 4
  local salida codigo; salida=$(bash "$aqui/carpeta.sh" "$@"); codigo=$?
  if [ "$codigo" = "$c" ] && [ "$salida" = "$s" ]; then echo "ok   $d"
  else echo "FALLA $d: salió ${codigo} con «${salida}»"; fallas=$((fallas + 1)); fi
}
es "una ruta existente va tal cual, tenga .git o no" 0 "$t/b/suelta" -- "$t/b/suelta"
es "un fragmento con un solo repo da ese repo"       0 "$t/b/Acervo/app" -- app
es "sin distinguir mayúsculas"                        0 "$t/a/radar-web" -- WEB
es "nunca elige entre varios"                         2 "ambiguo:
$t/a/radar-web
$t/a/radar" -- radar
es "sin repos que coincidan"                          2 "sin coincidencias" -- nada
[ "$fallas" = 0 ]
