#!/usr/bin/env bash
set -euo pipefail
shopt -s nullglob globstar

skip_plugin_config=false
if [[ ${1:-} == --skip-plugin-config ]]; then
  skip_plugin_config=true
  shift
fi

if (( $# > 1 )) || [[ ${1:-} == --help ]]; then
  printf 'Uso: bash install.sh [--skip-plugin-config] [directorio-del-proyecto]\n'
  if (( $# > 1 )); then exit 2; fi
  exit 0
fi

template="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/template" && pwd -P)"
target="$(cd -- "${1:-.}" && pwd -P)"
if [[ "$target" == / ]]; then
  printf 'El destino debe ser el directorio de un proyecto.\n' >&2
  exit 1
fi

cd -- "$template"
files=(
  .opencode/factory/project.md
  .opencode/agents/factory.md
  .opencode/agents/factory/*.md
  .opencode/commands/factory/*.md
)

for path in .opencode/skills/**/*; do
  if [[ ! -d "$path" || -L "$path" ]]; then
    files+=("$path")
  fi
done

if [[ "$skip_plugin_config" == false ]]; then
  if [[ -e "$target/.opencode/opencode.json" || -L "$target/.opencode/opencode.json" ]]; then
    printf 'Existe .opencode/opencode.json. Consulta «Configuración existente» en README.md.\n' >&2
    exit 1
  fi
  files+=(.opencode/opencode.jsonc)
fi

for file in "${files[@]}"; do
  if [[ ! -f "$file" || -L "$file" ]]; then
    printf 'Archivo inválido en la plantilla: %s\n' "$file" >&2
    exit 1
  fi
  destination="$target/$file"
  if [[ -e "$destination" || -L "$destination" ]]; then
    printf 'Ya existe %s. No se instaló ningún archivo.\n' "$destination" >&2
    exit 1
  fi
  parent="$(dirname -- "$destination")"
  while [[ "$parent" != "$target" ]]; do
    if [[ -L "$parent" || ( -e "$parent" && ! -d "$parent" ) ]]; then
      printf 'No se puede usar este directorio: %s\n' "$parent" >&2
      exit 1
    fi
    parent="$(dirname -- "$parent")"
  done
done

set -o noclobber
for file in "${files[@]}"; do
  destination="$target/$file"
  mkdir -p -- "$(dirname -- "$destination")"
  cat -- "$file" > "$destination"
done

printf 'Fábrica instalada en %s\nConfigura .opencode/factory/project.md y abre el proyecto en OpenCode.\n' "$target"
