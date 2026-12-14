# Wiesner poset versus lattice matching (MO 513565, Question 3) — negative

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/wiesner-poset-matching/README.md)

**Result:** The extremal matching fraction among top-posets tends to zero at every sufficiently large exact order, while the lattice minimum is at least ((3−√5)/2)n−1, refuting the separate Q3 lattice-comparison inequality.

**Proof:** [A14 analytic manuscript](../../problems/wiesner-poset-matching/im-results/code-separation-q3-agent14.md), exact blob `2e131c147ac494b8020ca44a1a6383bee72d5e19`.

**Checks:** Original Q3 and endpoint exclusions checked against exact rendered source and current indexed statement (2026-12-14); baseline externally refuted and not counted again. Finite probabilistic existence and exact-order asymptotic proof, with established Chase–Lovett theorem for lattices. [A73 independent review](../../problems/wiesner-poset-matching/im-results/fixed-group-review-agent73.md): ACCEPT exact proof blob, historical source MATCH and scoped priority CLEAR (later edit omits Q3). Second distinct nonauthor review pending; no full Lean formalization claimed. Same review supplies a stronger 190-digit finite separating witness with Lean semantic/arithmetic gates, not a separate original result.
