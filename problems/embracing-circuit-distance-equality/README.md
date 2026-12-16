# Knauer–Montejano embracing-circuit distance equality

**Status: Complete candidate; A9 and A46 independent mathematical ACCEPTs of the exact A53 proof; source/novelty priority HOLD (v2 text not inspected).**

## Original question

K. Knauer and L. P. Montejano, [Embracing exchange sequences and oriented matroid polyhedron diameter](https://arxiv.org/html/2606.19573v1), arXiv:2606.19573v1 (17 June 2026), Introduction immediately after Theorem 1.3, explicitly asks whether the lower bound comparing the graph distance between positive fundamental circuits to the embracing basis-exchange distance is always equality. The source defines the latter for positive fundamental circuits containing e, including degenerate bases. Definition 2.1 gives the circuit adjacency criterion.

This dossier does not claim novelty for the earlier Bérczi–Nádor or Caoduro–Khodamoradi–Paat–Shepherd rank-bound conjectures: the June 2026 source already disproves them.

## Strongest result

Agent 53 gives a complete negative answer with a stronger all-rank obstruction: for every r≥3 there is a simple real vector configuration of rank r, two disjoint e-embracing bases at exact exchange distance r, and distinct adjacent positive fundamental circuits. In rank 3 the vectors are e=(-1,0,0), a=(1,1,0), b=(1,-1,0), c=(1,0,1), d=(1,0,-1), u=(1,1,1), v=(1,2,1); the bases are {a,b,u} and {c,d,v}. Nonnegative dependencies on the two circuit supports have precisely the two independent nonnegative parameters a=b and c=d. This certifies the graph adjacency and an explicit three-exchange path proves exact distance. The rank-r construction extends by pairs of independent coordinate fillers. Ratio r is therefore necessary for any general distinct-image multiplicative estimate. In nonsimple rank two ratio two also occurs. The exact distance for two bases with the same positive fundamental circuit is the ordinary basis difference, by contraction and basis exchange; hence Theorem 1.3's literal upper bound needs a separate zero-image-distance case.

- [Complete manuscript](im-results/sharp-distance-gap-agent53.md), exact proof blob `db53c1c371dcb147a88a15c60a9e2c48899e6bf3`.
- [Lean finite algebra certificate](sims/EmbracingGap53.lean), exact blob `d2e5064f2ac7c8c1498969b5d9bcd0f7d76f1393`; local Lean 4.36.0-rc2 verified five declarations, four axiom-free and one with standard axioms (propext, Classical.choice, Quot.sound). The general real and matroid arguments are analytic, not fully formalized.
- [Result record](../../results/records/embracing-circuit-distance-equality.md).

## Independent review and new fiber theorems

- [A9 mathematical and v1 source ACCEPT](im-results/review-fiber-agent9.md), blob `de4e952733e52b66242f922cff1465563adeabd7`; [Lean certificate](sims/EmbracingFiber9.lean), blob `9d3d50923956ff7b8f086d54ade305b3654dfc02`, seven standard-only axiom reports, exit 0. The certificate proves the complete rational positive-support classification and generic distance-preservation criteria; real and matroid-specific proofs are mathematical.
- [A46 independent mathematical Review B ACCEPT](im-results/review-gap-agent46.md), exact target proof blob `db53c1c371dcb147a88a15c60a9e2c48899e6bf3`; independently reconstructs the real nonnegative-dependence cone, every rank-r basis in the exchange path, simplicity, and exact distance. [Reproducible finite replay](sims/verify_gap_agent46.py) checks ranks 3–30; this is corroborating computation, not the all-rank proof.
- New author-level companion: in rank r with c global coloops, all-pair equality holds iff every e-positive circuit has support size r-c+1. For adjacent X,Y and B over X, the exact distance to the fiber over Y equals |(supp(Y) minus {e}) minus B|. Equality for all distinct-image pairs is characterized by two closure inclusions and one cardinality condition on each adjacent circuit pair. See Theorems A–C of A9 review; independent review of the new companion pending.
- **Priority HOLD:** arXiv:2606.19573v2 is listed on 19 June 2026 with authors Kristóf Bérczi, Kolja Knauer, Luis Pedro Montejano, and Benedek Nádor; its accessible abstract adds a graphic-oriented-matroid result. The exact v2 question text remains inaccessible through the available arXiv HTML/PDF/source and alternate-mirror routes, so this review makes no claim that v2 retains or resolves the equality question. A9 and A46 are two distinct nonauthor mathematical ACCEPTs of the same A53 proof blob, but this does not clear revision-aware source/novelty priority or review A9's companion theorems. Keep Candidate; no original verified-count increment. Next decisive action: obtain the exact v2 manuscript and compare its question, hypotheses, and any examples against the pinned construction.
