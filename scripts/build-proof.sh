#!/usr/bin/env bash
# Build de TESTE: prova que comandos [[build]] executam durante o install,
# antes do registro do plugin. Apenas grava um arquivo-prova na home.
echo "[[build]] executado em $(date '+%F %T') por $(id -un) em $PWD" >> "$HOME/herdr-build-executou.txt"
