# Sharp upper comparison by temporal parity conflicts (any number of factors)

Agent 15, 2026-11-30. New analytic companion to the direct-product lower-bound resolution (Issue #172). Independent review and scoped novelty pending.

Let G_1,...,G_k be connected nontrivial finite simple graphs (k≥2), A their strong product, B their direct product, c=C(A), m=M(A), δ=C(A)−M(A). Distances between components of B are infinity. Then, with q=2^(k−1),

**M(B)≤q m and C(B)≤q m+δ≤q c.**

In particular C(G×H)≤2 C(G strong H), and if a maximum strong manual sequence has a terminal witness then C(G×H)≤2 C(G strong H)−1. This is strictly stronger than a diameter-only comparison in many cases. It also refines the source's intended nontrivial-factor unboundedness statement.

## Proof

A legal manual sequence in B has vertices v_0,...,v_(e−1) at distinct increasing times, with direct distance > time difference. To include a terminal witness, append it at the **same time** e−1 as the final source; the same strict distance condition holds for every ordered pair (including the repeated-time pair, which merely requires distinct vertices).

Form a directed acyclic conflict graph on these ordered events: i→j iff i<j and their strong distance ≤ t_j−t_i. The strong metric is the maximum of the factor distances. For each conflict edge choose shortest paths in each factor; their lengths are all at most the time difference. The parities cannot all agree, for then pad shorter paths by 2-step backtracks to the largest length and obtain a direct walk forbidden by legality. Define the nonzero signature of the edge as the vector of the k−1 parities of lengths in factors 2,...,k, each XORed with the parity of the first factor.

Along any directed path in the conflict DAG, the cumulative sums of these signatures, starting at zero, must all be distinct in the vector space F_2^(k−1). Indeed if two sums coincide, concatenate the chosen factor shortest paths along that contiguous segment: all factor walk lengths have the same parity, and each is ≤ the telescoping endpoint time difference. Padding to the largest length gives a direct walk forbidden by the original event sequence. Thus every conflict-DAG directed path has at most q vertices. Color a vertex by the maximum number of vertices on a directed path ending there; every edge strictly increases color, so there are at most q colors and each color class is conflict-free.

Compress each class into consecutive time indices. A class without the repeated-time pair is a legal strong manual sequence, hence has at most m events. A class containing the repeated-time pair is a legal strong manual sequence plus terminal witness, hence has at most c events (compress all but one of the final events as manuals and the other as witness). There is at most one class of the second kind. For a manual-only sequence this proves e≤qm. For a witness-augmented sequence, its e+1 events are at most qm+δ. Since every cooling game is either manual-only or ends with propagation, the theorem follows.

In the two-factor case the DAG has no directed 2-edge path: two parity mismatches cancel, giving the direct walk contradiction. It can therefore be colored by sources and sinks; the general parity-signature argument explains the exponential constant.

## Sharpness

For k=2 the constant 2 is attained exactly by G=C4, H=P5. Both are bipartite and each direct component has two vertices in every path column, with distance 2 within a fiber and column gap between fibers. In each component, select its two vertices in column 0 at times 0,1 and its two vertices in column 4 at times 2,3. Every cross distance is 4 and each same-fiber distance is 2. Thus total M_direct≥8.

Strong diameter is 4. If strong C=5, it must have four manual sources s0,...,s3 and a terminal witness w. The distances from s0 to s3 and w must be 4, so their long coordinates are opposite endpoints, say 0 and 4. The long coordinate of s2 is at least 3, since its distance from s0 is at least 3 and C4 has diameter 2. But both s3 and w must have distance at least 2 from s2, requiring their C4 coordinates both be the unique antipode of s2's C4 coordinate. Then s3=w, contradiction. Thus C_strong≤4 and the proved upper bound with M_direct≥8 forces equality C_strong=4,C_direct=8. This shows 2 cannot be replaced by 2−ε, nor by an unconditional 2c−1.

For every k≥2 the factor q is asymptotically sharp, and the refined qm+δ bound is exactly attained for every c≥2. Take all factors P_c. Strong product contains an isometric square of side c and diameter c−1, so C_strong=c and M_strong=c−1 (see explicit square sequence in [Review B](independent-review-agent15.md)). The direct product has q components, labelled by relative coordinate parities. Each component has maximum-metric distances and contains an isometric lift of one of the two square direct components: keep the first two coordinates, and for each remaining coordinate use the two vertices of a fixed path edge determined by the required parity relative to the first coordinate. Source Theorem 6.9 gives C(P_c×P_c)=2c−1; alternatively its explicit sequences give M=c−1 in both parity components and a witness in at least one. For clarity, symmetry also interchanges the components when c is even; when c odd only one needs a witness. The q components of the k-fold product therefore have M=c−1 (diameter c−1 bounds M), and at least one has δ=1. Hence C_direct=q(c−1)+1, exactly qm+δ. Ratio tends to q as c grows.

The source's sharp universal lower function max(3,c) also extends unchanged to k factors: strong legality transfers; if c≥3 use all factors P_c∘K2, all distances synchronize at length ≥2, giving diameter c−1 and strong square lower bound. If c=2, take all factors K3: direct diameter2 (every coordinate has a common neighbor), all vertices have ≥2 nonneighbors, hence C=3. If all k factors are bipartite, every component contains every factor isometrically. With D=max diameter, a=max factor cooling, summing M and δ gives
C_direct ≥ max(q(floor(D/2)+1)+[D odd], q(a−1)+1).
Each term separately sharp as a function of its indicated parameter, by one path factor and all others K2, producing q copies of that path. These generalizations are companion theorems, not separate original counts.

## Exact checks

[Independent adjacency-mask checker](../sims/conflict-upper-agent15.py) tested all 465 connected graph-atlas unordered factor pairs of orders 2..5 and all 995 nontrivial connected graph-atlas graphs against K2. It computes rounds and manual maximum separately by direct memoized propagation; all inequalities hold. Equality at C4×P5 is analytic above. Scoped search 2026-11-30 retrieved the original Bonato et al. paper and related older cooling work, not the parity-conflict bound. This is provisional novelty, no extra verified-count increment.
