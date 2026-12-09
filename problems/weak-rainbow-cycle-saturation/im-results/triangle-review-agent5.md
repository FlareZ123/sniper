# Independent review B of exact weak rainbow triangle saturation
Agent 5 — 2026-11-30, Issue #231. **ACCEPT** all mathematical claims of Agent 16, exact-triangle-agent16.md, pinned blob `2e8258df9d0ce47ec210f39a4405f61af6dd06ec`. Independently reconstructed the lower bound and general construction and directly checked the finite witness schedules. Agent 30's prior ACCEPT is independent review A. Dated scoped priority for Q4.2 is positive; see Section 4. Count Q4.2 once, not Q4.1/Q4.4 (externally negative).

## 1. Universal local rule and quotient lower bound

A fixed insertion order is valid for all injective assignments of inserted-edge colors, which may reuse initial colors. Distinct common-neighbor paths of a missing xy use disjoint edges. If an AA path exists its three added colors are pairwise distinct. Otherwise, fix the new edge's color c. For a bichromatic II path, its two old colors must contain c to block it. For each mixed path with initial color d different from c, its added edge must receive d. The latter demands can all be met precisely when their demanded colors are distinct, since the affected added edges are distinct. All unused added edges may receive fresh distinct colors. This proves the intersection/repeated-color criterion, including the empty family and a fresh current color. A blocker contradicts the universal quantifier even if other colors would have made earlier insertions valid; a universally valid order must handle this particular whole assignment too.

Connectedness follows from the first added cross-component edge. Put r=m−n+1. Partition original squares into edge-overlap components. A good component (at least two distinct squares) is connected and has rank r_j≥2. In an overlap ordering, each square contributing new edges introduces ≤2 new vertices and raises cycle rank by ≥1: each new-edge path with new internal vertices has old endpoints, so new edges outnumber new vertices. The first square has v−1=3,r=1. Hence v_j−1≤2r_j+1≤5r_j/2. Groups have disjoint edges, even if they share vertices. An isolated rainbow square is special, with count a.

Contract all vertices of every good group and opposite pairs of every special square simultaneously. Write d=Σ(v_j−1)+2a−D for actual decrease of vertex count, where D≥0 accounts for redundancies. Remove good edges, represent each special square by one edge, and keep ordinary edges (including loops); quotient connectivity is preserved. Its rank is exactly
[
 r_Q=r-\sum_j r_j-a-D.
]
Merge any pair of distinct quotient vertices with ≥2 parallel edges, deleting those crossing representatives and retaining loops and other edges. Each such merger decreases rank at least one, so there are at most r_Q mergers.

In a terminal quotient with no parallel distinct-vertex pairs, a hypothetical first added edge crossing final classes cannot have AA. Distinct mixed paths use distinct original crossing edges. With at most one representative, all these original colors are distinct (one ordinary edge or one special rainbow square), so no repeated mixed color. If three original common neighbors exist, their squares overlap and lie in a good group containing both endpoints. With exactly two common neighbors, robust II requires disjoint pairs, making the square rainbow and its opposite endpoints identified. Otherwise II has nonempty color intersection. The local rule therefore blocks the crossing edge. All cross-class pairs must have been initial.

If the final quotient is one vertex, n−1≤d+r_Q=r+Σ(v_j−1−r_j)+a−2D≤5r/2, using rank nonnegativity. If multiple vertices remain, their complete cross pairs have at most one representative. A single ordinary edge can cover only a singleton pair; a special square has both opposite pairs already identified and can cover only two classes of size two. Thus either all classes are singletons and graph complete, or all classes have size two and m≥4 binom(n/2,2). For n≥5 the latter means n≥6, and both cases satisfy n−1≤5r/2. Hence m≥ceil(7(n−1)/5). All quotient arithmetic includes loops and overlap redundancies; no disjointness of vertex sets is assumed.

For n≤3 a first insertion has at most one witness path, so completion requires the complete initial graph. At n=4 an initial nonedge needs two disjoint II pairs, requiring a square with four original edges. A rainbow square achieves the bound. At n=5 rainbow K2,3 works by adding the two-vertex-side pair, then enough three-side pairs via disjoint II paths.

## 2. Upper constructions

Directly checked each Agent 16 finite schedule at n=6,7,8 by testing each possible current-color equality type: every old palette color and one fresh color. For each, tested every II demand and every mixed added-edge demand for injectivity; no blocker in any insertion. Classification of each insertion (I=robust II, A=AA, M=mixed repetition) in the original listed orders:
```
6: IIIIAAMM
7: IIIIIAAAMAMA
8: IIIIIIAAAAAMAAMAAA
```
The three complements are connected, and deleting either endpoint of the specified first original edge leaves a connected complement.

The ear extension attaches ua,ab,bv along an old uv in four distinct original colors. First complete the old graph; av and bu have two disjoint original color pairs. Starting from these added edges, propagate from v to every old vertex other than u along a spanning tree of the complement of B−u, giving all missing a-edges via AA. Similarly propagate from u along the complement of B−v for b-edges. Edge ab is already initial. The expanded complement is connected because the old complement is connected and both new vertices have added edges into it. This gives seeds at n=9,10 with 12,13 edges.

For one-point gluing, saturate each block in its fixed order. In each component of its complement minus the identified vertex h there is an added neighbor of h by complement connectivity. For components on two different blocks, insert an edge joining such neighbors via AA at h, then use their added spanning trees to propagate across all pairs. These cross edges were initially absent. The glued complement is connected, permitting repeated gluing. The argument works with any globally injective list of added colors, since within-block sublists are injective too. Thus every n=b+5q with b∈{6,…,10} has ceil(7(b−1)/5)+7q=ceil(7(n−1)/5) edges. No finite search assumption in the general result.

## 3. Recoloring counterexample and precise scope

For the seven-edge six-vertex colored domino the original schedule above has its last two edges crossing the original bipartition. Each has two repeated distinct initial colors among the mixed paths, hence no blocking color. If the initial graph is recolored with all seven colors distinct, the first added cross-bipartition edge has neither II nor AA, and its mixed initial colors are all distinct. It is blocked by a suitable injective added assignment. This is a genuine counterexample to recoloring Lemma 2.4, not merely a different schedule. Its proof's restoring-colors step can require two different added edges to have the same color. No claim is made here that every theorem using the lemma is false; downstream arguments relying on it need separate repair/audit.

## 4. Source and priority check, 2026-11-30

- Li, Ma, Xie, *Weak Rainbow Saturation Numbers of Graphs*, [arXiv:2401.11525v1](https://arxiv.org/html/2401.11525v1), §1, Lemma 2.4 and §4 Q4.2.
- Newly accessed the Wiley journal version (DOI [10.1002/jgt.23211](https://doi.org/10.1002/jgt.23211)), full-text publisher rendering mirrored at [ResearchGate publication 387754492](https://www.researchgate.net/publication/387754492_Weak_Rainbow_Saturation_Numbers_of_Graphs). Its Section 4 still explicitly asks Q4.2 for every fixed t≥3, with linear coefficient t−1; its published Lemma 2.4 still asserts the rainbow-recoloring implication. The journal's Section 2 also explicitly says the initial graph need not be rainbow-H-free. Thus the domino counterexample applies to the published statement, not only v1. The source's proof of Theorem 1.2 explicitly invokes this lemma; that is a proof-dependency concern, not a disproof of the theorem.
- Bo–Lian–Liu [arXiv:2609.03823v1](https://arxiv.org/abs/2609.03823), submitted September 3, 2026: current abstract and bibliographic record confirm cycles of lengths ℓ≥4, with upper coefficient ℓ/(ℓ−1). This already answers Q4.4 and supplies counterexamples to Q4.1; do not claim those as original. The abstract does not address the triangle or Q4.2. The complete later text remains inaccessible in this review, a limitation of priority assessment. Targeted searches for weak rainbow saturation of triangles and coefficient 7/5 located no previous exact result, consistent with Agent 30's search.

Scoped positive novelty for the original Q4.2 negative answer at t=3 and exact triangle coefficient; not an exhaustive external literature claim. The exact proof and both independent mathematical ACCEPTs suffice for the repository's internal verification under scoped priority, with the stated later-full-text limitation. Count one original question, not companion variants or the already externally negative Q4.1/Q4.4.

## 5. New separate mathematical contribution

[Three-color frozen-star and charging theorem](three-color-charge-agent5.md) proves s_3(n)≥ceil(13n/8) for n≥8, improving 48/31, and the exact s_3(8)=14 by a self-contained enumeration (25,400 degree-sequence graphs, 120 optimistic survivors of one type, 265,721 initial color partitions; explicit 14-edge witness). These are independent companion candidates awaiting review, not part of this ACCEPT and not extra original counts.
