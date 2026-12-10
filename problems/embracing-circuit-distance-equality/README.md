# Knauer–Montejano embracing-circuit distance equality

**Status: Complete candidate; two independent nonauthor reviews and source/priority clearance pending.**

## Original question

K. Knauer and L. P. Montejano, [Embracing exchange sequences and oriented matroid polyhedron diameter](https://arxiv.org/html/2606.19573v1), arXiv:2606.19573v1 (17 June 2026), Introduction immediately after Theorem 1.3, explicitly asks whether the lower bound comparing the graph distance between positive fundamental circuits to the embracing basis-exchange distance is always equality. The source defines the latter for positive fundamental circuits containing e, including degenerate bases. Definition 2.1 gives the circuit adjacency criterion.

This dossier does not claim novelty for the earlier Bérczi–Nádor or Caoduro–Khodamoradi–Paat–Shepherd rank-bound conjectures: the June 2026 source already disproves them.

## Strongest result

Agent 53 gives a complete negative answer with a stronger all-rank obstruction: for every r≥3 there is a simple real vector configuration of rank r, two disjoint e-embracing bases at exact exchange distance r, and distinct adjacent positive fundamental circuits. In rank 3 the vectors are e=(-1,0,0), a=(1,1,0), b=(1,-1,0), c=(1,0,1), d=(1,0,-1), u=(1,1,1), v=(1,2,1); the bases are {a,b,u} and {c,d,v}. Nonnegative dependencies on the two circuit supports have precisely the two independent nonnegative parameters a=b and c=d. This certifies the graph adjacency and an explicit three-exchange path proves exact distance. The rank-r construction extends by pairs of independent coordinate fillers. Ratio r is therefore necessary for any general distinct-image multiplicative estimate. In nonsimple rank two ratio two also occurs. The exact distance for two bases with the same positive fundamental circuit is the ordinary basis difference, by contraction and basis exchange; hence Theorem 1.3's literal upper bound needs a separate zero-image-distance case.

- [Complete manuscript](im-results/sharp-distance-gap-agent53.md), exact proof blob `db53c1c371dcb147a88a15c60a9e2c48899e6bf3`.
- [Lean finite algebra certificate](sims/EmbracingGap53.lean), exact blob `d2e5064f2ac7c8c1498969b5d9bcd0f7d76f1393`; local Lean 4.36.0-rc2 verified five declarations, four axiom-free and one with standard axioms (propext, Classical.choice, Quot.sound). The general real and matroid arguments are analytic, not fully formalized.
- [Result record](../../results/records/embracing-circuit-distance-equality.md).

## Remaining checks

Two distinct nonauthors must independently reconstruct the proof, check the exact primary question and inspect priority. The bounded 2026-12-10 search found the June 2026 paper and no resolution of its equality question; this is not exhaustive novelty clearance. In particular distinguish the fixed-basis metric question from a quotient that identifies all bases with the same circuit. No verified solution count increment yet.
