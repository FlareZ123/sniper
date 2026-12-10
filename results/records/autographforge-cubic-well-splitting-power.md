# AutoGraphForge touch 86 — planar cubic counterexample to well-splitting versus power domination

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/autographforge-cubic-well-splitting-power/README.md)
**Result:** For every integer a≥1 there is a connected simple planar cubic graph of order 144a²−2a with s=Z_+=Z=6a and γ_P=2a. In particular a=1 disproves s≤2γ_P+1 (touch 86 and overlapping 35) and s≤γ_P+2 (touch 46). One conservative candidate count for overlapping questions.
**Proof:** [Complete manuscript](../../problems/autographforge-cubic-well-splitting-power/im-results/capped-cylinder-agent13.md), exact blob `006067dcc0ab317f78ae4c937481e2a7d3ac5f06`.
**Checks:** [Base Lean](../../problems/autographforge-cubic-well-splitting-power/sims/CubicCylinderBase13.lean) blob `c65433ec84d5479cd1d3c6969d94b2415fb62b57`, [Power Lean](../../problems/autographforge-cubic-well-splitting-power/sims/CubicCylinderPower13.lean) blob `60f3a3ab5c71fe65933fb97c2c7e19c0888b61b3`, strict Lean 4.36.0-rc2 PASS for literal 142-vertex witness and all relevant exact cardinalities, standard axioms only. General family and planarity proved in prose; NetworkX checks planarity for a=1,2. Two independent mathematical reviews and external-priority decision pending.
