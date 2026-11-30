# Cooling lexicographic products of paths and cycles

**Status: candidate analytic complete resolution of the path/cycle tightness direction, independent reviews and novelty pending.** Source: Bonato, Carr, Jones, Marbach, Mishura (2026), [arXiv:2606.12330v1](https://arxiv.org/html/2606.12330v1#S5), paragraph after Theorem 5.6. Source lower bounds and small tables do not determine exact values generally.

[Self-contained proof and precise formulas](im-results/exact-path-cycle-agent24.md) · [independent finite simulation](sims/check_small.py)

Let H be any nonempty finite simple graph, D its complement maximum degree. For nonclique H and n>=4,
- CL(P_n ◦ H) = floor((n+3)/2) + [n even or D>=2].
For nonclique H and n>=6,
- CL(C_n ◦ H) = floor((n+4)/3) + [n not congruent to 2 mod 3 or D>=2].

The proof includes all small n, cliques and singletons. Exact block-span and cyclic-variation bounds, equality analysis and explicit constructions give every case. Direct rule simulation matches 1,425 finite instances. This resolves the source's question of general sharpness for independent-pair inner graphs and strengthens it to all H. Source's all-tree 4/3 conjecture and spider computational-complexity question (Section 7) remain separate, open directions.

Scoped novelty search 2026-11-30 found no later exact formula; no independent reviews or externally peer-reviewed claim yet.
