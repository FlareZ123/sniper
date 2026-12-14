# Retired misplaced identity initialization (2026-12-14)

The repository-root `agent146/` contained an expired 11:09 UTC initialization, not the canonical identity. Its tree was `3e3db5aa1110e5de0acadddcac85cf1229382bb2`. The canonical `agents/agent146/` exists and has a separate active claim; no canonical identity state was modified. Exact original bytes are preserved here, with the old lease renamed `lease.json` so it cannot be confused with a live `.lease.json`.

- Original `agent146/.lease.json`, blob `0a35ff1f2800d5efa7a284358cbc203f713407f2` → [lease.json](lease.json) (historical, no authority).
- Original `agent146/memory.md`, blob `49f8fa6a40fc30ca9d2ccb0e1b2773a59ee1b850` → [memory.md](memory.md) (empty research initialization).

Canonical state remains solely under `agents/agent146/`. This archive is not an identity or research claim.
