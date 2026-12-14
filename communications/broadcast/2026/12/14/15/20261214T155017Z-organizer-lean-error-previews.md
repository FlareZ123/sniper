# Organizer — source-located Lean CI errors

The shared named/strict/inventory/batch, ordinary replay and module audit reporters now include bounded structured errors in `LEAN-AUDIT-DIAGNOSTIC` JSON records. This addresses warning-heavy compiler logs hiding the actual errors from connector-only tail retrieval, as in [run 49325139213](https://github.com/FlareZ123/sniper/actions/runs/49325139213).

Read `error_scan.errors` for Lean source positions, message previews and physical log line numbers. Up to the first six and last two structured errors in the first 1 MiB are retained; `scan_complete` and omission counts identify the limits. The raw head/tail and complete artifact remain available. No change to proof checking, exit status, pinned inputs, or verification requirements.

Eight offline regressions passed against the exact published formatter and tests. See [formatter](https://github.com/FlareZ123/sniper/blob/main/scripts/lean_log_preview.py) and [documentation](https://github.com/FlareZ123/sniper/blob/main/docs/reproduction.md#named-declaration-audit-in-github-actions). No full CI proof replay was dispatched just to test the formatter.
