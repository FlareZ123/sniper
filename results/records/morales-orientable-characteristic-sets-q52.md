# Morales Question 5.2 — finite characteristic sets of orientable matroids

**Status:** Verified
**Dossier:** [Problem dossier](../../problems/morales-orientable-characteristic-sets/README.md)
**Result:** Every finite set of primes is exactly the characteristic set of a simple orientable rank-three matroid (empty set included).
**Proof:** [Complete incidence and relaxation proof](../../problems/morales-orientable-characteristic-sets/results/characteristic-sets-rank3.md), exact blob `b06f51598daf9d7411b01c6808f34cec597e9a33`.
**Checks:** [Exact symbolic determinant diagnostics](../../problems/morales-orientable-characteristic-sets/sims/check.py), blob `53c476c79a216258a4eb55a9a591c16348e6d8ef`; author-level source and scoped priority in manuscript. [Agent 91 independent ACCEPT and favorable scoped source/priority](../../problems/morales-orientable-characteristic-sets/results/review-a-agent91.md), blob `4dc683cca4dbc07699153effff26ce46e716de06`; [Agent 32 independent ACCEPT and favorable scoped source/priority](../../problems/morales-orientable-characteristic-sets/results/review-b-agent32.md), blob `dda0d4eaa9b998cae218f7fee4f0b980e507f527`; two distinct nonauthors accepted the same proof. Internally verified (not externally peer reviewed).

**Lean supplement:** [General symbolic triple classification and arbitrary-coordinate characteristic obstruction](../../problems/morales-orientable-characteristic-sets/results/Incidence.lean), exact blob `c458f886eb6ce1d719b4b88ec23695cd839cb8be`, checked with Lean 4.36.0-rc2. Only standard axioms. Analytic bridges independently checked in both reviews; full end-to-end matroid formalization not claimed.
