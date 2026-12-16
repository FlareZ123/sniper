# A111: connected regular burning/Slater counterexamples (AutoGraphForge touch 226)

**Complete candidate disproof, 2026-12-10.** Original source: Pastorek, AutoGraphForge, [arXiv:2609.03478](https://arxiv.org/abs/2609.03478), [released normalized list, exact revision](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), blob 11d0dd0f999791efeab05b043d805fcf3bd33e99, touch 226:
```
(((nontrivial) ∧ (connected)) ∧ (regular)) ⇒ ((2 · burning_number) + -4) ≤ slater
```
Equivalent alias b(G)<=s(G)/2+2. Burning and Slater use the standard ball cover and maximum degree-sum definitions, as in the [companion proof](min-degree-packing-agent111.md). We give two independently checkable infinite counterexample families. The smallest displayed witness has 18 vertices; no claim that this is globally minimum.

## 1. Simple cycle blow-up (18 vertices when t=2)

For any integer t>=2 let G=C_9[K_t], the lexicographic product: nine cliques of size t around a cycle, complete bipartite edges between consecutive cliques, and no other interclique edges. This finite simple graph is connected, order 9t, regular degree 3t-1. Thus s=ceil(9t/(3t))=3.

A path of length r projects to a walk of length at most r on the nine cycle positions; a radius-r ball therefore intersects at most 2r+1 cliques (even if wraparound occurs). In three rounds the radius-two and radius-one balls together intersect at most 5+3=8 cliques. The untouched clique contains t>=2 vertices and cannot be covered by the singleton radius-zero ball. Hence b>=4. Conversely center a radius-three ball in clique 3 (numbered 0,...,8), which covers all seven cliques 0,...,6, and a radius-two ball in clique 8, which covers 6,7,8,0,1. Every vertex of those cliques is reached because different-clique distances equal base cycle distances and same-clique distances are at most one. These two balls cover the graph, so b=4. Thus 2b-4=4>3=s, disproving the original. Moreover s=3 is the smallest possible Slater threshold of a counterexample: the companion general bound b<=s+1 implies 2b-4<=s for s<=2. It also shows b=4 is sharp at s=3 even among connected regular graphs.

In fact the same argument gives b(C_l[K_t])=ceil(sqrt(l+1)) for every l>=3 and t>=2. Positive radii 1,...,k-1 cover at most sum(2r+1)=k^2-1 cliques, and every clique must meet a positive-radius ball. Conversely partition the linear order 0,...,l-1 into successive blocks of lengths 3,5,...,2k-1 (truncating the last block) and choose a center at each block midpoint, clipped at l-1. All cliques in the block are covered by the corresponding positive radius. This formula is a companion, not a separate original count.

## 2. Independent radius-three family, with full kernel-checked original statement

Let H be the simple cubic 12-vertex graph with adjacency lists
```
0: 2 3 4
1: 2 3 5
2: 0 1 3
3: 0 1 2
4: 0 6 7
5: 1 6 7
6: 4 5 8
7: 4 5 9
8: 6 10 11
9: 7 10 11
10: 8 9 11
11: 8 9 10
```
It consists of two end diamonds (K4 minus an edge) and a middle 4-cycle joined at the missing-edge endpoints. H[K_t] is connected, order 12t, degree 4t-1 and s=3.

For each radius-two center u in H, the following ordered pairs (a,b), both outside its radius-two ball, have distance at least three from one another:
```
u:      0      1      2      3      4      5
(a,b): (5,10) (4,10) (6,9)  (6,9)  (1,10) (0,10)
u:      6      7      8      9      10     11
(a,b): (9,2)  (8,2)  (7,2)  (6,2)  (4,1)  (4,1)
```
Every row is checked directly by the displayed adjacency lists (also kernel-checked in the stronger form of an exhaustive missed-group theorem). A radius-one ball cannot meet both a and b. Thus the union of radius-two and radius-one balls misses an entire base group, which in the blow-up contains t>=2 vertices. Radius zero cannot finish. A radius-three ball centered in group 4 covers every group, by the adjacency lists, so b=4. This yields an infinite family with radius exactly three or at most three (the proof only needs at most three), all violating touch 226.

**Formal evidence.** [RegularWitness111.lean](../sims/RegularWitness111.lean), blob d98acbfb936326a1030e794d8affdf553b5b5d0e, imports Packing111. Its `original_counterexample` proves for all t>=2 the exact order, complete nodup vertex enumeration, symmetric irreflexive adjacency, reachability from one vertex in radius three, constant closed degree 4t, exact Slater 3, burning in four and impossibility for every smaller k. Thus it checks the actual original hypotheses and conclusion, not just numerical inequalities. Projection of walks, positive-radius lift, saturation and cardinality are formal; the finite base missed-group and reachability claims use kernel `decide`, not native_decide. Fourteen named axiom reports PASS with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, standard axioms only. After building Packing111 as specified in the companion proof:
```sh
lean --error=hasSorry -o RegularWitness111.olean RegularWitness111.lean
python3 check_regular_witness111.py
```
The [independent Python checker](../sims/check_regular_witness111.py), blob fc2d134893c929470fd4b1ff3442499d7d3bb505, builds literal regular graphs by removing and inserting complete bipartite edge sets, checks all ordered positive-ball center pairs for t=1,...,5 and extra neutral width u=0,...,5 (30 graphs), and finds minimum uncovered t in every case. It also checks a radius-three ball covers the entire graph. The kernel proof is for u=0 and arbitrary t, so the extra tested widths are finite evidence, not claimed part of the formal theorem.

**Priority and source gate.** Original row directly inspected. Scoped searches 2026-12-10 found no explicit prior disproof of the source's Slater inequality. The general distance and burning behavior of lexicographic products is prior work: Mitsche, Prałat, Roshanbin, [Burning number of graph products](https://doi.org/10.1016/j.tcs.2018.06.036), 2018. Our direct witnesses and source-specific Slater computation use elementary versions of these facts; no novelty claim for lexicographic-product burning theory. Independent literature decision remains required, including whether the particular source conjecture is already a direct documented prior consequence. Two nonauthor reviews of this exact proof pending. Do not count as internally verified yet.
