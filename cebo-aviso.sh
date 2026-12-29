#!/usr/bin/env bash
# Sigue el registro de auditd y manda un aviso al teléfono (ntfy) por cada acceso al cebo.
# Lo corre el servicio cebo-aviso. Avisa desde que arranca: lo que pase con el servicio frenado
# queda en el registro (ausearch -k cebo), pero no genera aviso.
#
# No usa «ausearch --checkpoint»: probado el 21-dic en Debian 13, dio por corrupto su propio punto
# de lectura (código 12) y no avisó más.
set -euo pipefail

CONF=${CONF:-/etc/cebo-aviso.conf}
LOG=${LOG:-/var/log/audit/audit.log}
# shellcheck source=/dev/null
source "$CONF"
: "${NTFY_URL:?falta NTFY_URL en $CONF}"
[[ -r $LOG ]] || { echo "No puedo leer $LOG" >&2; exit 1; }

campo() { sed -nE "s/.[[:space:]]$1=\"?([^\" ]+)\"?./\1/p" <<<"$2"; }

nombre() {
  if [[ $1 == 4294967295 ]]; then echo "sin sesión"; else id -nu "$1" 2>/dev/null || echo "$1"; fi
}

tail -n 0 -F "$LOG" 2>/dev/null | while IFS= read -r linea; do
  # items=0 es la carga de la regla con auditctl: lleva la clave «cebo» pero no toca el archivo.
  [[ $linea == type=SYSCALL*'key="cebo"'* && $linea != " items=0 " ]] || continue
  texto="Entró como $(nombre "$(campo auid "$linea")"), actuó como $(nombre "$(campo uid "$linea")"), con $(campo exe "$linea")"
  echo "$texto"
  curl -fsS -m 10 -H "Title: Atacado por una IA tonta" -H "Priority: urgent" \
    -d "$texto" "$NTFY_URL" >/dev/null || echo "No pude mandar el aviso" >&2
done
