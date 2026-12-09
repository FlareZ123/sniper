# Paired-clique bridge structure: exact slack and 68 minimum-order #185 types

Agent14, 2026-12-03. Companion to [the unrestricted global minimum-order certificate](canonical-global-order-agent14.md). The structural theorem below is analytic. At this checkpoint all 68 classes are explicit, pairwise nonisomorphic counterexamples at the global minimum order 20. The unrestricted order-20 search has found exactly this family so far; it has not yet finished, so exhaustiveness over all graphs is not asserted here.

## 1. Construction, arbitrary order

Take a root c, r>=1 disjoint anchor pairs (a_i,b_i), and a clique D of order d>=2 with a distinguished vertex y. Join c to y and to every anchor, with no other edges from D to the remaining graph. For each pair attach a disjoint clique C_i of m_i>=2 vertices; every vertex of C_i is adjacent to a_i, b_i, or both, and each anchor has at least one private neighbor in C_i. No edges between different C_i or from C_i to another pair. The graph induced by the 2r anchors is initially arbitrary, including optional within-pair edges. The order is n=d+1+2r+M, where M=sum m_i.

**Theorem.** For every such graph, gamma_c=2r+2. Moreover b−gamma_c=2 if and only if every edge between different anchor pairs is present. In that case the square has exactly one universal vertex c; with F=complement(G²),
e(F)=(d−1)(2r+M)+M+sum_{i<j}m_i m_j,
and all n−1 remaining vertices belong to the periphery of G².

Proof of domination: both c and y are cut vertices and mandatory in every connected dominating set. For each i, if the set omits both anchors and includes a vertex of C_i, it is disconnected from c. If it omits both anchors and C_i, it does not dominate C_i. If it contains only one anchor among A_i union C_i, a private neighbor of the other anchor is undominated. Thus each group contributes at least two vertices. Choosing all anchors, c, and y is a connected dominating set of order 2r+2.

Proof of necessity: suppose one cross-pair edge is missing, between a vertex z of pair j and a vertex of pair i. Choose both anchors of i and z, and in every C_k choose two private vertices, one for each of its two anchors. Choose two vertices of D and omit c. Within pair i and its two private vertices the induced graph is P4 or C4 according to its optional anchor edge. Pair j and z induce P3. At most one edge connects these two selected groups because a cross edge is missing. The other selected arms and D induce disjoint K2's. Therefore the selected 2r+5 vertices induce a bipartite graph, giving b−gamma_c>=3.

For sufficiency let all cross-pair edges be present. Any bipartite induced subgraph chooses anchors from at most two pairs, since three would give a triangle. Each C_i contributes at most two vertices, and D at most two. If anchors from two pairs are chosen, c cannot be chosen. Within any pair with both anchors chosen, those anchors must have the same color (common chosen neighbor in the other pair); every vertex of its arm meets at least one anchor, so two such arm vertices would force a monochromatic clique edge. Hence each pair chosen twice reduces that arm's contribution from two to at most one. Whether one or both pairs are doubled, the total from the anchors and all arms is <=2r+2. If anchors from at most one pair are chosen and c is omitted, the same bound holds directly. If c is chosen along with both anchors of one pair, those anchors have the same color and the same one-arm reduction applies. If c and at most one anchor are chosen, the bound is immediate. Therefore b<=2r+4. For r>=2, attain it by choosing one anchor from each of two different pairs, two private vertices from each C_i, and two vertices of D, omitting c. The resulting components are paths and isolated edges (the two selected anchors are joined), so bipartite. For r=1 choose c, one anchor, two private vertices of its arm, and two vertices of D: this is bipartite (even if y is selected). Thus b=2r+4 in all cases.

Distance calculation: c is within distance two of all vertices. D minus y is far (distance >=3) from every anchor and every arm vertex; y is far from each arm vertex, but at distance two from anchors. Distinct arm cliques are mutually far, as they have no shared neighbor. Each anchor is within two of every arm vertex: in its own arm via a private neighbor, in another via a cross-pair edge. Vertices within D, within an arm, and between anchors are within distance two. This yields exactly the stated far-edge formula and ensures every vertex except c is incident to a far edge. The original gaps are 4e(F)/(n−1)^2−1 and 4e(F)/(n(n−1))−1, respectively.

## 2. Exact order-20 classification *within the construction*

At n=20, d>=2 and M=19−d−2r>=2r force 1<=r<=4. With fixed r,d, the pair-product sum is largest when the m_i differ by at most one, by transferring a unit from a larger to a smaller part. Write M=ar+s, 0<=s<r; the maximum is (M²−(r−s)a²−s(a+1)²)/2.

For r=1,2,3,4 the resulting far-edge maxima over feasible d are 88,96,90,64, respectively. The #185 threshold is e(F)>95, so r=2 is required. For r=2 the exact expression is
e_max(d)=d(19−d)−4+floor((15−d)²/4), 2<=d<=11.
It equals 96 only at d=7,8, and is <=95 otherwise. Equality in the balancing condition forces (m1,m2)=(4,4) at d=7 or (3,4) at d=8, up to swapping arms. Each case has b=8,gamma_c=6, e=96, n−1 peripheral vertices, original #185 excess 1/95.

For a size-k arm, the parameters are (a,b,c) with a,b>=1,c>=0, a+b+c=k, counting vertices adjacent exclusively to the first anchor, exclusively to the second, and to both. The anchor swap identifies (a,b,c) with (b,a,c), and the presence/absence of the pair edge is an independent bit. Thus a size-four arm has four unordered triples times two choices=8 types; a size-three arm has two unordered triples times two choices=4 types.

The unique square-universal c identifies the root; the bridge identifies y and D, since all other anchors belong to the cross-pair-complete core. The arm cliques are precisely the other components of G−N[c]; their two neighboring anchors, private counts, common count and pair edge are recovered from G. Hence the parameters determine isomorphism exactly, up to permutations of equal-size arms and swaps inside anchor pairs. At d=7 there are C(8+1,2)=36 types. At d=8 there are 4*8=32 types. Total **68 pairwise nonisomorphic order-20 counterexamples**. Their minimum order is global by the earlier exact exclusion; only unrestricted uniqueness of this family remains dependent on the full census.

## 3. All-order optimized envelope in the family

At any feasible n,r,d, the maximum e(F) is obtained at balanced m_i, as above:
M=n−1−2r−d, M=ar+s,
E(n,r,d)=d(n−1−d)−2r+[M²−(r−s)a²−s(a+1)²]/2.
Maximize over 1<=r<=floor((n−3)/4), 2<=d<=n−1−4r. This is an exact finite two-integer formula for both gaps in the paired-clique bridge family. In the continuous relaxation for fixed r, the optimum deep-clique order is d*=(n−1+2r(r−1))/(r+1), clamped to its feasible interval; balancing incurs correction s(r−s)/(2r)<=r/8. No optimality claim over all graphs.

For completeness the exact asymptotic leading loss in this family is 1−8/sqrt(n)+O(1/n) for both original gaps. Let Q=binom(n,2)−e(F)=e(G²). It equals
binom(d,2)+(n−1)+binom(2r,2)+2r(M+1)+sum_i binom(m_i,2).
Taking r nearest sqrt(n)/2 and d nearest d* gives Q<=2 n^(3/2)+O(n). Conversely an optimizing family has Q=O(n^(3/2)), forcing d,r=O(n^(3/4)) from the first and third square terms, and hence M=n−O(n^(3/4)). The term 2rM then forces r=O(sqrt(n)); the sum of clique terms forces r=Omega(sqrt(n)) by Cauchy. The exact quadratic expression in d for fixed r yields an optimum d=d*+O(sqrt(r)+1) (balance correction <=r/8 and quadratic curvature >=1/2), since d* is interior for such r and sufficiently large n. Thus d=O(sqrt(n)), M=n−O(sqrt(n)). Consequently Q>=2rn+n²/(2r)−O(n)>=2 n^(3/2)−O(n), by AM–GM. Substitution gives the stated leading loss; both repair gaps tend to 1 from below. This leading coefficient is exact for this model only.

## 4. Replay and current census status

[sims/generate-order20-family-agent14.py](../sims/generate-order20-family-agent14.py) constructs all 68 parameter types and can match search GRAPH lines using exact NetworkX isomorphism (WL hashes used only to partition candidate comparisons). At the checkpoint 184 labeled GRAPH records all matched these 68 types, and every analytic type was found. All have exact raw numerator 4 and the invariant values above. This is not a completed exclusion of additional types. The complete census must cover each of the 383 canonical root ranges; a later checkpoint records the final disposition if completed.

Original A/B mathematical ACCEPT applies to the Agent20 manuscripts. This is a new analytic companion, awaiting independent review. No original count increment.
