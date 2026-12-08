# Sharp common-upper locality at minimum possible upper height (Agent 77)

Author-level analytic companion, 2026-12-08. Independent review and external priority pending; no original-problem count change.

## Theorem

Let G be a finite connected graph with distinguished root o, with exactly one rooted median for every pair at distance less than t, where t>=3. Suppose a failing pair x,y at distance t has at least two rooted medians of common height l, and has a common upper v at height t+l (the minimum possible height of any common upper). Then

    |V(G)| >= binom(t+2,2) + l - 1.

No K2,3 exclusion is needed for this lower bound. If l=1, equality holds precisely for the cyclic triangular principal interval described below. In particular for graphs with greatest root-order vertex of height t+1 and first failure t, the sharp minimum order is binom(t+2,2), uniquely attained by that rooted graph. All t>=3 occur. Sections 7--9 prove exact common-upper minima for t<=6; the general excess-height minimum remains open for t>=7.

## 1. Local ingredients

Write h(z)=d(o,z), and z<=w if h(z)+d(z,w)=h(w). As established in [sharp-root-locality-agent77.md](sharp-root-locality-agent77.md), P2 forces each edge to change height by one, and any pair with common neighbor at distance two has a unique common lower neighbor when at equal height. Peak lowering proves existence of rooted medians globally, with distance h(a)+h(b)-2H(a,b), where H is the maximum common-lower height. A failing pair at distance t has median height l>=1; neither endpoint is comparable to the other. Put p=h(x)-l,q=h(y)-l, so p,q>=1,p+q=t. Every common upper has height at least l+t.

## 2. Defect propagation along a tight common upper

Suppose q>=2 and choose x' a successor of x on a monotone path to v. Then d(x',y)=t-1: the path via v has that length, and the triangle inequality gives the reverse bound. Its unique rooted median m has height l+1.

The pair x,m has distance at most 1+d(x',m)=p+1, so H(x,m)>=l. Since m<=y this maximum is exactly l. Thus some old median a of x,y lies below m. There cannot be two: p+1<t and x,m would fail at distance p+1. Pick another old median b, not below m. Choose a predecessor y' of y lying on a monotone b--y path. Then d(x,y')=t-1 via b and the triangle inequality; its unique rooted median is b.

If m<=y', then a would also be a median of x,y', impossible. Thus m is not below y'. Their height difference is q-2>=0, and a path via y has length q. Bipartite parity and noncomparability imply d(m,y')=q<t. Its unique median c has height l, lies below both m and y', and differs from b (which is not below m). It is not below x, because otherwise x,y' would have both b and c as medians.

Now b,c are both common lowers of x',y' of height l. No higher common lower exists: it would lie below x',y, whose unique maximum-height common lower is m at height l+1, but m is not below y'. Therefore x',y' is again a failing pair at distance t, with median height l. The common upper v is still tight. The transition retains b, loses a, and gains c which is not below x. The old and new median sets intersect in exactly one element because every shared median is also a median of x,y', a pair at distance t-1.

By reversing x and y the same operation can decrease p whenever p>=2. First reach p=1 by reversed transitions, then repeatedly increase p up to t-1. We obtain chains

    x_1 < x_2 < ... < x_(t-1) < v,
    y_(t-1) < ... < y_2 < y_1 < v,

with heights h(x_i)=l+i, h(y_i)=l+t-i, all pairs x_i,y_i failing at t and each transition adding a median not below x_i, hence new to all earlier sets. Their union has at least 2+(t-2)=t distinct height-l medians.

The chains are cross-incomparable: x_i<=y_j would imply x_i<=y_i for i<=j, and x_j<=y_j for i>=j. The reverse relation is equally impossible. Thus the 2(t-1) chain vertices are all distinct.

## 3. Triangular count

For 1<=j<i<=t-1,

    d(x_i,y_j)=t-i+j.

The upper path via v has exactly that length, and d(x_j,y_j)=t gives the reverse bound. The unique median M_ij has height l+i-j. These vertices are outside both chains by cross-incomparability, and above the height-l median union. They are distinct from v.

They are pairwise distinct: equality M_ij=M_kb requires i-j=k-b. If the two index pairs differ, exchange them so i<k and j<b. To avoid reusing l for a column index, write the second pair as (k,b), with b>j. The common vertex lies below x_i,y_b, where H(x_i,y_b)<=l+max(i-b,0)<l+i-j: for i>b use the exact cross-distance formula, and for i<=b use x_i<=x_b and the failing pair x_b,y_b. Contradiction.

The counted vertices consist of the two chains, v, binom(t-1,2) interior cells, at least t height-l medians, and l vertices on a root-to-median chain strictly below height l. Total:

    2(t-1)+1+binom(t-1,2)+t+l = binom(t+2,2)+l-1.

## 4. Explicit sharp cyclic triangle

For m=t>=3, H=m+1, take root o, and level-h vertices (h,i) for 1<=h<=H and i in {0,...,H-h} modulo m. Join each level-one vertex to o; for h>=2 join (h,i) to (h-1,i) and (h-1,i+1 mod m). All prescribed neighbors exist by construction. The single top (H,0) is above every vertex. Level sizes are m,m,m-1,...,1, plus the root, so order is binom(m+2,2).

All heights are distances from o. Same-height vertices at levels >=2 have a common lower iff their two-element cyclic predecessor sets intersect, then uniquely. At level one the root is their only lower neighbor. Any two distinct predecessors of an upper have a common lower (the shared cyclic index at the next lower level, or the root). These facts imply P2, and each vertex has at most two predecessors, so K2,3 is excluded: equal-height vertices have at most one common lower and one common upper, while vertices of height difference two can have at most two common neighbors.

At positive level b<=h the ancestors of (h,i) are exactly the cyclic arc i,...,i+h-b. For two vertices (h,i),(k,j) with h>=k, comparability gives a unique median. Otherwise set a=h-k and let delta in {0,...,m-1} be the clockwise displacement j-i. Noncomparability requires a<delta<m. Descend s steps from level k. The arcs have a+s and s steps, respectively; the first meeting occurs at s=min(delta-a,m-delta), provided s<=k-1. If no meeting at positive height, the root is the unique median. Otherwise there is precisely one meeting point unless delta-a=m-delta, when both ends meet simultaneously at indices i,j, giving exactly two medians. In the latter case the distance is a+2s=m by the valley formula. There is no first meeting with more than two points: before this step the arcs are disjoint, and each extends by only one cyclic index.

Bad pairs exist: choose p>=q>=1 with p+q=m, and x=(p+1,0), y=(q+1,p); both vertices occur in the triangle. Their arcs first meet at height one in two points, their distance is m, and the top has height m+1. Hence first failure is exactly m. This realizes the tight bound at l=1 and shows a common-upper upper bound binom(t+2,2) for every t, improving the previous quadratic construction.

The graph is not even injectively graph-embeddable into any hypercube. Translate the image of the root to the empty set. Level-one vertices correspond to distinct bits. Inductively for 2<=h<=m each (h,i) must have bit set given by the cyclic h-element arc starting at i: its two predecessors have the corresponding (h-1)-sets intersecting in the (h-2)-set of their common lower. In a cube their only other common neighbor is the union. At height m the two different vertices have identical full bit sets, a contradiction.

## 5. Equality rigidity at l=1 (no K2,3 restriction)

Equality exhausts the vertices counted in Section 3: root, t atoms, chain vertices, all interior cells, and v. Let A_i be the median set of x_i,y_i. Each A_i has exactly two atoms, A_i and A_(i+1) retain exactly one, and the new atom is absent from every earlier A_j. To see the exact sizes, the union increases by at least |A_(i+1)|-1 at each transition (every new atom other than the shared one lies outside the earlier union: a median below any earlier x_j is below x_i, hence would belong to the shared set). The union has size t, forcing equality at every step.

There are t level-two vertices in order

    x_1, M_(2,1), M_(3,2), ..., M_(t-1,t-2), y_(t-1).

The first has the atoms A_1 below it and the last has A_(t-1). Each intervening M_(i+1,i) has as predecessors the old lost atom and the new gained atom by the propagation proof. There are exactly two predecessors for each, without any K2,3 assumption. Every atom belongs to some A_j. An atom below x_1 is below y_1 (all A_j are below y_j<=y_1), hence belongs to A_1; similarly for y_(t-1). For M_(i+1,i), any atom below it belonging to A_j with j<=i lies below x_i and y_i, hence in A_i; Section 2 proves the only such atom below M is the lost atom. If j>=i+1, the atom lies below x_(i+1),y_(i+1), hence in A_(i+1); the shared atom is not below M, so only the gained atom is possible. This exhausts every atom and proves the precise rank-two lower neighborhoods. The resulting t pairs are the edges of a single simple cycle on t atoms: view A_i as two active positions; each transition replaces one atom by a completely new one, so the transition edges extend two disjoint paths. The first and last pairs connect their initial and terminal points, respectively, forming the cycle (a path may have length zero). No edge is repeated.

For each h>=3, put the level-h vertices in the order starting with x_(h-1), then the cells M_ij with i-j=h-1 in increasing j, then y_(t-h+1); for the top level use just v. Each vertex has the consecutive two lower vertices of the preceding linear order as predecessors. For the chain ends this follows from the chain edges and the relevant cell lying below the endpoint; for v it follows from the two chains. For interior cells M_ij, the two lower cells M_(i-1,j),M_(i,j+1) lie below M_ij by local median monotonicity. Explicitly if x<x' are consecutive and the two pairs with y have respective distances d and d-1 less than t, their medians m,m' have consecutive heights. The pair x,m' has distance <=1+d(x',m') and maximum common-lower height at most h(m), since m'<=y. The distance formula forces that maximum to equal h(m), and a median of x,m' is also a median of x,y, hence equals m by uniqueness. Therefore m<=m'. Apply this to x and symmetrically y. In the interior-cell applications both distances are less than t. At each level the two predecessors are distinct by the counting argument.

In particular consecutive rank-two pairs in the displayed order share an atom, by P2 applied to their common upper. The rank-two pairs form a simple cycle, so this order traverses the cycle (including t=3). For h=3, a third predecessor would need to share a lower with both prescribed predecessors. For t>=4 no third edge of a simple cycle intersects both consecutive edges, so this is impossible. For t=3 there are exactly two level-three vertices with overlapping consecutive pairs: adding a third predecessor to either would give the two level-three vertices two common lower neighbors, contrary to P2. Thus level three has exactly the prescribed adjacencies. Inductively at each higher level the graph of common-lower adjacency on the preceding level is a path, since the preceding vertices have exactly consecutive pairs as lower neighborhoods in a linear order. No third vertex shares a lower with both consecutive vertices of a path. Thus each higher vertex has exactly its two prescribed predecessors, including the top. All edges change height by one, so no additional edge is possible.

This is precisely the cyclic triangle, up to relabeling its cyclic atoms and reflecting the linear orders. Conversely Section 4 attains equality. If the greatest vertex has height t+1, every first failing pair has l>=1 and any common upper must have height at least t+l; therefore l=1 and the tight theorem applies.

## 6. Scope and reproducibility

This is an analytic proof, not a Lean formalization; independent exact BFS diagnostics in [check_cyclic_principal77.py](../sims/check_cyclic_principal77.py) validate t=3..18, all rooted median intersections, no K2,3, full principal interval and tight failing pairs. Section 7 strengthens the excess-height bounds and resolves t<=5. The remaining common-upper question is whether graphs with strictly larger least common upper height can beat this order at t>=6. The unrestricted sharp general order, all r=3 equality cases, and t=3/r=4 companions are not changed.


## 7. Excess common-upper height: stronger bounds and exact distance five

Let v be a least-height common upper of a first failing pair x,y at distance t, put l=median height, p=h(x)-l,q=h(y)-l, and e=h(v)-l-t>=0. As before p,q>=1 and p+q=t. For all graphs, without K2,3 exclusion,

    n >= 4t + 3e + min(p,q) + l - 4.                    (1)

For t>=4 this strengthens to

    n >= 4t + 3e - 1.                                   (2)

The tight theorem in Sections 1--5 remains the stronger bound for e=0 at t>=5. In particular the sharp minimum order for a first failing pair with a common upper is binom(t+2,2) for t=3,4,5, uniquely attained by the cyclic triangle. The same holds for the subclass of principal intervals. No claim is made for t>=6 except the stated bounds.

Proof of (1). The union L of principal ideals below x and y has at least 3t-2+l vertices, by the two-median geodesic and descending-spine count in [sharp-root-locality-agent77.md](sharp-root-locality-agent77.md). This union is isometric: every pair of its vertices has a valley shortest path via a maximum common lower, and all path vertices lie below one of the endpoints. Hence the locality hypothesis and failing pair persist in L.

Choose monotone upper paths from x,y to v, of lengths q+e,p+e. They are disjoint before v by minimality of h(v), and all their vertices above the endpoints lie outside L, since the endpoints are incomparable. Their union adds t+2e-1 vertices.

If min(p,q)+e>=2, the two distinct predecessors of v on these paths have a unique common lower w at height h(v)-2. It is not above x or y: otherwise one of the predecessors would be an earlier common upper. Descend along the path from the taller endpoint (say y). At each step the current w and the preceding chain vertex share an upper, and are distinct because w is not above either endpoint. Their common lower is the next descending w. All these vertices remain outside the upper paths and are not above x,y. Count those at heights h(y)=max(h(x),h(y)) through h(v)-2 inclusive. They also lie outside L: a vertex at height h(y) below x or y must be one of the maximum-height endpoints, which w is not. This supplies min(p,q)+e-1 more distinct vertices. The same count is zero when min(p,q)+e=1. Summing proves (1).

Proof of (2). Since min(p,q),l>=1, the only way to miss (2) is exact equality in (1) with min(p,q)=l=1. Swap x,y to make p=1,q=t-1. Then L attains the sharp two-median lower bound 3t-1, and its rooted equality classification is the two-cap three-column ladder. Write k=t-2. The root is C_0 on the center column; the rows are C_j,A_j,B_j for 0<=j<=k, with row edges C_j--A_j,C_j--B_j and column edges, and caps x joined to A_0,B_0 and y joined to A_k,B_k. Heights are h(C_j)=j,h(A_j)=h(B_j)=j+1,h(x)=2,h(y)=t.

Write X_j for the vertex at height j+2 on the x-to-v upper path, so X_0=x and X_(t+e-1)=v. The upper y-path starts at y at height t. If e=0 the top has height t+1, hence X_k is at height t, a predecessor of v, as is y. These distinct vertices must share a lower at height t-1; it is A_k or B_k since these are the only lower neighbors of y in L. All lower neighbors of y are in L by definition.

If e>=1, equality in (1) leaves exactly one additional off-path vertex W_h at each height h=t,...,h(v)-2 and none at other heights. Descending along either upper path from the common lower of the two top predecessors yields the same W_h by uniqueness of the available off-path vertex at each height. In particular W_t is adjacent below both path vertices at height t+1. As W_t and y share the y-path successor, they have a unique common lower, say A_k after exchanging A,B. W_t cannot also be adjacent to B_k, by P2. Its lower neighbors cannot lie on the upper paths because W_t is not above either endpoint; at height t-1 all remaining vertices belong to L, and only A_k,B_k have this height. Therefore A_k is its sole lower neighbor. Now W_t and X_k share the x-path successor, so X_k must also be adjacent to A_k.

We have thus shown X_k adjacent to A_k in either case. Descend from X_k,A_k: the two lower neighbors X_(j-1),A_j of X_j are distinct, and must share a common lower. Every such lower belongs to L, since it lies below A_j<=y; at the relevant height the only possible choices come from the preceding row or center. Continuing gives a monotone chain of vertices in L from a predecessor of x to A_k. The only possible such chain is the A-column: the predecessor of x is A_0 or B_0, and a monotone path from B_0 cannot reach A_k. Thus X_j is adjacent to A_j for all 0<=j<=k.

We claim X_j must also be adjacent to B_j throughout. It holds at j=0. At a first missing edge j>=1, the nonadjacent pair X_j,B_j has distance three (two length-three paths through X_(j-1),B_(j-1) and through A_j,C_j). The two distinct common lowers B_(j-1),C_j of height j are both rooted medians of this pair. Since t>=4 this violates P3. Hence X_k and y at the same height t have two common lower neighbors A_k,B_k, contradicting P2. They are distinct by the upper-path minimality and endpoint incomparability. This excludes equality in the weaker bound for every e and proves (2).

For t=3 with e>=1, (1) gives n>=13>10. For t=4 with e>=1, (2) gives n>=18>15; for t=5 it gives n>=22>21. Thus at minimum order these three distances all require e=0, and the tight theorem forces l=1 and its unique cyclic triangle. For t>=6 any competitor smaller than the cyclic triangle must have e>=1 and satisfy 4t+3e-1<binom(t+2,2). The excess regime is genuine: the earlier rectangular principal family with k>=2 has first failures at k+3 of median height one and least common upper of height 2k+3, so e=k-1. One cannot assume a tight first failing pair without proof.

For arbitrary multiplicity r>=2, the same upper-path and upper-spine argument supplements the unrestricted lower-ideal bound (r+1)t-r+l from the [multiplicity companion](root-locality-multiplicity-agent77.md), yielding n>=(r+2)t-r+l+3e+min(p,q)-2. For K2,3-free graphs one may instead supplement the stronger lower-ideal count in [three-median-sharp-locality-agent77.md](three-median-sharp-locality-agent77.md). These are lower bounds only, not sharp classifications for all r.


## 8. The non-shallow endpoint regime and the distance-six frontier

When p,q>=2, the descending upper spine in Section 7 can be counted all the way down to the shorter endpoint height, rather than only the taller height. Thus

    n >= 4t + 3e + max(p,q) + l - 4.                    (3)

Indeed choose p<=q and descend from the common lower of the two top predecessors along the x-path to height h(x)-1=l+p-1. The endpoint of this descent is below x, but cannot lie below y because its height is strictly greater than l. Hence no earlier spine vertex is below y either. The spine vertices at heights h(x),...,h(v)-2 also cannot be below x (at h(x) they are distinct from x, and at higher heights it is impossible), or on either upper path. They give q+e-1 new vertices outside L and the upper paths, in place of p+e-1. This establishes (3). The proof works also if p=1 provided the final spine vertex at height l is not a rooted median of x,y.

For p=q>=3, exact equality in (3) is impossible whenever e>=0. In equality, the only available off-path vertices at or above the endpoint height h=l+p are a single spine vertex per height h,...,h(v)-2, and there are no other vertices outside L and the upper paths. The two upper-spine descents along the two paths coincide at each such height. Their vertex W_h is adjacent to both path successors of x,y at height h+1. Consequently W_h has one lower neighbor a also below x and another b also below y, both at height h-1>l. They are distinct, since a common lower of x,y of that height is impossible. The common upper W_h forces a,b to have a common lower of height h-2=l+p-2>l, again contradicting the maximum common-lower height l. Therefore add one to (3) in this balanced regime.

These improvements restrict the next exact common-upper minimum. At t=6 the cyclic triangle has 28 vertices. Any smaller graph with a common upper of a first failing pair must have e=1 by Section 7 and the tight theorem, at most two medians by the unrestricted multiplicity bound, and min(p,q)=1. In fact if min>=2 and max>=4 then (3) gives n>=28; if p=q=3 the strict version of (3) gives n>=28 as well. If min=1, (1) implies l<=3 for a competitor with n<=27. Moreover the descending spine along the shorter endpoint's upper path must terminate at an old median (otherwise the stronger bound (3) applies and already gives n>=29). Thus only the genuinely shallow, excess-one case with exactly two medians, median height 1..3 and order 26 or 27 remains for t=6. Section 9 below excludes every one of these remaining smaller cases.

The same counting improvement replaces min by max in the multiplicity-sensitive upper-spine addition of Section 7 when p,q>=2. All statements here are analytic.


## 9. Resolution of distance six and a stronger general bound

The shallow endpoint case left in Section 8 can be resolved by the following dichotomy. This yields the exact distance-six common-upper minimum **28**, without K2,3 exclusion, and the general lower bound

    n >= min{binom(t+2,2), 4t+floor(t/2)+1}             (t>=5).

Proof. If a tight common upper exists for a first failing pair then Section 3 applies. Otherwise choose a first failing pair with common upper v at minimum possible height for that pair, with excess e>=1. If both endpoints have p,q>=2, (3) and its balanced strict version apply. Since l>=1, max(p,q)>=ceil(t/2), these give n>=4t+floor(t/2)+1: for odd t use (3) directly; for even t>=6 either max>=t/2+1 or p=q=t/2>=3, when the strict version adds one.

Suppose p=1,q=t-1. Let x' be a successor of x on its upper path to v. By bipartite parity and triangle inequalities d(x',y) is either t-1 or t+1.

- If d(x',y)=t-1, Section 2's defect propagation proof applies verbatim: its only use of tightness was to establish exactly this distance. It produces a first failing pair x',y' of distance t, median height l, endpoint excesses 2,t-2. The common upper v still works, although the least common upper of the new pair may have smaller height. If that least upper is tight, Section 3 gives n>=binom(t+2,2); otherwise the non-shallow case just proved gives n>=4t+floor(t/2)+1.
- If d(x',y)=t+1, the maximum common-lower height of x',y is exactly l. Descend the off-upper-path spine along the x-path as in Sections 7--8. Its vertex W at height h(x)=l+1 is adjacent below x'. It cannot be below y, because then x',y would have common lower height l+1. Every earlier spine vertex (higher on this monotone spine) is also not below y. None of the spine vertices at heights h(x),...,h(v)-2 is below x or on either upper path, as before. Thus the full q+e-1 spine count applies even with p=1, proving n>=4t+3e+q+l-4>=5t-1. This is at least 4t+floor(t/2)+1 for t>=5.

This covers every case. At t=6 the lower bound is min{28,28}=28. The cyclic triangle attains 28, so the sharp common-upper and principal-interval minimum is 28. The equality classification for t=6 in the non-tight case is still open; the unique tight equality case remains the cyclic triangle. At t>=7 the new bound leaves a genuine gap to the cyclic upper. No global embedding assumption or K2,3 exclusion was used.
