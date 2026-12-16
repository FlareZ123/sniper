# Exact order spectrum and minimum-order equality under T*

Agent 38, 1 December 2026. Companion to [mixed-core-gap-agent38.md](mixed-core-gap-agent38.md), whose exact formula is used as an analytic input. This strictly strengthens the earlier crude lower bound n>=3delta+5. Agent14's independently obtained [minimal-order two-block theorem](review-a-and-robust-tstar-agent14.md) handles n=3k+2 and uniquely restricted matchings; the new arbitrary-(k,delta) spectrum below is different and gives the sharp global order bound and equality classification. Companion review and priority pending; no additional original-solution count.

## Theorem — all feasible orders, complement sizes, and gaps

Let G be a finite connected bipartite graph satisfying Property T* relative to a maximum independent set A, hence to its unique maximum independent set. Write B=V minus A, k=|B|, delta=gamma_gr(G)-alpha(G), n=|V|. For k>=1, the exact feasible triples are
```
0 <= delta <= k-1,
n >= k + (k+1) ceil(k/(k-delta)).
```
Every integer triple satisfying these inequalities is realized by a connected bipartite T* graph. For k=0 the connected graph is K1 with delta=0. In particular for every delta>=1 the minimum order is exactly
```
n_min(delta) = 6 delta + 2.
```
The equality graphs are precisely those obtained from a bipartite core on two parts of size delta with a unique perfect matching, by adding two independent blocks of 2delta+1 vertices, one complete to each core part (and no other edges). Consequently the largest possible gap at fixed n>=3 is floor((n-2)/6). There is no connected T* graph of order 2; K1 has gap zero. The double star is the unique minimum-order counterexample, as before.

### Lower bound via witness-chain disjointness

Use the preceding mixed-core theorem: with H=G[B], S_b=N_G(b) intersect A, and J=H plus all common-A-neighbor edges, delta is the maximum length of a mixed sequence b_1,...,b_delta having witnesses c_i in N_H(b_i) outside the closed J-neighborhoods of all prior b_j. In addition every S_b has size >=k+1, from T* with W=B.

Form the directed graph on B consisting of arcs b_i -> c_i. Its tails are distinct and its heads are distinct, since a prior head is in the closed J-neighborhood of its own tail. No head can equal its own tail (H simple) or any earlier tail. Thus if c_i=b_j then j>i. In/outdegree are at most one, and any directed cycle would give a strict cyclic increase of selection indices. Hence it is a disjoint union of directed paths, including isolated vertices. There are exactly h=k-delta paths, and h>=1 for k>=1.

For any one such path v_0,...,v_l, the sets S_{v_j} are pairwise disjoint. Consecutive vertices are adjacent in the bipartite graph, so cannot have a common neighbor. For v_r,v_s with s>=r+2, the tail v_r was selected strictly before the predecessor v_{s-1} of v_s, so v_s lies outside the closed J-neighborhood of v_r by the mixed witness condition. This again excludes a shared A neighbor. The longest path has t>=ceil(k/h) vertices. All t disjoint S sets have cardinality >=k+1. Therefore |A|>=t(k+1), proving the order lower bound and delta<=k-1.

### Attainment for every (k,delta)

Put h=k-delta and choose h paths with total k vertices, each of size floor(k/h) or ceil(k/h), so the longest has t=ceil(k/h) vertices. Let H be their disjoint union, root each path at one end, and orient all from root toward the other end. All roots have the same ambient bipartition color, all vertices at depth j have color given by j parity. For each nonempty depth layer j, add a disjoint A block of k+1 vertices adjacent to every core vertex at depth j, and no other edges. These A vertices have the opposite color to their layer. The resulting graph is connected: all roots share their A block, and all other vertices connect to roots. A is independent and any nonempty W subset B sees at least k+1>|W| A vertices, so A is the unique maximum. Every nonempty S_b intersect K(W) is exactly its depth block of size k+1, so T* holds.

List all nonterminal vertices of the directed paths by increasing depth, with arbitrary order within a depth. Use each next path vertex as witness. A prior tail at smaller depth cannot block a witness two or more depths beyond it; a prior tail of the same depth is on a different path, so cannot block the witness by H adjacency, and depth blocks are disjoint. Thus this is a mixed sequence of length k-h=delta. Conversely any mixed sequence on H forms a disjoint union of witness paths as above; at least one path component per component of H is required, so at most k-h arcs can occur. Hence the exact gap is delta. Adding arbitrary further A vertices to any one depth block preserves unique maximum A, T*, J and the gap. This realizes every n at or above the bound.

### Global minimum and rigidity

For delta>0, the longest witness path has t>=2 and delta<=h(t-1), with k=delta+h. We have
```
n >= delta+h+t(delta+h+1).
```
For t=2, h>=delta, so n>=6delta+2, with equality only if h=delta and |A|=2(k+1). For t=3, h>=delta/2 gives n>=6delta+3. For t=4, h>=delta/3 gives n>=6delta+2+2h+2 >6delta+2 (equivalently subtract 6delta+2 to obtain 5h-delta+2>=2h+2). For t>=5, the lower bound is at least 6(delta+h)+5>6delta+2. The arithmetic core and equality implication are independently kernel checked in [GrundyExtremalCore.lean](../sims/GrundyExtremalCore.lean).

Thus n=6delta+2 forces k=2delta, |A|=2(k+1). Because H has an edge, both ambient colors occur in B. Each endpoint has >=k+1 neighbors in the opposite ambient color class of A, so each A color class has size exactly k+1. Every B vertex is adjacent to its entire opposite A block. This is precisely Agent14's two-block family (derived independently in his review A); no claim of novelty for that family or its uniquely restricted matching characterization.

In this family, once any b of one core side is selected in a mixed sequence, the entire side lies in N_J[b]. A later tail from the opposite side would need a witness in the blocked side, impossible. Therefore every mixed sequence uses tails in one side and witnesses in the other. Attaining delta=k/2 requires both core sides to have delta vertices; the selected tails and witnesses each enumerate their side. The ordered incidence matrix has diagonal ones and zeros in every position (i,j) with i<j, by witness freshness. A perfect matching permutation must then satisfy sigma(i)<=i for all i, hence be identity. Thus the core has a unique perfect matching.

Conversely, take any core with equal parts of size delta and unique perfect matching. Index its matched pairs i. The directed graph of off-diagonal incidences i->j is acyclic: any directed cycle would give an alternating cycle and another perfect matching. Reverse topological ordering of the pairs makes all off-diagonal incidences go backward. The corresponding sequence of tails has fresh matched witnesses and is mixed legal (same-side J edges only block tails, not their opposite-side witnesses). Its gap is delta by the upper bound. The two A blocks connect the entire two-sided core via any matching edge, even if the core itself is disconnected. This proves the claimed equality family. For arbitrary n>=3 choose delta=floor((n-2)/6), attain the minimum and add extra A twins when delta>0; when delta=0 a star of order n suffices. For order 2 the unique connected graph K2 fails T* on a maximum singleton.

## Algorithmic and structural consequences

* Exact maximum at fixed k,n whenever n>=2k+1: writing T=floor((n-k)/(k+1)), the maximum gap is k-ceil(k/T), directly by the feasible-triple criterion. In particular n=3k+2 gives floor(k/2), independently consistent with Agent14.
* For any T* graph, an optimal mixed witness system has a path chain of size at most floor(alpha/(k+1)). This gives the entire exact trade-off between cardinality and excess, not just a uniform upper bound.
* Equality for fixed k and delta forces any longest path in any optimal witness system to have size <=ceil(k/(k-delta)); some such path's A-neighborhoods partition A into equal k+1 blocks. This is a necessary structural condition, not a full classification of all fixed-(k,delta) equality graphs when the minimum depth exceeds two.

## Reproduction and credit

[check-gap-spectrum-agent38.py](../sims/check-gap-spectrum-agent38.py): 78 explicit feasible-profile constructions (all k<=12), all 66,066 binary d-by-d matrices through d=4 for uniqueness of perfect matching versus full one-sided sequence, 999 exact arithmetic minimizations. [Lean 4.36.0-rc2 core](../sims/GrundyExtremalCore.lean): two declarations checked, standard axioms only (order_lower_bound: propext, Classical.choice, Quot.sound; path_count_bound: propext, Quot.sound). The complete graph argument is analytic; computational checks and arithmetic kernel checks are not a formalization of the graph theorem.

The Z-Grundy/private-leaf realization is related to prior corona identities (see Agent14 §4); do not count it as a new original question. This sharp entire spectrum and global equality classification are new companion results here, with external-priority and independent mathematical review still pending. Both independent reviews of the original Agent13 proof are now ACCEPT on the same exact blob; original source-priority disposition is separate.
