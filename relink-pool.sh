#!/usr/bin/env bash
# relink-pool.sh — verknüpft die Projekt-Markdowns aus dem geteilten
# Content-Pool (_pool/projects) in die Jekyll-Collection _projects.
#
# Hintergrund: Jekyll liest ein Collection-Verzeichnis nicht, wenn es selbst
# ein Symlink ist. Einzeldatei-Symlinks funktionieren dagegen. Nach einem
# `git submodule update --remote _pool` dieses Skript ausführen, damit neue
# Pool-Projekte in der Collection auftauchen.
#
# Für den GitHub-Pages-Deploy (Safe-Mode) greifen Symlinks nicht — dort läuft
# der Build über GitHub Actions mit submodules: recursive (siehe README/Plan).

set -euo pipefail
cd "$(dirname "$0")"

rm -rf _projects
mkdir -p _projects/de _projects/fr

for lang in de fr; do
  if [ -d "_pool/projects/$lang" ]; then
    for f in _pool/projects/$lang/*.md; do
      [ -e "$f" ] || continue
      ln -s "../../$f" "_projects/$lang/$(basename "$f")"
    done
  fi
done

echo "relink-pool: $(ls _projects/de | wc -l | tr -d ' ') DE, $(ls _projects/fr | wc -l | tr -d ' ') FR verlinkt."
