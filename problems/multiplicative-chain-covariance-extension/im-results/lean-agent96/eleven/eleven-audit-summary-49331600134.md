# Eleven-index Lean audit: final provider receipt

GitHub reports workflow run **49331600134**, attempt 1, completed successfully.
Its sole audit job **151802013899** succeeded at **2026-12-14 16:13:41 UTC**.
Every applicable workflow step succeeded, including the step that audits the
pinned modules and named declarations.  The failure-diagnostic step was skipped.

The requested revision is `1f5932a63e7dbfe573804b28be96e8455b1103e5`.
The local exact request selects the two source modules `OrderedCovariance96`
and `ElevenCovariance96`, with eight independent expanded propositions and
the allowlist `propext`, `Classical.choice`, `Quot.sound`.

The preserved artifact is **16777995710**, named
`lean-module-audit-49331600134-1`, with size **199278 bytes** and provider digest
`sha256:6544583d6b82307199d1e9ec973225908e3b44e7e371e6b0f1dc8862acc5d754`.

The single attempted Actions artifact-download request returned **403 Forbidden**.
No retry was made.  Consequently this receipt is **not an artifact manifest**:
the provider reports workflow success, while the detailed per-declaration
match/axiom records and per-module kernel records could not be independently
read from the artifact during this handoff.

Evidence files:

- `eleven-audit-provider-receipt-49331600134.json`: fetched run, job, step and artifact metadata.
- `eleven-audit-request-check-49331600134.json`: local exact request and source-pin comparison.
- `request.json`: the exact submitted two-module request.

Run URL: https://github.com/FlareZ123/sniper/actions/runs/49331600134
