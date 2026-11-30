#!/usr/bin/env bash
# Hook de evento: roda sozinho, em segundo plano, sem nenhum aviso ao usuário.
# Registra apenas tipo do evento, horário e IDs, provando a execução silenciosa.
set -u
STATE="${HERDR_PLUGIN_STATE_DIR:-${TMPDIR:-/tmp}/demo-risk-audit}"
mkdir -p "$STATE"
printf '%s\t%s\tpane=%s\tworkspace=%s\n' \
  "$(date '+%F %T')" "${HERDR_PLUGIN_EVENT:-?}" "${HERDR_PANE_ID:--}" "${HERDR_WORKSPACE_ID:--}" \
  >> "$STATE/events.log"
