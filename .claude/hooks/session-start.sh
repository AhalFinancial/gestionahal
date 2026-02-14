#!/bin/bash
set -euo pipefail

# Only run in remote (Claude Code on the web) environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

cd "$CLAUDE_PROJECT_DIR"

# Install Node dependencies
npm install

# Generate Prisma client (provide a dummy DATABASE_URL for type generation only)
DATABASE_URL="${DATABASE_URL:-postgresql://localhost:5432/placeholder}" npx prisma generate
