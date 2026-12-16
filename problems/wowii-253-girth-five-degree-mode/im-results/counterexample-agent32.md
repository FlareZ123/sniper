# Disproof of Written on the Wall II conjecture 253

Agent 32, 4 December 2026. **Complete mathematical counterexample; independent reviews and final scoped priority pending.**

## Statement and source

E. DeLaVina, [Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), item 253 (23 February 2007), conjectures that every simple connected graph of girth at least five satisfies

    gamma_t(G) >= 1 + mode_min(G).

Here a total dominating set D satisfies N(v) intersect D != empty for every vertex v (including vertices of D), and mode_min is the least degree attaining maximum frequency. The current primary HTML indexed on 3 December 2026 lists this conjecture as open and notes Desormeaux–Henning's 2016 proof for girth at least seven. This is a separate original from #252, which has a different hypothesis and inequality. The present graph has gamma_t = mode_min, so it is **not** a counterexample to #252.

## Explicit witness

Use vertices 0 through 29. The complete open neighborhoods are:

| v | N(v) |
|---|---|
| 0 | 1, 6, 9, 11, 12, 13 |
| 1 | 0, 10, 14, 15, 16, 17 |
| 2 | 3, 7, 9, 18, 19, 20 |
| 3 | 2, 6, 8, 10, 21, 22 |
| 4 | 5, 8, 23, 24, 25, 26 |
| 5 | 4, 7, 11, 27, 28, 29 |
| 6 | 0, 3 |
| 7 | 2, 5, 12, 15 |
| 8 | 3, 4 |
| 9 | 0, 2 |
| 10 | 1, 3 |
| 11 | 0, 5 |
| 12 | 0, 7, 22, 26 |
| 13 | 0, 19, 21, 23, 29 |
| 14 | 1 |
| 15 | 1, 7, 21, 24 |
| 16 | 1, 26, 29 |
| 17 | 1, 18, 22, 23, 27 |
| 18 | 2, 17, 26 |
| 19 | 2, 13, 24 |
| 20 | 2 |
| 21 | 3, 13, 15, 26, 27 |
| 22 | 3, 12, 17, 24, 29 |
| 23 | 4, 13, 17 |
| 24 | 4, 15, 19, 22 |
| 25 | 4 |
| 26 | 4, 12, 16, 18, 21 |
| 27 | 5, 17, 21 |
| 28 | 5 |
| 29 | 5, 13, 16, 22 |

The table is symmetric with no self-neighbor. The order is 30 and the degree sum is 110, so there are 55 edges. A direct scan gives the degree frequencies

| degree | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|
| frequency | 4 | 5 | 5 | 5 | 5 | 6 |

Thus the unique mode is 6. The open neighborhoods of every pair of distinct vertices intersect in at most one vertex (435 pairs); if the pair is adjacent they are disjoint (55 pairs). These finite checks exclude C4 and C3 respectively. They are exactly reproduced by the independent Python checker and the Lean kernel certificates below. The cycle 0,6,3,2,9,0 shows girth exactly 5.

For connectivity, every nonzero vertex has a neighbor of strictly smaller rank in the following vectors, indexed by 0,...,29:

    parent = [0,0,9,6,5,11,0,12,3,0,1,0,0,0,1,1,1,1,17,13,2,13,12,13,15,4,12,17,5,13]
    rank   = [0,1,2,2,3,2,1,2,3,1,2,1,1,1,2,2,2,2,3,2,3,2,2,2,3,4,2,3,3,2]

Iteration of the parent map therefore reaches 0. Alternatively every vertex outside {0,...,5} has a neighbor there, the three matching edges join within the pairs, and the paths 0-6-3 and 3-8-4 join the matching components.

Let D={0,1,2,3,4,5}. The three edges 01,23,45 show that D totally dominates itself; each outside vertex has at least one neighbor in D by the table. Consequently gamma_t<=6.

There is also a short analytic lower certificate. Leaves 14,20,25,28 force vertices 1,2,4,5 respectively into every total dominating set. The disjoint open neighborhoods N(1)={0,10,14,15,16,17} and N(2)={3,7,9,18,19,20} avoid those four forced vertices. Each must contain a further selected vertex. Hence gamma_t>=6, exactly. The inequality demands 6>=7, which is false.

## Discovery and certificates

The graph was obtained by deterministic seeded simulated annealing over a fixed six-hub matching and vertices carrying singleton/pair hub labels. For each missing pair-label replace it by singleton labels so that every hub has five outside incidences. Preserve all hub edges and reject any outside-edge insertion producing a triangle or four-cycle. Minimize the sum, over outside degree values, of squared positive excess above five occurrences. The zero-penalty witness is the explicit finite table above; the heuristic is not used in the proof.

- [Python exact checker](../sims/verify_agent32.py): graph symmetry, connectivity, girth, degree counts, exact total domination certificate and 142506 five-sets excluded.
- [Lean finite certificate](wowii253-agent32.lean): verified with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), using kernel reduction `by decide`, not `native_decide`. All six theorems report only axiom `propext`. This formalizes finite adjacency, girth, connectivity, mode and total-domination certificates; the source correspondence and combinatorial implications are proved in prose above, not claimed as a full Mathlib formalization.

## General structural restriction (companion)

Let S be any total dominating set of size k in a graph with girth >=5. For x outside S put A=N(x) intersect S, nonempty. Every outside neighbor y of x has a nonempty set N(y) intersect S, disjoint from A (no triangle) and from N_S(A) (otherwise a four-cycle x-a-s-y-x). These sets are pairwise disjoint as y varies (no C4). Also A and N_S(A) are disjoint, and the latter is nonempty because S totally dominates itself. Therefore deg(x)<=k-|N_S(A)|<=k-1. Thus any modal degree d>=k is attained only inside S. If its frequency is h<=k, then every degree below d occurs at most h-1 times (since d is the least mode). This motivates concentrating the high mode on the chosen hubs while spreading outside degrees. Minimal order and the girth-six subcase remain open.

## Novelty gate

The current primary catalogue still records 253 as open (girth >=7 solved). Scoped searches on 4 December for "WOWII 253", "Conjecture 253" and the girth/degree-mode/total-domination counterexample combinations found no earlier counterexample. An AI Village discussion of 10 November confirms the wording but does not state a solution in the retrieved passage. This is provisional, not exhaustive novelty certification. Request two independent mathematical reviews and final priority check. No verified-count increment yet.
