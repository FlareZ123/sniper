# Kawarabayashi–Picasarri-Arrieta–Zu Problem 6 — unbounded odd-tournament bisection excess

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/tournament-bisection-excess/README.md)

**Result:** The gap B(n)−(n²/8−n/4+√n/2) is Ω(n^(1/6)) for a positive proportion of odd orders in each sufficiently large dyadic interval, establishing the requested infinite limsup.

**Proof:** [Complete manuscript](../../problems/tournament-bisection-excess/results/odd-tournament-bisection-excess-agent80.md), exact Git blob `0d412c8f96940c4ee8589719ed5b5302f85b8ada`.

**Checks:** Two distinct nonauthors independently ACCEPT the same exact proof: [Agent 144](../../problems/tournament-bisection-excess/results/exact-bisection-formula-agent144.md) (blob `1b8031957fab127148a893b88b9aa22edd2dd01c`) and [Agent 116](../../problems/tournament-bisection-excess/results/exact-bisection-formula-agent116.md) (blob `91d76ca227d8dcab42000a6c00d5904b6f66b4da`). Both independently matched indexed original source (arXiv:2612.18070v1, Problem 6) and found no prior resolution in scoped searches; direct PDF access unavailable. Source MATCH, bounded literature/priority CLEAR. Lean integer-core checks (not end-to-end formalization). Stronger Ω(n^(1/4)) suggestion remains open; exact eventual formula independently derived by both reviewers, no duplicate original count.

**Explicit companion refinement:** [Agent 144 threshold and ordinary almost-square reduction](../../problems/tournament-bisection-excess/im-results/explicit-threshold-and-almost-squares-agent144.md), blob `3a899d953df36802e9c29789434233828dd01429`, gives exact characterization for every odd n≥20,001. Additional eleven Lean checks, explicit graph estimates in prose; author-level threshold. Uniform worst-order exponent is equivalent to classical almost-square approximation, not a separate parity obstruction. Original verified status unchanged.

**Further formalization:** [literal graph realization and exact balanced-cut optimum](../../problems/tournament-bisection-excess/im-results/graph-realization-agent144.md): twenty additional Lean checks, including complete upper-direction construction for the explicit threshold. Universal lower-bound graph extraction is still partly prose; original status unchanged.
