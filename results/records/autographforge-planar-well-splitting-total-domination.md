# AutoGraphForge touch 115 — planar well-splitting versus total domination

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/autographforge-planar-well-splitting-total-domination/README.md)
**Result:** False: explicit 10-vertex planar triangulation has s=5 and γ_t=2, violating s≤γ_t+2. The sharp upper bound for the planar γ_t=2 subclass is five; more generally s≤γ_c+3. One candidate count.
**Proof:** [Complete manuscript](../../problems/autographforge-planar-well-splitting-total-domination/im-results/ten-vertex-counterexample-agent13.md), blob `7da28196c047543b98411b78e1b41166002b6d58`.
**Checks:** [Literal Lean](../../problems/autographforge-planar-well-splitting-total-domination/sims/PlanarTotalDomSmall13.lean), blob `ecf4d8fbcd6812d7361a7156eb23d60a1df553f4`, strict Lean 4.36.0-rc2 PASS, eleven standard-only axiom reports, arbitrary size≤4 deletion predicates, exact 5-cut and total dominating pair. Constructive planarity and sharp subclass upper bound in prose; independent NetworkX certificate. Two nonauthor reviews and scoped priority gate pending.
