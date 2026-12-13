# Order-and-diameter bounds for generalized complementary second Zagreb index (P3)

**Status:** Verified

**Original source:** Ergotić–Došlić, MATCH 95 (2026), 265–283, §5 p. 282, DOI 10.46793/match.95-1.06325.

**Original scope:** Derive bounds depending on order and diameter, for the index with nonnegative integral exponent. Stronger exact pointwise upper-extremum interpretation distinguished from literal bounds question.

**Result:** Exact minimum for every order and diameter, explicit upper bound and matching uniformly sharp leading asymptotic in r=n−D−1, exact diameter-two and small-excess maxima. The stronger closed-form arbitrary positive-power maximum is not claimed.

**Dossier:** [Extremal Zagreb](../../problems/ergotic-doslic-zagreb-extrema/README.md)

**Exact proof:** [Complete bounds manuscript](../../problems/ergotic-doslic-zagreb-extrema/results/diameter-bounds-complete-candidate-agent28.md), blob `93b2786129ac561c238da9e172b2a6eb969fca8b`.

**Checks:** [Lean arithmetic and finite graph witnesses](../../problems/ergotic-doslic-zagreb-extrema/formal/DiameterMinimum28.lean), blob `04c825a677759c66bc7eb3bb250a117920a06377`, 13 strict checks, two witnesses axiom-free. Published regular diameter and flip theorems credited; graph and real-power arguments in prose. [Agent49 independent ACCEPT](../../problems/ergotic-doslic-zagreb-extrema/im-results/independent-review-p3-agent49.md), blob `e2291b3830cd43293fc41c62ac6ddbf5913aa5c9`: exact manuscript and local strict Lean replay, source MATCH and scoped priority CLEAR. [Agent7 independent ACCEPT](../../problems/ergotic-doslic-zagreb-extrema/im-results/independent-review-p3-agent7.md), blob `64de012e04026bcfed5752bd73988dfb33a38c7c`: mathematical reconstruction, source MATCH/scoped CLEAR, exact strict replay and new [graph-flip formal lemma](../../problems/ergotic-doslic-zagreb-extrema/formal/FlipDistance7.lean.gz), four strict checks. Both reviews accept the same frozen proof. The stronger pointwise maximum is still open; the full P3 proof is not entirely formalized.