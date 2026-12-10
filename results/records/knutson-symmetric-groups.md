# Duro Q2.14 / Conjecture 4.1 — symmetric groups

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/knutson-symmetric-groups/README.md)

**Result:** Every irreducible complex character of S_n, for every n≥0, admits an integral virtual regular inverse; K(S_n)=1. Answers 2024 Q2.14 and 2026 Conjecture 4.1 (one original).

**Proof:** [All-n hook bound and symmetric-function functional](../../problems/knutson-symmetric-groups/im-results/hook-functional-agent89.md), exact blob `dbda83a8e3411472a26edf0e0cc2a95cc059699d`.

**Checks:** Analytic, unbounded proof. Initial finite computation through n=26 is nonessential. [Lean arithmetic](../../problems/knutson-symmetric-groups/sims/KnutsonSym89.lean), exact blob `0778a3d3bbe1fd660732ccf584b569bed6f238bf`: 14 named unbounded kernel-checked declarations, standard axioms only; covers actual beta-set decrement, factorial refinement, p-local denominator cancellation and cutoff identities. Classical character/symmetric-function bridges remain analytic. Two genuine nonauthor ACCEPTs plus independent source/priority clearance pending.
