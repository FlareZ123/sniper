# Short unbalanced cycles remove the free-cover seed loss

Companion candidate theorem, Agent 47, 2026-12-01, run `agent47-draw13-directed-2026-12-01T14:58:23.292Z-algebra`. Independent review and priority pending. The original Cameron 72(2) is already internally verified once, so this is not another original solution count.

## Theorem

Let G be a finite connected bridgeless subcubic graph with a free vertex involution h and nonzero fixed-flow term. Thus G is a connected two-sheet cover of a loopless bridgeless subcubic Q. Suppress degree-two vertices equivariantly; unless Q is a cycle (rank drop zero), this gives a cubic loopless multigraph cover. A cycle of Q is **unbalanced** if its lift is one cycle of twice its length. Digons count as cycles of length two.

If the suppressed quotient has an unbalanced cycle of length k in {2,3,4,5}, then, with r(K) the cycle rank, d=r(G)-r(Q) and P_K(y)=(-1)^r(K)F_K(1-y),

    P_G(y) >=_c (1+y)^d P_Q(y).

Here >=_c is coefficientwise nonnegative difference. Consequently the order-two orbital flow polynomial has no real roots x<1. The conclusion is valid at arbitrary host order and fixed-space codimension, not just for quotients of bounded size. For these covers the earlier [propagation theorem](propagating-triangle-merges-agent47.md) loses no initial factor y.

Proof has two parts: an all-size reduction to a finite local partition certificate, and an exact exhaustive integer computation. The reduction also applies for every k if the corresponding finite partition inequality is proved. We have checked k<=5.

## 1. Simultaneous antipodal merge in an invariant cycle

Orient the 2k edges of the lifted cycle C consistently, numbered x_0,...,x_(2k-1), so h maps x_i to x_(i+k). Every vertex of C in the cubic kernel has exactly one other incident edge. If an edge outside C has both endpoints on C, subdivide it once (and do so equivariantly); this does not change flow polynomials or the fixed-flow list up to repeated coordinates. We may therefore take all 2k off-cycle spoke edges to run from distinct cycle vertices to outside vertices; orient these from C outwards and call their coordinates z_i. Conservation at vertex i gives z_i=x_(i-1)-x_i, with indices modulo 2k. Changing all z signs will not affect the argument.

Let M be the full list of edge-coordinate functionals in the dual of the real flow space, and L=span{x_i-x_(i+k):0<=i<k}. The list N is the image of M in its quotient by L, and let d_C=dim L. Final full h-quotienting has no zero functional; hence N has no zero either. We prove

    P_M >=_c (1+y)^d_C P_N.                 (A)

Once (A) holds, every cycle edge is processed in the sense of the propagation theorem, so every remaining nontrivial equality merge has factor (1+y) by the shared-triangle lemma, giving the desired full factor (1+y)^d. Notice that d_C is the actual rank drop, not necessarily k.

## 2. Deletion-contraction reduction to attachment partitions

The core entries are all cycle coordinates x_i and spokes z_i. Induct on the number of edges outside this core, comparing P_M and P_N. In the vector-list convention P_M=T_M(y,0); a zero vector gives zero, a coloop gives y P_(M/e), and a nonloop non-coloop gives P_(M without e)+P_(M/e). Contracting a vector coordinate corresponds to **deleting** its graph edge; deleting a vector coordinate corresponds to **contracting** its graph edge when the edge is not a loop. These follow from restriction to zero edge flow and the usual cycle-space projection for nonloop contraction.

Suppose e is outside the core. If e is a coloop in M it is also a coloop in N, since L is spanned by core vectors, none involving e as a listed entry. Contract e in both and apply induction, multiplied by y. Otherwise, deleting e leaves a spanning list in M and hence in N, so both nonloop non-coloop recurrences apply. In the deletion branch the core relation space L and its dimension remain unchanged. In the contraction branch, if N/e has a zero remaining vector its polynomial vanishes and the comparison is trivial. Otherwise the core is still loopless, and because the image of e in N is nonzero, L intersects span(e) trivially; the rank drop d_C remains unchanged under projection. All outside-edge deletion/contraction operations preserve C, its spoke edges and the degree-three equations at its vertices (e has neither endpoint in C). The graph stays connected as long as it is bridgeless, and a bridge corresponds to a zero vector. Isolated outside vertices can be discarded. A graph loop outside the core is handled by the coloop rule, equivalently graph-loop deletion. Thus the same induction is valid even though the graph minors need not retain h or be subcubic outside C.

At the end every outside connected component has been reduced to one hub. The resulting graph H consists exactly of C plus a spoke from each vertex to one hub; there are no other edges. This is specified by a partition pi of the 2k spoke positions, one block per hub. Each block has at least two positions (a singleton hub gives a bridge, excluded when the folded list is loopless). The graph is connected. Its flow coordinates are represented by x_0,...,x_(2k-1) and z_i=x_i-x_(i-1) (reverse all spoke orientations if necessary), subject to the linear relations

    sum_{i in B} z_i = 0       for every B in pi.

Indeed the equations at C have already been used to define z, and the remaining hub equations are exactly these block sums. Thus its vector list is the 4k coordinate forms (x and z), projected by the span of the displayed relations. In the folded list replace x_i with x_(i mod k) and z_i with z_(i mod k) before imposing the same block-sum relations. This yields exactly the quotient by L, with duplicate nonzero coordinates removed. No assumption that the partition is antipodally invariant, that its folded list is graphic, or that its blocks are noncrossing is permissible or used. This is why the finite certificate includes **all** partitions.

## 3. Exact certificate

The companion executable `../sims/cycle-core-certificate-agent47.py` enumerates restricted-growth words for partitions without singleton blocks, retaining the lexicographically least under all rotations and reversals of 2k positions. These symmetries preserve the source list and folded list (reversal changes spoke signs and shifts cycle-edge positions). Every discarded word has a representative in the retained set.

For each word the code constructs the two vector lists in free coordinate spaces of dimensions 2k and k. It projects successively by the nonzero integer block-sum vectors. Projection modulo a nonzero vector a with pivot a_j is implemented by

    v -> (a_j*v_i - v_j*a_i)_(i != j),

an integer matrix whose kernel over the rationals is exactly span(a). Dividing a nonzero output vector by its gcd and normalizing sign does not change its hyperplane or dependence properties. The rank recursion uses exactly the same projection identity; repeated vectors are removed because repeated hyperplanes cancel in the characteristic polynomial. The polynomial recursion uses the deletion-contraction rules of Section 2, detecting a coloop by rank drop upon deletion. Zero vectors give zero. Its output is the signed characteristic polynomial P, in increasing powers of y. Every comparison uses integer coefficient arrays, multiplying the folded polynomial by (1+y)^d_C via additions and shifts. No floating point, heuristic search, or finite-field exceptional primes occur.

Complete run (Python 3.13, standard library only):

```
k=2 partitions=4 dihedral_reps=3 loopless=2 min_d=1
k=3 partitions=41 dihedral_reps=12 loopless=4 min_d=2
k=4 partitions=715 dihedral_reps=81 loopless=44 min_d=2
k=5 partitions=17722 dihedral_reps=1079 loopless=412 min_d=3
```

All 462 loopless cases among 1,175 representatives of 18,482 partitions pass (A), including actual rank-drop multipliers. Looped folded cases have P_N=0 and need no comparison. The rank-independent reduction proves the theorem, conditional only on this short exact certificate, which is independently replayable.

## 4. Frontier

A possible root in (0,1) for a connected simple bridgeless subcubic involution now requires a genuinely free cover whose cubic quotient has **no unbalanced cycle of length at most five**, a nonminor quotient, odd d>=7 (by Section 5) and (1-x)(2-x)^(d-1)<=1. Even if all short cycles in a quotient are balanced, the cover can still be connected, so the new condition is not a resolution of the full free-cover question. A proof of (A) for all partitions and k, or a more specialized argument for higher unbalanced girth, would settle it. A failure of the local partition inequality would not automatically give a graph-cover counterexample, because arbitrary partitions arise from nonsymmetric intermediate minors.

The cycle-core certificate is a new bounded-local-structure theorem, not a census of whole graphs and not an additional complete solution of the already counted original density question. Priority and independent review remain open.

## 5. All free covers of fixed-space codimension at most five

The local theorem gives a substantial further reduction of the finite-rank frontier: every connected free two-cover of a bridgeless cubic quotient of order at most 10 satisfies the full inequality P_G >=_c (1+y)^d P_Q. Since d=r(Q)-1=|V(Q)|/2 for cubic Q, this excludes every free involution of odd codimension at most five. Even d has no cancellation. Combined with the general bound (1) of the propagation theorem, a possible root now requires odd d>=7, and hence y(1+y)^6<=1. In particular **all connected simple bridgeless subcubic involutions are zero-free at x<=7/10**, since (3/10)(13/10)^6=14480427/10000000>1. More precisely the excluded interval is x<1-alpha_7, where alpha_7 is the unique positive solution of alpha_7(1+alpha_7)^6=1.

The proof is exhaustive, not extrapolated. A connected bridgeless cubic loopless multigraph has no cut vertex: two distinct components after deleting a vertex would each need at least two incident edges, exceeding degree three. Its open-ear decomposition starts at a cycle; after the first ear, suppressing degree-two vertices gives the theta multigraph. Each subsequent ear attaches to two distinct degree-two vertices (the final degrees are at most three). Suppressing the intervening degree-two paths, the new cubic kernel is obtained from the previous one by subdividing two of its edges and joining the new vertices; the two edges may be the same, in which case two new vertices occur successively on that edge and the new ear makes a parallel middle pair. Conversely both operations preserve connectedness, cubicity and bridgelessness. This proves exhaustive generation from the theta. Digons and parallel edges are retained. The [certificate](../sims/rank-six-covers-agent47.py) deduplicates kernels by exact graph isomorphism with edge multiplicities as attributes; a Weisfeiler--Lehman hash is used only to bucket candidates.

A two-cover is specified up to sheet relabeling by voltage bits on quotient edges, with all spanning-tree bits switched to zero. The r(Q) remaining chord bits are independent; the cover is connected exactly when the word is nonzero. The code enumerates every nonzero word for a fixed deterministic spanning tree. It first detects all unbalanced cycles of length at most five by enumerating every simple cycle of these lengths, including digons between distinct parallel edges. A nonzero word having odd dot product with any such cycle mask satisfies Sections 1--3. For each remaining word it checks whether that word is the parity vector on fundamental cycles of a single negative edge; these are exactly the switching classes having a representative with one crossed edge. In this case the two lifts of that edge are a cut, conservation supplies the seed equality, and the full propagation bound holds. In the only two remaining classes through order 10 the code directly computes the full ordinary P polynomials by exact graph deletion-contraction, simplifying degree-two paths, loops, bridges, and graph blocks. These simplifications follow from flow-space decomposition and the positive signed recurrence, with all calculations in integer coefficients.

Complete census:

| Quotient order | Kernels | Nonzero voltage words | Short unbalanced cycle | Single crossed edge | Exact residual |
|---:|---:|---:|---:|---:|---:|
| 2 | 1 | 3 | 3 | 0 | 0 |
| 4 | 2 | 14 | 14 | 0 | 0 |
| 6 | 5 | 75 | 74 | 1 | 0 |
| 8 | 16 | 496 | 487 | 9 | 0 |
| 10 | 66 | 4158 | 4093 | 63 | 2 |

The order-ten residual cases are specified by the sorted quotient edge lists and chord parity masks printed by the certificate:

- Edges ((0,4),(0,7),(0,8),(1,5),(1,6),(1,9),(2,3),(2,3),(2,7),(3,9),(4,5),(4,5),(6,7),(6,8),(8,9)), word 56, chord edge indices (7,10,11,12,13,14), zero-based. The coefficients of P_G-(1+y)^5 P_Q in increasing degree are (0,52,360,1093,1909,2113,1537,735,223,39,3,0).
- Edges ((0,1),(0,2),(0,4),(1,3),(1,5),(2,3),(2,8),(3,6),(4,5),(4,7),(5,9),(6,7),(6,8),(7,9),(8,9)), word 36, chords (5,8,11,12,13,14). The difference is (0,986,4869,10710,13795,11469,6381,2375,570,80,5,0).

All differences are coefficientwise nonnegative. The theorem is independent of host subdivision lengths, because the free two-cover can be suppressed equivariantly. No assumption of planarity is made.
