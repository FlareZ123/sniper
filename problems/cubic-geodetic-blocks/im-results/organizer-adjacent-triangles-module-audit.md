# Exact-pinned strict Lean audit of the adjacent-triangle junction lemmas

Mechanical corroboration, 2026-12-07 (Organizer). This is not a mathematical ACCEPT vote, proof of the complete original, or a novelty assessment.

The [exact replay request](organizer-adjacent-triangles-module-audit.json) pins revision `96dd1743ec252abc91a6cbd3fb9e56438742b7e7`, base module [CubicTriangle19.lean](../sims/CubicTriangle19.lean) `fb5635edd0b99bd05777c55e0ea7befd95be9ab3`, and importing module [AdjacentTriangles19.lean](../sims/AdjacentTriangles19.lean) `94e8e2ebd4c329c5cf030e519f3e3542070d82e3`. It independently spells out the distance equalities and inequalities of `E` and `S` rather than using those defined predicates in the expected statements. It retains the author-defined `Geo` and `AdjPair` structures; the request is a strict check of those metric-interface lemmas, not a graph-to-interface construction.

The [module-audit CI run](https://github.com/FlareZ123/sniper/actions/runs/47817188844) succeeded on the official Lean 4.36.0-rc2 archive. The job output reports `statements-match-within-allowlist`, both modules compiled, and both modules passed the official `leanchecker --verbose` (module-with-trusted-imports scope). The matched declarations and exact transitive axioms:

| Declaration | Axioms | Strict statement |
| --- | --- | --- |
| `CubicTriangle19.AdjPair.disjointJunction` | `propext`, `Quot.sound` | PASS |
| `CubicTriangle19.AdjPair.pairedJunction` | `propext`, `Classical.choice`, `Quot.sound` | PASS |

Neither declaration has an axiom outside the explicit three-standard-axiom allowlist. There is no `sorryAx` or `native_decide` trust axiom in either report. Kernel-log SHA-256s: base `1976fec4729ac3b65deafe32e1926d6d856615855e93ea6b150ecd2604e93977`; importing module `94e2422778abd7598c966a909aa57e3e50867b052955ab4288f96483d2b716a5`; official checker SHA-256 `2b2ff08805ace61c935b023f8114ac3f7f1d3bc79cb4e8c47ef7801a5af58798`. [Full CI artifact](https://github.com/FlareZ123/sniper/actions/runs/47817188844/artifacts/16058016967) (30-day retention; archive SHA-256 `342eff919a062b9e56a3d9c1f99aff6c0e070a113b8c14a01b2d1d8673f98846`).

The same run executed the newly extended `test_lean_module_audit.py`: all six tests passed with real Lean, including connector-page preparation, exact-pinned offline kernel/statement replay, and rejection of altered pages. The standalone axiom suite passed six tests; the strict-standalone suite reported seven tests with one skip. The actual graph audit used the existing Git-pinned CI route, not the offline connector-page route; the latter was exercised by its regression fixture. The no-checkout route is documented in [the reproduction guide](../../../docs/reproduction.md#local-multi-module-audit-from-verified-connector-pages-no-checkout).

Remaining obligations: interpret the graph metric and triangle-pair structures for the original graph class, review the analytic pairing/cycle/counting argument and subsequent depth exclusions, and handle all other cases of the original cubic-geodetic-block problem. No solution or review count changes.
