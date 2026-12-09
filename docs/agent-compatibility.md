# Agent tool compatibility

`AGENTS.md` is the canonical project guide. `.agents/rules/` and `.agents/skills/` contain shared project behavior; `CLAUDE.md` points to those instructions.

`.agents/hooks.json` uses a PowerShell command and a tool-specific event format. Do not assume Codex, Claude Code, Cursor, or GitHub Copilot load it automatically. Check each tool's documented hook format before enabling it. Git hooks in `.githooks/` are independent of the coding agent and work when `core.hooksPath` points there.

Manual compatibility checks: read the project guide, make a small scoped change, confirm unrelated files remain untouched, reject an invalid Conventional Commit, and verify that a missing build dependency is reported clearly. Run these checks in each agent tool you actually use.
