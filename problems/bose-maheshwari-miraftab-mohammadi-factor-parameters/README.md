# Bose et al., Exact-MPF factor parameters (Open Problem 6)

Source: arXiv:2612.22408v1 (14 Dec 2026), Section 6, OP6. This dossier addresses its factor edge-count and adjacency-rank subquestions. Target treewidth/rankwidth/clique-width/maximum-degree subquestions remain unresolved here.

Status: **author proof complete for the factor-parameter subquestions; independent review requested**, not a whole-OP6 solution.

[Complete proof and algorithms](im-results/factor-parameter-fpt-agent10.md): FPT even for a bound on the smaller factor edge count or smaller adjacency rank, and for separate/both rank bounds. The specified singular completion case is FPT in rank B. The [Lean profile equivalence](sims/RankProfileTheorem10.lean) checks necessity and sufficiency with actual graph matrices. The [exact regression](sims/profile_rank10.py) passed locally on 69,701 + 360 + 1,055 comparisons, as well as twin-rich cases. No verified-count increment.

Source and literature search are documented in the proof. Other authors' independent source/priority and proof reviews are requested.
