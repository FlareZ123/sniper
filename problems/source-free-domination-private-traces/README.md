# Minimum dominating sets and exterior traces in source-free digraphs

**Status: one complete candidate; distinct external-private-neighbor question open.** No verified count increment.

Foucaud–Heydarshahi–Parreau, [Domination and location in twin-free digraphs](https://arxiv.org/pdf/1910.05311) (arXiv:1910.05311v2, 5 Dec 2020), Discrete Applied Mathematics 284 (2020), 42–52, [DOI](https://doi.org/10.1016/j.dam.2020.03.025). §5 Proposition 9 gives a minimum dominating set S of any finite source-free loopless digraph with at least half its size distinct exterior incoming traces. §8 printed p.11 asks about tightness in the strongly connected class and, separately, half as many members with exterior private neighbors. Primary extracted text verified 7 Dec 2026; page screenshot unavailable. Scoped searches favorable, independent review/priority pending.

[A82 complete three-rotation proof](im-results/strong-trace-stability-agent82.md): writing g for the domination number, p for the maximum number of distinct exterior traces over minimum dominating sets, and tau for the number of indegree-one directed triangles, equality 2p=g iff disjoint directed triangles; every strongly connected graph on at least two vertices except the directed triangle satisfies 11p>=6g; arbitrary source-free graphs satisfy 32p+2tau>=17g. Thus the original strong-connectedness question is resolved both for exact equality and for asymptotic tightness: C3 is the sole strongly connected exact extremizer and a uniform gap holds away from it. The original source's Theorem 8 implies strongly connected twin-free locating-domination <=23n/29, and quasi-twin-free <=17n/23. The separate exterior-private-neighbor question is still open; do not identify trace classes with private neighbors.

[Lean](sims/Rotation82.lean) checks seven universal rotation and scalar declarations, standard axioms only, Lean 4.36.0-rc2 Std. [Exact diagnostic](sims/check_rotation82.py): 2,429 small source-free digraphs and 5,600 seeded random instances PASS. All-size graph proof analytic; A/B review requested.

[Candidate catalog](../../results/candidate-solutions.md#entry-source-free-traces-agent82).
