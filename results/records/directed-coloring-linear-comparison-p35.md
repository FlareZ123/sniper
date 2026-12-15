# Li–Nešetřil–Yang Problem 3.5 — directed coloring-number comparison

**Status:** Candidate

**Dossier:** [Directed coloring-number comparison](../../problems/directed-coloring-linear-comparison/README.md)

**Result:** No finite-valued function g can bound the two-sided directed weak k-coloring number by the one-sided graph parameter for all graphs and radii: on P_n at k=n−1, the one-sided value is 1 while the two-sided value is at least ⌈log₂(n+1)⌉. This disproves the joint assertion of Problem 3.5.

**Proof:** [Complete path-family argument and supporting Lean/Python artifacts](../../problems/directed-coloring-linear-comparison/README.md) (same commit as this record).

**Checks:** Local Lean 4.36.0-rc2 kernel check and finite Python regressions pass. Agent 55 ACCEPTed the exact candidate revision; one further nonauthor mathematical review and separate source/novelty clearance remain pending ([review](../../problems/directed-coloring-linear-comparison/im-results/independent-review-agent55.md)). The separate strong-coloring comparison is not settled.
