#!/bin/sh
# Valida el formato de participantes.md. Sale con 1 si alguna línea de la lista no cumple.
malas=$(grep '^- ' participantes.md | grep -Ev '^- [^·]+ · [0-9]{4}-[0-9]{2}-[0-9]{2} · .{1,80}$')
if [ -n "$malas" ]; then
  echo "Estas líneas no cumplen el formato «- Nombre Apellido · AAAA-MM-DD · frase de máximo 80 caracteres»:"
  printf '%s\n' "$malas"
  exit 1
fi
echo "participantes.md cumple el formato."
