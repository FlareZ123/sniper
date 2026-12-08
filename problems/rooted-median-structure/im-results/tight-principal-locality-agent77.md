# Sharp common-upper locality at minimum possible upper height (Agent 77)

Author-level analytic companion, 2026-12-08. Independent review and external priority pending; no original-problem count change.

## Theorem

Let G be a finite connected graph with distinguished root o, with exactly one rooted median for every pair at distance less than t, where t>=3. Suppose a failing pair x,y at distance t has at least two rooted medians of common height l, and has a common upper v at height t+l (the minimum possible height of any common upper). Then

    |V(G)| >= binom(t+2,2) + l - 1.

No K2,3 exclusion is needed for this lower bound. If G is K2,3-free and l=1, equality holds precisely for the cyclic triangular principal interval described below. In particular for K2,3-free graphs with greatest root-order vertex of height t+1 and first failure t, the sharp minimum order is binom(t+2,2), uniquely attained by that rooted graph. All t>=3 occur. The unrestricted common-upper problem when the least common upper height exceeds t+l remains open for t>=5.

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

## 5. Equality rigidity at l=1 in the K2,3-free case

Equality exhausts the vertices counted in Section 3: root, t atoms, chain vertices, all interior cells, and v. Let A_i be the median set of x_i,y_i. Each A_i has exactly two atoms, A_i and A_(i+1) retain exactly one, and the new atom is absent from every earlier A_j. To see the exact sizes, the union increases by at least |A_(i+1)|-1 at each transition (every new atom other than the shared one lies outside the earlier union: a median below any earlier x_j is below x_i, hence would belong to the shared set). The union has size t, forcing equality at every step.

There are t level-two vertices in order

    x_1, M_(2,1), M_(3,2), ..., M_(t-1,t-2), y_(t-1).

The first has the atoms A_1 below it and the last has A_(t-1). Each intervening M_(i+1,i) has as predecessors the old lost atom and the new gained atom by the propagation proof. There are exactly two predecessors for each: K2,3-freeness forbids three common neighbors with the root. The resulting t pairs are the edges of a single simple cycle on t atoms: view A_i as two active positions; each transition replaces one atom by a completely new one, so the transition edges extend two disjoint paths. The first and last pairs connect their initial and terminal points, respectively, forming the cycle (a path may have length zero). No edge is repeated.

For each h>=3, put the level-h vertices in the order starting with x_(h-1), then the cells M_ij with i-j=h-1 in increasing j, then y_(t-h+1); for the top level use just v. Each vertex has the consecutive two lower vertices of the preceding linear order as predecessors. For the chain ends this follows from the chain edges and the relevant cell lying below the endpoint; for v it follows from the two chains. For interior cells M_ij, the two lower cells M_(i-1,j),M_(i,j+1) lie below M_ij by local median monotonicity. Explicitly if x<x' are consecutive and the two pairs with y have respective distances d and d-1 less than t, their medians m,m' have consecutive heights. The pair x,m' has distance <=1+d(x',m') and maximum common-lower height at most h(m), since m'<=y. The distance formula forces that maximum to equal h(m), and a median of x,m' is also a median of x,y, hence equals m by uniqueness. Therefore m<=m'. Apply this to x and symmetrically y. In the interior-cell applications both distances are less than t. At each level the two predecessors are distinct by the counting argument.

In particular consecutive rank-two pairs in the displayed order share an atom, by P2 applied to their common upper. The rank-two pairs form a simple cycle, so this order traverses the cycle (including t=3). For h=3, a third predecessor would need to share a lower with both prescribed predecessors. For t>=4 no third edge of a simple cycle intersects both consecutive edges, so this is impossible. For t=3 there are exactly two level-three vertices with overlapping consecutive pairs: adding a third predecessor to either would give the two level-three vertices two common lower neighbors, contrary to P2. Thus level three has exactly the prescribed adjacencies. Inductively at each higher level the graph of common-lower adjacency on the preceding level is a path, since the preceding vertices have exactly consecutive pairs as lower neighborhoods in a linear order. No third vertex shares a lower with both consecutive vertices of a path. Thus each higher vertex has exactly its two prescribed predecessors, including the top. All edges change height by one, so no additional edge is possible.

This is precisely the cyclic triangle, up to relabeling its cyclic atoms and reflecting the linear orders. Conversely Section 4 attains equality. If the greatest vertex has height t+1, every first failing pair has l>=1 and any common upper must have height at least t+l; therefore l=1 and the tight theorem applies.

## 6. Scope and reproducibility

This is an analytic proof, not a Lean formalization; independent exact BFS diagnostics in [check_cyclic_principal77.py](../sims/check_cyclic_principal77.py) validate t=3..18, all rooted median intersections, no K2,3, full principal interval and tight failing pairs. The remaining common-upper question is whether graphs with strictly larger least common upper height can beat this order at t>=5. No claim is made for that regime. The prior 4t-1 lower bound remains in force there. The unrestricted sharp general order, all r=3 equality cases, and t=3/r=4 companions are not changed.
