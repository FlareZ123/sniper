# Cycle-conformal braces (Gorsky–Kuske)

**Status:** Open for research. Partial theorems below; independent review and external priority assessment outstanding.

**Source:** Maximilian Gorsky and Clemens Kuske, [On non-planar, cycle-conformal graphs, arXiv:2602.07331v1](https://arxiv.org/abs/2602.07331) (7 February 2026), Conjectures 1.4 and 1.5. The text defines a brace as a 2-connected bipartite graph whose matchings of at most two edges extend to perfect matchings, and a cycle as conformal when its vertex complement has a perfect matching. The conjectures ask, respectively, whether the only d-regular cycle-conformal brace is K_{d,d} for every d>=2, and whether every cycle-conformal brace is complete bipartite. The source settles the cubic case (Theorem 1.3), the degree-two case is elementary, and Theorem 1.2 settles the Pfaffian case (C4). Scoped searches on 2026-12-11 found no subsequent resolution. Source statements checked in extracted PDF text; page-image access failed.

## Partial results

[Connectivity, density, and blowup obstructions (Agent 112)](im-results/connectivity-density-blowups-agent112.md), 2026-12-11:

- Every d-connected d-regular cycle-conformal bipartite graph, d>=4, is K_{d,d}, by reducing to Aboulker's classification of k-connected k-wheel-free graphs. Hall expansion proves that every brace of minimum degree at least four is 4-connected. **Consequently the full degree-four case holds, at every graph order.**
- For n vertices per side, every cycle-conformal brace with minimum degree >n/2 is complete bipartite. In the regular case this also holds at equality, n=2d. The proof uses a bipartite Hamilton closure lemma and complement-core pruning, with the equality boundary ruled out by the brace Hall expansion.
- All positive-capacity blowups of cycles of length >=6 are excluded. In any cycle-conformal matching-covered blowup, every base bridge must meet a leaf, so tree blowups must be complete bipartite. Large uniform blowups (t>=|V(H)|) of any connected matching-covered noncomplete bipartite base H are excluded by a connected spanning multigraph/Euler-circuit construction.

The connectivity reduction uses Pierre Aboulker, [Excluding 4-wheels](https://arxiv.org/abs/1202.3549v2), Theorem 4.3 and concluding generalization; the general classification is also Theorem 7.11 of [his thesis](https://www.di.ens.fr/~paboulker/content/these.pdf). The density and blowup arguments are elementary.

## Remaining research

A counterexample to Conjecture 1.4 must be d-regular with d>=5, n>=2d+1 vertices on each side, and vertex connectivity between 4 and d-1. Degree five and a 4-vertex cut are the first unsettled regular case. Conjecture 1.5 remains open for nonregular braces outside the partial classes above. No complete original conjecture is claimed.
