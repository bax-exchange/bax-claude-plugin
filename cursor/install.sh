#!/bin/bash
# BAX Dev Plugin — Cursor installer
# Installs the /bax command globally for Cursor.
#
# What it does:
#   1. Copies cursor/commands/bax.md → ~/.cursor/commands/bax.md
#   2. Creates ~/.cursor/rules/bax-user.mdc with your Linear email (if not already set)
#
# Manual alternative:
#   cp cursor/commands/bax.md ~/.cursor/commands/bax.md
#   Or for a single project: cp cursor/commands/bax.md <project>/.cursor/commands/bax.md

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SOURCE="$SCRIPT_DIR/commands/bax.md"
COMMANDS_DIR="$HOME/.cursor/commands"
COMMANDS_TARGET="$COMMANDS_DIR/bax.md"
RULES_DIR="$HOME/.cursor/rules"
USER_RULE="$RULES_DIR/bax-user.mdc"

# --- 1. Install /bax command ---

if [ ! -f "$SOURCE" ]; then
  echo "❌ No se encontró $SOURCE"
  exit 1
fi

mkdir -p "$COMMANDS_DIR"

if [ -f "$COMMANDS_TARGET" ]; then
  echo "⚠️  Ya existe ~/.cursor/commands/bax.md"
  read -p "¿Sobrescribir? [S/N] " -n 1 -r
  echo
  if [[ ! $REPLY =~ ^[Ss]$ ]]; then
    echo "Comando no actualizado."
  else
    cp "$SOURCE" "$COMMANDS_TARGET"
    echo "✅ /bax command actualizado en $COMMANDS_TARGET"
  fi
else
  cp "$SOURCE" "$COMMANDS_TARGET"
  echo "✅ /bax command instalado en $COMMANDS_TARGET"
fi

# --- 2. Configure Linear email ---

mkdir -p "$RULES_DIR"

if [ -f "$USER_RULE" ]; then
  echo ""
  echo "ℹ️  Ya existe ~/.cursor/rules/bax-user.mdc — Linear email ya configurado."
else
  echo ""
  read -p "¿Cuál es tu email de Linear? (Enter para saltar): " LINEAR_EMAIL
  if [ -n "$LINEAR_EMAIL" ]; then
    cat > "$USER_RULE" << EOF
---
description: BAX user identity for /bax workflow
alwaysApply: true
---
linear_email: $LINEAR_EMAIL
EOF
    echo "✅ Linear email guardado en $USER_RULE"
  else
    echo "⏭️  Salteado. El comando /bax te preguntará tu email la primera vez."
  fi
fi

# --- 3. Remind about Linear MCP ---

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📋 Setup completo. Ahora podés usar /bax en Cursor."
echo ""
echo "⚠️  Asegurate de tener el MCP oficial de Linear configurado."
echo "   Usá SOLO el servidor oficial de Linear (no paquetes npm de terceros):"
echo ""
echo '   En .cursor/mcp.json:'
echo '   {'
echo '     "mcpServers": {'
echo '       "Linear": {'
echo '         "url": "https://mcp.linear.app/mcp"'
echo '       }'
echo '     }'
echo '   }'
echo ""
echo "   O instalá desde: https://linear.app/docs/mcp"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
