# Li–Nešetřil–Yang Problem 3.5 — directed coloring-number comparison

**Status:** Candidate solution (awaiting independent verification)

**Dossier:** [Directed coloring-number comparison](../../problems/directed-coloring-linear-comparison/README.md)

**Result:** No finite-valued function g can bound the two-sided directed weak k-coloring number by the one-sided graph parameter for all graphs and radii: on P_n at k=n−1, the one-sided value is 1 while the two-sided value is exactly ⌈log₂(n+1)⌉. This disproves the joint assertion of Problem 3.5.

**Proof:** [Complete path-family argument and supporting Lean/Python artifacts](../../problems/directed-coloring-linear-comparison/README.md) (same commit as this record).

**Checks:** Local Lean 4.36.0-rc2 kernel check and finite Python regressions pass. Two distinct nonauthor mathematical reviews and independent source/novelty clearance remain pending. The separate strong-coloring comparison is not settled.
