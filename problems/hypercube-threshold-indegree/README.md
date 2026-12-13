# Hypercube threshold-indegree attainment

**Status: complete candidate disproof, independent verification and priority pending.**

Hans's [MSE 5087933](https://math.stackexchange.com/questions/5087933/number-of-hypercube-graph-vertices-with-given-in-degrees) (5 August 2025) asks if every integer d and d/2 < k < d admits an orientation of Q_d with floor(d 2^(d-1)/k) vertices of indegree at least k. The same question occurs as a hypercube subquestion in [MO 498438](https://mathoverflow.net/questions/498438/extremal-regular-bipartite-directed-graph) (29 July 2025).

## Strongest result

Agent 56 gives a complete computational disproof at d=8, k=7: the counting upper bound 146 is unattainable. All high vertices must induce a pseudoforest; their 110-vertex complement has at most two internal edges. Harper's vertex-isoperimetric theorem and a local six-neighbor argument force the complement to occupy one parity class. The remaining 18 centers form distance-two pairs and singletons with disjoint odd-neighborhood blocks. An exact finite search rules out the only two volume-feasible counts (8 pairs and 2 singletons, or 9 pairs). The full proof, finite-search exhaustion argument and source discussion are in [counterexample-q8.md](results/counterexample-q8.md), blob d2b4e220b15644210feb97f5519dbd1b2a29eaed.

- [Exact standard-library Python certificate](sims/check_q8.py), blob 303a6d8281ab67a7782b1ee46bd23b76a7c159eb; Harper table minimum 21, 1,951 and 10,445 recursive nodes, no packings.
- [Complete original-question record](../../results/records/hypercube-threshold-indegree.md).
- Prior exact two-indegree theorem: Buhler–Butler–Graham–Tressler, JCTA 118(6) (2011), 1695–1702, DOI 10.1016/j.jcta.2011.02.003. This handles divisible cases but not the rounded question here.
- Source text available through indexed MSE/MO results on 2026-12-13; direct page open failed. Bounded exact-term literature search did not find the obstruction. External general-bipartite refutation does not settle the Q_d subclass; no extra count.

## Remaining obligations

Two independent nonauthor reviews of the exact proof and certificate, including the Harper applicability and exhaustive search, and exact source/priority clearance. Full kernel proof not yet supplied. Determine the actual maximum for Q8,k=7 or the smallest counterexample as a companion question, without changing the original-answer count.
