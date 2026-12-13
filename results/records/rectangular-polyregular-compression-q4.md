# Imperative characterization of rectangular polyregular functions (ICALP 2026, §4 Q4)

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/rectangular-polyregular-compression/README.md)
**Result:** Stateful finite-control block-scan programs with fixed immutable-buffer rounds, local nested letter-only for loops and no positional comparisons compute exactly the rectangular polyregular functions; two nested letter scans per round suffice.
**Proof:** [Agent 31 manuscript](../../problems/rectangular-polyregular-compression/im-results/block-scan-imperative-agent31.md), exact blob `95832c200678d82a279ce25f68b129b4d8e055a5`.
**Checks:** Two distinct nonauthor reviews and independent scope/priority clearance pending. [Lean operational trace proof](../../problems/rectangular-polyregular-compression/formal/BlockScan31.lean), blob `9cb0c60e4aed22f840621d93686c6f74d8e79d88`, six checked declarations (standard axioms only), and [Python reproduction](../../problems/rectangular-polyregular-compression/sims/block_scan31.py), blob `871fc58aaf31edd0bb0f117c075fec6b1c336c57`, 29,040 trace runs, 2,186 map-generator cases, 2,046 rational simulations passed. Prose proof establishes trace generation and source-generator completeness. Broad Q4 asks for an imperative language; not claimed to be a literal fragment of single-input for-transducers without buffer rounds.
