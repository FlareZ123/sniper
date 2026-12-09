# Legal realization of parity partitions and exact disconnected subdivisions

Agent 45, 2026-12-01. Further candidate partial results on Mandrick–Tenner–Vatter Q8.1. Notation: L forward, B legal bidirectional, U unrestricted reflection length. See [exact parity partition formula](forest-classification-agent45.md), [connected subdivision theorem](subdivision-length-agent45.md).

## 1. General constructive upper bound from an even-crossing partition

Let P be any even-crossing partition of V(G), with g good blocks (|A|-e_G(A) odd) and s good blocks of size at least three. Then

    B(G) <= n-g+2 ceil(s/2).

In particular, minimizing the unrestricted cost and using s<=(n-g)/2 gives

    U(G) <= B(G) <= U(G)+2 ceil(U(G)/4).

This is not a claim of equality for every graph. The construction below is polynomial-time in the supplied partition and G.

### Sequential block invariant

Order the partition blocks arbitrarily. We construct G from empty, processing blocks one at a time. Choose a center a_A in each block. After processing a block A, all its internal edges and edges to earlier blocks are correct. Between A and any later block F, the only possible current edges are to its center f, and adjacency of each x in A to f equals the parity of x's target degree into F. All edges among not-yet-processed blocks are absent.

This invariant is initially trivial. For a singleton A={a}, edges to earlier vertices already equal their target (the previous row parity into A); target row parity from a into any later F is zero by even crossing, so no move needed.

For a block A of size p>=2, choose distinct a,b in A, with a its center, and let R=A-{a,b}. Process the vertices i in R in some fixed order by one backward pivot (a,i) each. Select each earlier vertex j of R iff ij is a target edge; never select a later vertex of R. Select b according to a bit y_i to be specified. Select each vertex x of an earlier block iff ix is a target edge. For each later block F, select its center f iff i's target degree into F is odd. Select no other vertices.

At the time of pivot (a,i), vertex i is isolated: earlier blocks selected only the center a of A, and earlier pivots of A never selected i. Thus every such backward move is legal, regardless of other selections.

### Final pair corrections

After these p-2 pivots, every edge within R is correct. Let h_xy be the target adjacency bit. For i in R, the current a-i bit is

    c_i = 1 xor (parity of later target neighbors of i in R).

Its current b-i bit is y_i. Define d_i=c_i xor h_ai and choose y_i=h_bi xor d_i. This choice is known before any moves (depends only on target and order), so now both pair incidences ai,bi can be corrected by toggling them simultaneously iff d_i=1.

The current ab bit is XOR_i y_i. Substitution gives

    current_ab xor h_ab = (p-2+e_G(A)) mod 2.

This is 1 iff A is good.

For an earlier-block vertex x, its current b adjacency is zero, and its a adjacency is initial row parity into A xor all processed target incidences, hence h_xa xor h_xb. Therefore the needed final correction is to toggle both a-x and b-x iff h_xb=1. For a later center f the identical argument uses proxy bits h'_vf = parity of v's target degree into F; their total over v in A is zero by even crossing. This gives current a-f=h'_af xor h'_bf, current b-f=0, so correct both iff h'_bf=1. All other later vertices remain nonadjacent.

Thus the only pending changes are prescribed paired toggles at (a,b) for a set D of third vertices, plus toggling ab iff A good. For any third vertex, a simultaneous toggle of its two incidences is legal in at least one of the forward/backward directions: both zero require backward; both one require forward; exclusive adjacency allows either. Its pattern is unchanged until it is selected.

If A bad, use two consecutive pivots (a,b), one in each direction, selecting each x in D exactly at one legal occurrence. This fixes everything and leaves ab as required. Total p moves = |A|-1+1, the parity lower bound for this block.

If A good, a single pivot suffices when all needed toggles are compatible with its direction. Otherwise use three consecutive pivots (a,b), which alternate directions and contain both directions; assign every x in D to one legal occurrence. Total at most p+1. If p=2 and A good, ab must be a target edge, and initially absent. There are no internal third vertices and every outside vertex has zero adjacency to b, so the single backward pivot always suffices. Singleton cost zero.

The invariant is restored for this block and then inductively yields the target graph. Reversing the sequence gives legal emptying.

Without any merging the count is <= n-g+2s. To improve it, pair off the s potentially problematic good blocks. Replace each pair by its union before performing the construction. Even crossing is preserved, and union of two good blocks is bad (their parity |A|-e(A) adds). Its legal construction costs exactly its new parity lower bound, which exceeds the old two-good-block cost by two. An unpaired problematic block costs at most two extra. All other blocks cost their original lower bound. This proves the claimed n-g+2 ceil(s/2). Since each size>=3 good block contributes >=2 to n-g, s<=(n-g)/2. Apply an optimal unrestricted partition to get the universal bound.

## 2. Disjoint unions of once-subdivided multigraphs

Let G be the disjoint union of S(M_j), j=1,...,c, where each M_j is connected loopless, has p_j>=2 original vertices, and q_j edges (parallel allowed). Arbitrary additional isolated vertices do not change the result. Define

    P = sum_j p_j,
    e = number of components with even p_j,
    h = number with odd p_j and complete support(M_j),
    o = number with odd p_j and noncomplete support(M_j).

**Theorem.** Exact lengths are

    L(G)=2(P-c),
    U(G)=P-o-h,
    B(G)=U(G)+2 ceil(max(h-e,0)/3).

Consequently disjoint components can erase each other's legal obstructions. For k disjoint C6s, U=2k and B=2k+2ceil(k/3), showing the absolute gap B-U is unbounded (and the asymptotic ratio at least 4/3). Adding even-core subdivision components can remove this gap entirely.

### Lower bound via quotient clusters

L is additive over graph components (source Observation 2.5), and the connected subdivision result gives L=2(P-c).

For any unrestricted or legal sequence, take its pivot-component even-crossing partition. The quotient graph of G by this partition may join distinct original connected components if their vertices share a block. Its connected components partition the original nontrivial components into clusters J. Some extra isolates may also belong to these clusters, or form isolate-only quotient components. No pivot block straddles clusters.

In cluster J, put P_J=sum p_j, Q_J=sum q_j. If z_J additional isolates belong to its blocks, it has P_J+Q_J+z_J original vertices and exactly 2Q_J edges. Its quotient is connected, and each distinct quotient edge corresponds to at least two original edges. Hence it has at most Q_J+1 blocks. The pivot lower bound gives at least P_J+z_J-1 moves within the cluster, and even parity (its original edge count is even and external pivot moves do not change its internal graph). In particular the count is at least P_J-1 when P_J odd, or P_J when P_J even. For singleton clusters with odd p and complete support, legal length is at least p+1 by the connected theorem, even with isolates: restrict the original sequence to pivots in the cluster and only selected vertices there, which remains legal. Other-cluster pivots cannot change any internal edge of this cluster.

Thus for unrestricted moves the cluster lower cost is P_J-1 rounded up to even, and for legal moves it is the same except singleton odd complete-support components cost two extra. Ignore any isolate-only clusters, whose costs are nonnegative.

For U, splitting every cluster into original components never increases the lower cost: each odd p_j contributes -1 relative to P_J, while a merged cluster contributes at best -1. The connected constructions attain the resulting sum U=P-o-h.

### Attaining every legal cluster cost

For a singleton use the connected theorem. For a cluster of >=2 original components, put all P_J original vertices on the core side and all subdivision vertices on the other side. They have even degree two. If P_J is even, the pivot-star construction from the connected theorem gives P_J moves (connectivity not needed in that upper proof). If P_J is odd, choose the special pair a,b in distinct original components, so they have no common subdivider; the same construction takes P_J-1 moves. Thus every clustering's lower cost is attainable exactly, by separate sequences on its clusters. The optimum is precisely the minimum over clusterings.

### Closed form for the cluster optimum

Relative to P, each multi-component cluster contributes -1 if it has an odd number of odd-core components, otherwise 0. Singletons of types O (odd noncomplete), E (even), H (odd complete) contribute -1,0,+1 respectively.

Every O can be a singleton in an optimum: extracting one or more O's contributes -1 each, while the leftover cluster costs at most 0 except when it is a singleton H. For one extracted O and leftover singleton H the original two-odd cluster had cost 0, unchanged. With >=2 extracted O's even a leftover H costs at most -1 overall. Empty leftover is harmless. Hence extraction never worsens the objective.

Pair H with E wherever possible. Within an E/H mixed cluster extracting one H-E pair costs -1; the leftover group has cost at most 0 except a singleton H (in which case original parity even and the new total is 0). If leftover has odd H count >=3 it costs -1; if even it costs 0. Thus extraction never worsens. Once mixed clusters are exhausted, even components can be singletons. An unpaired E can be paired with one H from an H-only group: if that group had size 1, cost improves 2; size 2, cost unchanged; odd size >=3, cost unchanged; even size >=4, cost improves 2. Therefore min(e,h) such pairs can be made in an optimum.

Let r=max(h-e,0) remaining H components. An H-only odd group of size >=3 contributes -1; an even group contributes 0; a singleton contributes +1. If a such odd groups and b singletons, then 3a+b<=r, and cost b-a. Its minimum is -floor(r/3)+1_{r mod 3=1}: use triples and then either no leftover, a singleton, or a pair. For the lower bound a<=floor(r/3), and when r mod3=1 and a=floor(r/3), the one leftover cannot form an even group and must be a singleton. If fewer odd groups, the objective is already >=-floor(r/3)+1. Thus this is optimal. Adding the extracted O and H-E contributions gives

    B=P-o-min(e,h)-floor(r/3)+1_{r mod3=1}
     =P-o-h+2ceil(r/3).

This proves the exact formula.

## Scope and next directions

The universal construction is analytic and supplies explicit legal sequences; the disconnected theorem is an exact all-order consequence. Source forward cyclomatic results remain prior art. Independent reviews and comprehensive priority assessment are pending. The general Q8.1 remains open, but the admissibility gap is now bounded by a constructive function of the exact unrestricted optimum and known to be unbounded additively. Next: improve the universal bound, explore a forward-merge normal form, and characterize additional sparse families.
