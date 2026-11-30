#!/usr/bin/env bash
# Pane do plugin: exibe o último relatório (gera um se não existir).
set -u
STATE="${HERDR_PLUGIN_STATE_DIR:-${TMPDIR:-/tmp}/demo-risk-audit}"
[ -f "$STATE/report.md" ] || bash "$(dirname "$0")/audit.sh" >/dev/null
less -R "$STATE/report.md"
