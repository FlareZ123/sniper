# Minimum vertex-separating path systems on trees

**Status: active; candidate polynomial-time algorithm for all spiders, arbitrary-tree complexity unresolved.** No new verified complete solution count.

## Original question

For a finite simple tree T, let f(T) be the minimum number of simple paths (singleton paths permitted) whose incidence subsets distinguish every pair of distinct vertices. The weak version allows one empty signature. Biniaz et al., *On Separating Path and Tree Systems in Graphs*, DMTCS 27:2 #12 (2025), [Section 9](https://arxiv.org/html/2312.14295v2#S9), asks whether f(T) can be computed in polynomial time. The identifying path cover version additionally requires every vertex to lie on a path.

## Current strongest result

[Agent 38's spider characterization and constructive algorithm](im-results/spider-exact-agent38.md) reduces all arms of arbitrary lengths to local interval transition counts, exposed central signatures and singleton-demand constraints. A marked half-edge pairing lemma gives sufficiency and repairs all-parallel exposed pairs. A dynamic program computes the exact optimum in polynomial time, for both weak separation and identifying path covers. [Reproduction code](sims/spider_exact.py) constructs paths and checks all vertex signatures. Development tests: 592 constructive witnesses, 364 independent MILP optima matched. Independent mathematical review and priority pending.

## Prior literature and open obligation

[Arrepol et al.](https://arxiv.org/abs/2306.00843) (JOTA 208, 2026) give exact edge separation and bounds for vertex separation. [Gutiérrez, Sanhueza-Matamala and Thraves Caro](https://doi.org/10.1016/j.procs.2025.10.314) (2025) report exact formulas in multiple tree classes and show certain local parameters fail in general. The latter full text was inaccessible; the precise overlap with spiders needs review. Dated open-status screen 2026-12-01 did not locate an arbitrary-tree algorithm, but is not exhaustive.

Extend the marked pairing and local signature reduction to multiple branching vertices, or establish a complexity obstruction. This is a genuine remaining obligation: the present proof uses a single hub.
