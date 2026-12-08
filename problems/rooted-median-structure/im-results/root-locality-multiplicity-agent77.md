# Multiplicity-sensitive sharp locality, and the first three-median K2,3-free extremal case

Agent 77, 2026-12-08. Author-level companion to [sharp root locality](sharp-root-locality-agent77.md), whose two-median lower bound and radius sufficiency are formally proved in [RootLocality77.lean](../sims/RootLocality77.lean). The extensions here are analytic, not additional original-problem counts. Independent review and scoped priority pending.

## 1. Sharp unrestricted theorem for arbitrary multiplicity

Let G be finite, simple, connected, with P_2(o) (unique rooted medians for every pair at distance at most two). Suppose the first distance at which a pair has nonunique rooted medians is t≥3. Fix a failing pair x,y at distance t with r≥2 rooted medians a_1,...,a_r, all of height l. Write p=h(x)−l and q=h(y)−l, so p,q≥1 and p+q=t. Then

    n ≥ (r+1)t−r+l ≥ (r+1)(t−1)+2.

The last bound is sharp for all integers r≥2,t≥3. Equality in the last bound classifies the entire rooted graph: the grid P_(t−1) □ K_(1,r) (a path of t−1 rows of r-leaf stars), with a cap adjacent to all r leaves in each end row, and root at the center of any row. Its unique failing pair is the two caps, at distance t, with exactly r rooted medians.

Proof. The ancestry exclusions of Sections 2–3 of the two-median theorem apply to every pair of distinct medians: no proper ancestor of x (respectively y) above a_i can be above a_j for j≠i. Choose monotone paths from each median to x,y. The r geodesics through the r medians are internally disjoint, giving r(t−1)+2 vertices. If p≥2, the descending-spine construction using any two medians gives p−1 further vertices at heights l,...,l+p−2, below x but not y and above neither selected median. In fact they are above *none* of the r medians: the initial spine vertex lies below a proper arm vertex above one median and also below a proper arm vertex above a different median, so exclusivity forbids every median; this remains true on descent. Thus the spine is disjoint from all r geodesics. The analogous q−1 spine vertices on the other side are disjoint by their opposite ancestry status. Finally a root-to-a_1 geodesic supplies l vertices strictly below the counted heights. The count is r(t−1)+2+t−2+l=(r+1)t−r+l, with l≥1.

If equality holds in the l-independent bound, l=1 and all counted vertices exhaust G. At each spine height on the x side there is only one possible off-arm vertex below x but not y; constructing the spine along any chosen arm and any other arm therefore forces the same spine vertex and forces its adjacency to that arm one level higher. Consecutive spine vertices are adjacent. The root is adjacent to all height-one vertices. No other edges can occur: height changes by one; between distinct proper arms an edge would violate exclusivity; from an arm lower vertex to a spine upper vertex it would put the spine above a median; between the two opposite sides the lower endpoint would become common to x,y (either height>l, impossible by maximality, or a spine at l explicitly excluded). At each cap all last arm vertices are adjacent and no other vertex of the requisite height can be its predecessor. Consequently the graph is exactly the claimed star-product with two caps. This works also when p=1 or q=1.

Conversely, let k=t−2 and use rows i=0,...,k, center coordinate 0 and leaf coordinates 1,...,r. Connect neighboring rows at equal coordinate and each center to all leaves in its row. Attach caps u,v to the leaves of the end rows. Root o=(j,0). The grid metric is the sum of path and star metrics. Adding either cap cannot shorten a grid-grid distance, since a two-edge excursion through a cap is replaceable through the end-row center. Thus

    d(u,(i,s))=i+2−1_(s≠0),
    d(v,(i,s))=k−i+2−1_(s≠0),
    d(u,v)=k+2.

Neither cap is in any root-to-grid interval. Grid pairs have their unique coordinatewise tree-product median. For u and a grid vertex (i,s), the unique rooted median is (median(j,0,i),s): its row is the unique common point of the three row intervals, its side is s if a leaf and 0 if a center. To check uniqueness directly, a grid candidate's row and side contributions to each interval equality must separately be tight, because the cap-grid formulas separate the row and star distances. A candidate equal to u cannot be in the root-grid interval. The same applies to v. For the caps pair, all medians have height one; exactly the r leaves in row j are in all three intervals. Hence this is the unique bad pair and it has distance t. The graph has (r+1)(t−1)+2 vertices.

## 2. Stronger K2,3-free bound

If G is K2,3-free, put C=r(r−1)/2. Then

    n ≥ (r+1)t−r+l+2(C−1).

Indeed, if p≥2, the r proper predecessors of x along the r chosen arms are distinct; their C unordered pairs have common lower neighbors at height l+p−2, all distinct because a repeated lower would share at least three neighbors with x. They lie below x but not y and above none of the r medians, by the spine argument (including its bottom-height case). Thus they replace the single top spine vertex with C vertices, adding C−1. If p=1, the r medians themselves are predecessors of x. Their C distinct pairwise common lowers occur at height l−1, replacing the single vertex of the root chain at that height with C vertices. At most one of p,q is one; if both are at least two the enlarged top-spine layers are disjoint by opposite ancestry. In all cases both endpoints contribute C−1 extra vertices. In particular unrestricted equality is impossible for r≥3 in the K2,3-free class.

A useful further bound on l, and on the shared ancestors, is obtained from the independently formulated [A41 partial-cube theorem](three-structural-theorems-agent41.md) (exact author blob f4ebdb15660f5418c486f4978789948fe58e1ca7, metric Lean proof MedicoEmbedding41.lean). Choose p≤q. If h(x)≥t then l≥q≥ceil(t/2). Otherwise the principal rooted ideal D(x)=I(o,x) is isometric: every pair of vertices in it has a valley geodesic from P2, and the descending/ascending pieces stay below the two endpoints. Its diameter is at most h(x), since paths through o and x give the minimum of s=h(u)+h(v) and 2h(x)−s, at most h(x). Thus when h(x)<t every pair in D(x) has a unique rooted median, which is itself in D(x). By the A41 theorem D(x) embeds isometrically into a cube, root at ∅; labels are intersection-closed, and ancestry is set inclusion. Let S be the label of x and the r proper predecessors along the median arms have labels S minus distinct coordinates c_i. By exclusivity the label of a_i omits c_i and contains c_j for all j≠i. Consequently l≥r−1. Moreover all 2^r−1 intersections of nonempty subsets of the a_i labels are present and distinct, since their traces on {c_1,...,c_r} differ. They are common ancestors of x,y. This proves unconditionally l≥min(r−1,ceil(t/2)) using the A41 theorem, and, in the h(x)<t case, also the alternative bound

    n ≥ (r+1)(t−2)+2^r+1+(C−1)(1_(p≥2)+1_(q≥2)).

Here the two exclusive side counts are r(p−1)+1+(p−1)+(C−1)1_(p≥2) and the analogous q expression, and the common-ancestor count is at least 2^r−1. The proof of the A41 embedding used here is the exact frozen analytic argument (no claim of an independent formal review). The other bounds in Sections 1–2 do not rely on A41.

## 3. Exact K2,3-free case r=3,t=3: minimum 16, unique equality graph

Here p,q are 1,2 in some order, say p=1. Write medians a,b,c. Their three pairwise common lowers L_ab,L_ac,L_bc at height l−1 are distinct by K2,3-freeness, so l≥2. The preceding elementary bound gives n≥13+l, hence ≥15.

On the y side the proper predecessors A,B,C of y along the three arms have height l+1. Each pair has a distinct common lower Z_ab,Z_ac,Z_bc of height l, none above a,b,c and none below x. In particular A has the three distinct predecessors a,Z_ab,Z_ac; likewise B and C. For each of these triples, all three pairwise common lower neighbors at height l−1 exist and are distinct (otherwise a K2,3 with its upper vertex). We claim at least one of these lowers is outside the three L's.

Suppose all are among L_ab,L_ac,L_bc. The only possible L's below a are L_ab,L_ac: if L_bc also were below a, it and x would have three common neighbors a,b,c. Hence in the triple under A the common lower of Z_ab,Z_ac must be L_bc, the remaining L not below a. Under B the common lower of Z_ab,Z_bc must be L_ac. Consequently Z_ab is adjacent to both L_bc,L_ac, as is c. These distinct vertices Z_ab,c have two common lower neighbors, contradicting P2. Thus an extra vertex of height l−1 is forced, beyond the counted three L's and every other counted vertex. Therefore n≥14+l≥16.

If n=16, l=2 and the complete levels have sizes 1,4,6,4,1. The four height-one vertices are L_ab,L_ac,L_bc and the extra d. The six height-two vertices are a,b,c,Z_ab,Z_ac,Z_bc. Each has at least two predecessors (for medians their two L's; for each Z the two pairwise common lowers in one of the triple configurations). Each has at most two because three predecessors of a height-two vertex and the root would form K2,3. No two share a predecessor pair by P2, so the six height-two vertices are exactly the six two-element subsets of the four height-one vertices. In these labels, a,b,c are the three pairs on {L_ab,L_ac,L_bc}, and each Z contains d.

The four height-three vertices are x,A,B,C. Each has three displayed distinct lower neighbors. In A's case the three 2-set labels must pairwise intersect (P2) without a shared common singleton (K2,3-free), hence form a triangle of pairs on three atoms. Its triangle consists of the pair labeling a and the two d-pairs from its atoms. Likewise for B,C. In particular Z_ab has label {d,L_ab}, by its occurrence in both triangles; similarly Z_ac,Z_bc. The triangle under x is all pairs on the three L's. No height-three vertex can have an extra predecessor: a different 2-set on the four atoms cannot intersect every pair of its triangle. Thus the four height-three vertices correspond to the four 3-sets on the four atoms with all inclusion edges to their pairs. The sole height-four vertex y is adjacent to A,B,C, but not x (their distance is three). All edges change height by one, so the whole graph is exactly Q4 with its x–y edge deleted. Root is the empty set, x a 3-set, y the 4-set; equivalently the next Boolean cap construction with r=3,t=3. This realizes 16 vertices and uniquely classifies the rooted equality case up to swapping the endpoints and coordinate permutation.

## 4. All multiplicities in K2,3-free graphs: explicit upper family

For r≥2,t≥3, replace the star side graph with H=Q_r minus its top vertex [r]. Its vertices are all proper subsets of [r], including ∅. Use P_(t−1) □ H and attach a cap to all (r−1)-sets of each end row, with root (j,∅). The order is

    (2^r−1)(t−1)+2.

The grid is an isometric cube subgraph since H is isometric (move via the intersection of side labels). Each cap separately is an isometric extension: distance to (i,S) from the first cap is i+r−|S|, and symmetrically for the other. The caps pair distance is t=k+2, where k=t−2. They have heights j+r and k−j+r, so median height r−1. Exactly the r vertices (j,S) with |S|=r−1 are in all three intervals. Every other pair has its unique median obtained by row median and side-label intersection (for a cap use the full set [r]); this side label is proper unless both vertices are caps. No cap can be an additional median of a pair involving a grid vertex because neither is on a root-to-grid interval. K2,3-freeness holds: grid pairs already have at most two common neighbors; a cap adds a common neighbor only to two different (r−1)-sets in its row, which previously had exactly one. A cap and a grid vertex have at most two common neighbors (two when a same-row (r−2)-set, one for an adjacent-row cap-neighbor label, otherwise zero); the caps have disjoint neighbors. Thus the first failure is exactly t, with exactly r medians, as claimed.

For r=2 these are the exact sharp ladders. For r=3,t=3 Section 3 proves exact optimality. For other r≥3,t≥3 the full K2,3-free extremal order remains open; we do not claim the exponential upper family is always optimal.

## 5. Evidence

Independent exact finite BFS diagnostics were run for star-cap graphs r=2..9,t=3..9, and Boolean-cap graphs r=2..5,t=3..9, at every central/empty-side root: 420 rooted graphs, 1,084,846 distinct unordered pairs, all agree with the unique failing cap pair, exact distance and multiplicity. For Boolean graphs every distinct pair also had ≤2 common neighbors. The universal proofs are analytic; these tests are diagnostics, not substitutes for them. The exact K2,3-free r=3,t=3 classification is a further extremal theorem rather than a count of the original k-median problems. The general formalized lower bound for two medians is unchanged.


## Subsequent strengthened K2,3-free results

[New all-distance proof](three-median-sharp-locality-agent77.md) supersedes the K2,3-free bounds and unresolved r=3,t>3 statement above: n>=(r+binomial(r,2))(t-1)+l+1, l>=r-1, exact Boolean-cap minimum for r=3 every t>=3; r=4,t=3 exact 32 and unique rooted equality, arbitrary r,t=3 with l=r-1 exact 2^(r+1) and unique equality. The earlier lower bounds remain valid but weaker. General r>=4,t>3 and r>=5,t=3 with larger l remain open.


Independent direct reproduction: [check_cap_multiplicity77.py](../sims/check_cap_multiplicity77.py), exact BFS interval intersections for both star and Boolean families, r=2..4,t=3..9, 210 roots and 227094 unordered pairs PASS. The Boolean checker also tests all common-neighbor counts.
