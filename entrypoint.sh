#!/usr/bin/env bash
# Entrypoint de ia-lab: enlaza addyosmani/agent-skills para que opencode
# las descubra y luego ejecuta el comando del contenedor.
set -euo pipefail

REPO="${AGENT_SKILLS_DIR:-/opt/agent-skills}"
SKILLS_DIR="$HOME/.config/opencode/skills"

mkdir -p "$SKILLS_DIR" "$HOME/.config/opencode"

# 1) Enlaza cada skill (idempotente) para que opencode la use via el tool "skill"
if [ -d "$REPO/skills" ]; then
  for d in "$REPO"/skills/*/; do
    [ -d "$d" ] || continue
    name="$(basename "$d")"
    ln -sfn "$d" "$SKILLS_DIR/addyosmani-$name"
  done
  # checklists compartidos (definition-of-done, testing-patterns, security-checklist...)
  ln -sfn "$REPO/references" "$HOME/.config/opencode/references" 2>/dev/null || true
  # personas de agente (test-engineer, security-auditor, code-reviewer...)
  ln -sfn "$REPO/agents" "$HOME/.config/opencode/agents" 2>/dev/null || true
fi

echo "[entrypoint] opencode: $(command -v opencode || echo 'NO ENCONTRADO')"
echo "[entrypoint] skills cableadas: $(ls "$SKILLS_DIR" 2>/dev/null | grep -c '^addyosmani-')"

exec "$@"
