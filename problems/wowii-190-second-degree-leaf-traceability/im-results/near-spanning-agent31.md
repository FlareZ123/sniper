# One more order boundary and a large-degree near-spanning reduction

Agent31, 2026-12-03. Companion to [rotation-cover](rotation-cover-agent31.md) and [cut-block](cut-block-agent31.md). Partial original result; independent review and scoped priority pending. Use d=d_2>=3, unique exceptional vertex x, s=deg(x)<d, all other vertices high, L<=2d-1.

## Auxiliary bipartite closure

For a balanced bipartite graph with parts of size q, adding a missing cross edge uv with degree sum >=q+1 preserves Hamiltonicity. Indeed a Hamilton cycle using the new edge yields on deletion a spanning alternating path u=x_1,y_1,...,x_q,y_q=v. Among q indices, inclusion-exclusion gives some i with u~y_i and v~x_i in the old graph. Cutting x_i y_i and reconnecting gives a Hamilton cycle avoiding uv. In particular if one part is complete to the other except a single vertex of cross degree >=2, a Hamilton cycle exists (place its two neighbors on its two sides). This elementary proof is included to avoid relying on a variant of the ordinary closure without checking the degree threshold.

## Theorem A: order 2d+3, nonpendant case

Suppose n=2d+3. If s>=2, then G is traceable. More generally, if G is a counterexample at this order, x must be pendant and G-x has a Hamilton path.

Proof. Add a universal h; Fan's circumference theorem gives p(G)>=2d+1 (the augmented graph is 2-connected, and any distance-two pair contains a vertex of augmented degree >=d+1). Assume nontraceable, so p in {2d+1,2d+2}.

First p=2d+1. If x pendant, H=G-x is connected and all but its neighbor have degree >=d in H. Applying Fan after adding a universal vertex to H gives a path of order >=2d+1 in H. Thus take a longest path P avoiding x. If x nonpendant, choose P with both endpoints high: if x is initially endpoint, rotate through a neighbor other than the next path vertex. Such a neighbor is on P and is not the opposite endpoint (else close cycle and extend). For fixed high endpoint b, let R be the rotation orbit, C=N(b); R and C disjoint, |R|>=d, |C|>=d. Since p=2d+1, both have size d and partition P minus b. If x outside P, every orbit endpoint high, and an omitted high vertex has >=d-1>=2 path neighbors; Lemma A of the rotation-cover proof gives L>=2d. Otherwise both omitted vertices z,w high, each has >=d-1 neighbors all in C, hence a common neighbor y in C. For every high r in R, the predecessor set S_r equals R. If r misses y then its predecessor on P_r lies outside R and outside C (rotation at b would make y endpoint), impossible. So b,y dominate all of G except possibly x, and can be extended to a CDS of size <=3=n-2d. Contradiction.

Therefore p=n-1=2d+2. We prove that a longest path omitting a high vertex v is impossible, irrespective of s. Let D=N(v), and A be its successor set on P. The insertion and reversal argument of the rotation-cover proof shows that D contains no endpoints or consecutive vertices, so |D|=d exactly; A is independent of size d and disjoint from D union {v}. Let B={z,w} be the two remaining vertices, with z the first endpoint. Then z misses A union {v}. Every A member has a D neighbor. If every B has a D neighbor, Lemma B of the rotation-cover proof applies (v has eccentricity <=2). Otherwise use the path structure: the d internal D vertices split P into d+1 nonempty non-D runs of total order d+2. Exactly one run has two vertices; the others have one. A B vertex with no D neighbor must be an endpoint of P, at the end of the unique length-two run.

If z has no D neighbor, z has only possible neighbor w, so z=x is pendant, and w has a D neighbor j by the path run structure. Every high a in A has at least d neighbors among D union {w}; thus a missing j is adjacent w. The connected triple {v,j,w} dominates G, contradiction.

Otherwise w has no D neighbor and must be the last endpoint. Since P is longest and nonspanning, z,w nonadjacent (an edge closes a cycle which extends using connectedness). Hence N(z) subset D, N(w) subset A. If w=x, then all A high and each misses at most one D, with misses possible only at the s<d A-neighbors of w. Thus some j in D is complete to A. As z high it is complete to D, so choosing a neighbor a of w gives CDS {v,j,a}.

If w high it is complete to A. Consider the bipartite spanning subgraph with parts X=A union {v,z}, Y=D union {w}, retaining only cross edges. Add a new dummy vertex in Y, adjacent to all X, giving balanced q=d+2. Every high vertex in X now has degree at least d+1: v is complete to D, a high a misses at most one D and sees w, and z if high is complete to D. If z high, every vertex in D has cross degree >=2 because it sees v,z; w has degree d, dummy q. If z=x low, all A high. A D vertex j of cross degree only 1 would see v but no A and not z. Since all A miss at most one D, every other D vertex is complete to A. Choose k in N(z), distinct from j, and any a in A; then {v,k,a} is a CDS, contradiction. Thus again every Y vertex has cross degree >=2. Apply balanced bipartite closure successively to every missing cross edge incident to a high X vertex (degree sum >=d+3=q+1). The resulting graph is complete across the parts except possibly the single low X vertex, which has at least two cross neighbors including the dummy (if z low it has a D neighbor; if a low it has w and a D neighbor). Hence it has a Hamilton cycle; closure implies the original augmented bipartite graph does, and removing the dummy gives a spanning path in G. Contradiction.

We are left with P omitting x, all its vertices high. Fix endpoint b and write R,C,U,t,e,u as in Lemma A: |R|=d+t, |C|=d+e, |U|=u. Here t+e+u=1. Write Z=N(x), subset C union U. For any r in R, the predecessors of Z-vertices missed by r lie in (R minus S_r) union (U minus Z), by the same rotation argument. If s>=2, we get a CDS of size <=3 as follows.

* e=1: t=u=0, any y in Z is in C and adjacent all R; {b,y} dominates.
* t=1: e=u=0, any two distinct y,y' in Z are in C and every r adjacent at least one; {b,y,y'} dominates.
* u=1: t=e=0. Let U={w}. If w in Z, choose y in Z intersect C (exists since s>=2); all R adjacent y since a missed predecessor cannot be in U minus Z. The edge by dominates all except possibly w; add at most one vertex. If Z subset C and w has a Z-neighbor y, choose y and any other y' in Z. Each r misses at most one, and {b,y,y'} dominates also w. Finally if w has no Z-neighbor, each r adjacent every Z vertex (the sole possible missed predecessor w would need be adjacent to it), so edge by dominates all except w; extend with at most one vertex.

All cases contradict L<=2d-1. Thus remaining order-boundary exception must have s=1 and P=G-x Hamilton path. QED.

## Theorem B: large degree, at most seven excess vertices

Suppose n<=2d+7, d>=16, and s>=2. Then p(G)>=n-1 under L<=2d-1. This includes all distant-high-pair cases with these parameters, by the cut-block bounded-order result.

Proof. Suppose p=m<=n-2. Take P with both endpoints high using the endpoint rotation in Theorem A. Put h=n-m>=2. Fan applied after adding a universal vertex gives m>=2d+1, so h<=6. Fix high endpoint b; R contains a high vertex and may contain x. Then |R|=d+t, |C|=d+e, |U|=u=m-1-2d-t-e. If x outside P, all R high, and some high outsider z has >=d-h+1 path-neighbors. Since n<=3d, this is >=m-2d+1, so Lemma A applies.

If x on P, take two distinct high outsiders z,w. Their path-neighbor sets lie in C union U, and each has size >=d-h+1. Let Z be their intersection. Then
    |Z| >= 2(d-h+1) - (m-d-t-1)
         = 3d-n-h+t+3 >= d-10 >= 6.
Also m-2d+1<=6 (indeed m<=2d+5). Hence |Z|>=m-2d+1. Repeat Lemma A with Z replacing the single outsider's neighborhood: choose y0 in Z intersect C, W=Z intersect U, and Y subset Z containing y0 with |Y|-|N(Y) intersect (U minus W)|=t+1. The proof of existence is unchanged since |Z|>=m-2d+1. Every high r in R sees Y; predecessors missed by r avoid C, S_r, and W, because consecutive Z vertices would insert z on a longer path. If e=|C|-d and |W| both zero, D={b} union Y is connected; else D={b,z} union Y is connected. It dominates C, high R, b,z,w and, in the latter case, W (z sees W); the only extra possible missed vertex relative to Lemma A is x if x in R. Enlarge D in the connected graph on P union {z,w} with at most one addition per undominated vertex. The identical count with one extra yields a CDS of size <=m+2-2d, giving >=2d leaves. Contradiction.

Thus p>=n-1. This reduces the large-degree distant-pair regime to one omitted vertex, even if the exceptional x is itself in an endpoint rotation orbit. For s=1 the analogous statement follows for a minimal-order counterexample because G-x satisfies the conjecture's hypothesis (its second degree >=d and L(G-x)<=L(G)), hence would be traceable by minimality. It is not asserted for arbitrary pendant graphs without that minimality assumption.

## Remaining work

At order 2d+3 only the pendant-root case is left; its high-omitted path case is now excluded. At d>=16 and n<=2d+7, nonpendant counterexamples must have a longest path omitting exactly one vertex. If the omitted vertex is x, Lemma A forces s<=n-2d-1 (thus s<=6). If high, the independent-successor structure has |B|<=6 and near-complete adjacency between high A and D; the order-2d+3 argument handles |B|=2, but the general small-B cover/closure still needs proof. These are reductions, not a complete solution.
