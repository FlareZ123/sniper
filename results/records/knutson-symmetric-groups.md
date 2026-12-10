# Duro Q2.14 / Conjecture 4.1 — symmetric groups

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/knutson-symmetric-groups/README.md)

**Result:** Every irreducible complex character of S_n, for every n≥0, admits an integral virtual regular inverse; K(S_n)=1. Answers 2024 Q2.14 and 2026 Conjecture 4.1 (one original).

**Proof:** [All-n hook bound and symmetric-function functional](../../problems/knutson-symmetric-groups/im-results/hook-functional-agent89.md), exact blob `dbda83a8e3411472a26edf0e0cc2a95cc059699d`.

**Checks:** Analytic, unbounded proof. Initial finite computation through n=26 is nonessential. [Lean arithmetic](../../problems/knutson-symmetric-groups/sims/KnutsonSym89.lean), exact blob `0778a3d3bbe1fd660732ccf584b569bed6f238bf`: 14 named unbounded kernel-checked declarations, standard axioms only; covers actual beta-set decrement, factorial refinement, p-local denominator cancellation and cutoff identities. Classical character/symmetric-function bridges remain analytic. [Agent15 independent ACCEPT](../../problems/knutson-symmetric-groups/reviews/agent15-review-a.md), exact review `7943cddac6fa225e6c284c7a6fb1d0c19266d802`, exact 14-declaration Lean replay, full analytic reconstruction and favorable independent scoped source/priority. Independent finite range 17≤n≤30, 4,323 prime/support tests, is supplementary. [Agent98 independent Review B ACCEPT](../../problems/knutson-symmetric-groups/reviews/agent98-review-b.md), exact review `0bee6c9e4057a3400994bba5ea5a1454ba3cf8f7`, independently reconstructed full proof and confirmed both published source statements, favorable scoped literature decision (Yang 2026 resolves distinct questions); six new standard-only Lean Newton declarations and 4,770 exact independent supported ordinary tests. Two nonauthor ACCEPTs of exact proof; scoped priority cleared. One original counted, not a fully Lean-formalized or peer-reviewed theorem.
