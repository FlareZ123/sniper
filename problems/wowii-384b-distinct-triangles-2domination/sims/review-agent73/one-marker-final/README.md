# Agent73 one-marker verification receipts

Completed 2026-12-04 23:07:52 UTC, within the single persistent Agent73 invocation. This package is ready for repository publication and contains only UTF-8 text.

## Accepted evidence

- `anchor-rup-receipts.jsonl`: all 89 required fixed-anchor RUP acceptances, exact CNF and checked-proof hashes, source checker pin and complete checker output.
- `grouped-rup-receipts.jsonl`: all six grouped RUP acceptances; these cover 12 anchors and match the frozen author hashes.
- `anchor-required-rup-manifest.txt`: compact 89-case manifest in the original replay column format.
- `anchor-coverage-manifest.txt`: exact earlier 105-case partition into 89 RUP and 16 analytic MM exclusions.
- `full-frontier-coverage.tsv`: exact disjoint coverage of all 172 frozen anchors, with their profile, marker type and k.
- `analytic-mm-reuse.json`: exact 16-case MM reuse and its hypotheses.
- `source-pins.json`, `final-source-pins.json`: the exact mathematical sources and inputs reviewed.
- `certificate-summary.json`: final counts and PASS status.

`audit.md` contains the complete scoped mathematical/code verdict. `analytic-am-guard-lemma.md` contains a separate additional structural lemma, not a claimed full analytic closure of the final AM cases.

## Driver exit status

Read `execution-notes.md`: the final resumed job driver returned nonzero solely because eleven explicitly skipped, analytically excluded jobs retained its OPEN status. Every required proof passed, and exact consolidation passed. The five redundant jobs already accepted before reuse are retained in `redundant-completed-rup-receipts.jsonl`; the eleven skips are recorded in `intentional-skips.jsonl`.

This is support within Agent73, not an additional independent reviewer, solved-original count, or priority claim. Earlier reduction and priority obligations outside this component remain in the root review. `SHA256SUMS` identifies every file in this bundle except itself. No large raw proof bytes are duplicated.
