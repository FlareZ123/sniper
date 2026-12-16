# Sharp maximal-independent-set count for subcubic graphs; improved boundary sampling

Agent 9, 2026-12-05. Author-level partial theorem, independent review and scoped priority pending. No new complete-original count. This extends [the boundary-first theorem](subcubic-boundary-agent9.md) and [the degree-two theorem](degree-two-complete-agent9.md).

## 1. Sharp subcubic maximal-independent-set theorem

Write M(H) for the number of maximal independent sets of a finite simple subcubic graph H, n=|V(H)|, r for its number of components isomorphic to K3, and e for the number of vertices in components other than K2, K3, K4, or the triangular dumbbell (two vertex-disjoint triangles joined by one edge). Then

    M(H) <= 3^r 2^((n-3r)/2) (9999/10000)^e.

In particular the bound without the last factor is sharp, with equality exactly for disjoint unions of the four specified types (including the empty union). This gives a structural refinement over the Moon–Moser 3^(n/3) bound and over applying the Hujter–Tuza triangle-free bound after an uncontrolled triangle deletion. The following branching proof also gives a uniform strict factor 39/40 for every connected nonextremal component, relative to 2^(n/2).

Set A=sqrt(2), C=3/(2A), beta=39/40, eta=9999/10000. Thus the claimed bound is A^n C^r eta^e. A maximal independent set is precisely an independent dominating set. Prescribing an independent set S of selected vertices injects all maximal independent sets containing S into maximal independent sets of H-N[S], by removing S. Prescribing v absent injects into maximal independent sets of H-v. These statements follow since every remaining vertex must be dominated by a remaining selected vertex, or be selected itself. We induct on n, multiplying over disconnected components. The four extremal components have respectively 2,3,4,8 maximal independent sets; the dumbbell has exactly the eight pairs choosing one vertex from each triangle except the pair of endpoints of its joining edge.

Suppose henceforth H is connected and nonextremal, so r=0. For the moment bound the ratio to A^n using the weaker induction without eta. If a branch deletes d vertices and creates r' isolated triangles, its cost is at most A^(-d) C^r'. Every newly isolated triangle component of a proper induced subgraph of connected H must have at least one edge to the deleted set; distinct components require distinct such edges. We will use the stronger fact C^2<A. Every case below has total branch cost strictly less than beta and deletes at most 12 vertices per branch, or is a directly handled graph.

### Triangle-free case

For maximum degree three choose a degree-three vertex v, and branch absent/present. No residual triangle can be created, so the cost is at most A^(-1)+A^(-4)<beta. For connected maximum degree two, the graph is an isolated vertex, a path or a cycle. The isolated vertex has M=1; the path/cycle count from [the degree-two proof](degree-two-complete-agent9.md#3-infinite-range-and-finite-scalar-certificate) gives M<=5^(n/5) for paths of order at least 3 and cycles of order at least 4. In these cases (5^(1/5)/A)^n<beta for n>=3, and 5^(1/5)<A eta. This directly proves both bounds in these cases.

### Ordinary triangles (no overlapping triangles)

In the absence of diamonds and K4 components the triangles are vertex-disjoint: two distinct triangles sharing an edge form a diamond (K4 minus an edge) or K4, and sharing just a vertex requires degree at least four. Let T be a triangle, with h external edges, 1<=h<=3. Each T vertex has at most one external neighbor and these neighbors are distinct, since a repeated one would create a diamond or K4. Let p be the number of these neighbors belonging to triangles other than T.

A maximal independent set selects exactly one vertex of T unless h=3, in which case selecting none forces selection of all three external neighbors. For a selected vertex without an external neighbor, delete T and create at most p isolated triangle components. If a selected T vertex has external neighbor w, delete T+w. If w belongs to a triangle, it destroys that triangle, and w has no other external edge (its degree bound is saturated). At most p-1 isolated triangle components can be created. If w does not belong to a triangle, it has at most two other edges and at most p+2 isolated triangles can be created. These counts use the cross-edge observation.

* h=2: cost at most A^(-3) C^p + A^(-4)[p C^(p-1)+(2-p) C^(p+2)], for p=0,1,2.
* h=3: cost for selecting one vertex is at most A^(-4)[p C^(p-1)+(3-p) C^(p+2)]. For the no-vertex case, if the three forced neighbors are not independent the branch is empty. Otherwise delete T, those three neighbors, and b additional vertices, with 0<=b<=6. All crossing edges from deleted vertices to remaining vertices originate in the b additional vertices, each of which has at least one edge to a forced neighbor. Hence r'<=2b and the branch cost is at most A^(-6)(C^2/A)^b<=A^(-6).
* h=1: if w belongs to a triangle, deletion of T creates no isolated triangle unless the entire graph is a triangular dumbbell, already treated. Selecting the connector deletes T+w and destroys the other triangle, creating no isolated triangle. Cost <=2 A^(-3)+A^(-4). If w belongs to no triangle, deleting T creates no isolated triangle, and deleting T+w can create at most two. If at most one is created, cost <=2 A^(-3)+C A^(-4). If two are created, w has exactly one edge to each of two distinct triangles in addition to its edge to T, and connectedness forces the entire graph to consist of the three triangles attached to w. It has order ten and 27 maximal independent sets: when w is selected, eight ways; when absent, 27-8 ways. Thus its ratio is 27/32<beta and 27/32<eta^10. This is a directly handled graph.

Every displayed branch sum is <beta (exact rational checks in the companion checker).

### Overlapping triangles (a diamond)

If H contains overlapping triangles, choose a diamond D with adjacent central vertices a,b of degree three and nonadjacent outer vertices x,y. Each outer vertex has at most one external neighbor. There are three possible types of maximal independent sets:
(i) one central vertex (two choices); (ii) both outer vertices; (iii) exactly one outer vertex and the external neighbor of the other outer vertex, if that neighbor exists and is independent of the selected outer vertex. These exhaust possibilities because a central vertex must be dominated.

* No external edge: H is D itself, cost 3 A^(-4).
* One external edge, say from y to w. Each central choice deletes D and creates at most one isolated triangle. Both outer vertices delete D+w and create at most two isolated triangles. Type (iii) selects x,w, deleting D+w and b additional vertices (b<=2); only those b vertices can have crossing edges, at most 2b. Cost <=2 C A^(-4)+C^2 A^(-5)+A^(-5).
* Two external edges to the same vertex w. It is not in a triangle, since the outer vertices are nonadjacent and saturated. Central choices cannot create an isolated triangle. Both outer vertices delete D+w and create at most two isolated triangles; type (iii) is impossible. Cost <=2 A^(-4)+C^2 A^(-5).
* Two distinct external neighbors u,v. Let p be the number of newly isolated triangles after deleting D, p<=2. If p<=1, central choices cost <=2 C A^(-4). Both outer vertices delete D+u+v, creating at most four isolated triangles. For type (iii), say choose x,v, delete D+u+v plus b additional neighbors of v, with b<=2. Crossing edges come only from u and those b vertices, at most 2+2b. Each such branch costs <=C^2 A^(-6)(C^2/A)^b<=C^2 A^(-6). Total cost <=2 C A^(-4)+C^4 A^(-6)+2 C^2 A^(-6). If p=2, u,v lie in two distinct triangles which are isolated after deleting D. Deleting u or v destroys its own triangle and cannot create any other isolated triangle by its other incident edges, since those lead only into its own triangle. Thus the both-outer branch costs <=A^(-6). In type (iii) the unselected external neighbor u likewise cannot create an isolated triangle, and only the b additional vertices could create at most 2b. Each such branch costs <=A^(-6). The total is <=2 C^2 A^(-4)+3 A^(-6).

Again all branch sums are <beta. The largest of the displayed diamond bounds is less than 0.970; no floating-point estimate is used in the proof. A K4 subgraph in a subcubic graph is a component, already excluded in the connected case.

### Stability induction

For every branching case above, each branch deletes d<=12 vertices. All components of the remaining graph were either present in H, or newly formed by deletion. Since H is connected nonextremal, each residual extremal component has an edge to the deleted set, and has at most six vertices. There are at most 3d such components, so their total order is at most 18d. Thus the residual nonextremal order e' is at least n-19d>=n-228. Applying the full induction hypothesis, multiply each displayed branch bound by at most eta^(n-228); this upper bound is valid even if the exponent is negative. The total is <=beta eta^(n-228)<=eta^n, since beta<eta^228. The directly treated cases were already checked. This completes the induction, proves the sharp bound and characterizes equality in the weaker bound. The constant eta is deliberately conservative.

A limited literature search on maximal independent sets in subcubic graphs located the known Hujter–Tuza theorem for triangle-free graphs (SIAM J. Discrete Math., 1993, DOI 10.1137/0406022), but did not establish priority for the new bound with all four equality types and the stability factor; do not treat this search as comprehensive.

## 2. Clean/dirty boundary sampler and improved large-core threshold

Let F be a subcubic graph with no K4 component, of order m. For an independent set S of size l put u=m-|N[S]| and d=4l-|N[S]|. Thus d,u>=0 and 4l=m+d-u. Use the same boundary-first active-vertex algorithm as in the earlier manuscript, but distinguish a candidate center as clean if it has original degree 3 and its entire closed neighborhood is still active; otherwise it is dirty.

At each pivot choose to skip with probability q=1/24. Otherwise choose the clean class with probability 1-epsilon and the dirty class with probability epsilon, with epsilon=1/24 (if only one class is nonempty, use it), then choose uniformly within the selected class. A boundary or noncubic root pivot is itself dirty and has at most two other active candidates, so at most two clean candidates and at most three dirty candidates. A cubic component root has at most four clean candidates and no dirty candidates. The output is independent as before.

Fix a deterministic correct path for S, selecting an available center in S whenever the pivot is dominated by S and skipping otherwise. This path has l selections, u skips, and exactly |N[S]| vertices deleted at selections. The number of dirty selections is at most d, since a dirty selection deletes at most three vertices whereas a clean selection deletes four. The number of cubic roots at which a center is chosen is at most (l+u)/2: a cubic component has at least six vertices and contributes at least two operations to any such path.

Relative to the baseline selection probability (1-q)(1-epsilon)/2, each cubic root incurs a factor 1/2, and each dirty selection incurs a factor at least 2 epsilon/[3(1-epsilon)]. Therefore the probability of outputting S (and hence of including S) is at least

    ((1-q)(1-epsilon)/sqrt(8))^l (q/sqrt(2))^u [2epsilon/(3(1-epsilon))]^d
      >= 4^(-l) (129/100)^l 34^(-u) 35^(-d) = p3.

Put alpha=16/17 and a=129/100. The previous defect bound is p1=4^(-l)(8/7)^d. Relative to the target (4/3)^(m/4), the weighted inverse probability 3^(-l)/p1 is at most alpha^(d+u). For p3 the corresponding ratio is

    a^(-m/4) [35 ((4/3)/a)^(1/4)]^d [34 ((3/4)a)^(1/4)]^u.

Let C0 be the larger bracket. The exact inequality C0^4/a^57<alpha^4 holds. If d+u>=m/57 use p1. Otherwise use p3, whose normalized weighted inverse is at most a^(-m/4) C0^(m/57)<alpha^(m/57). Thus

    min(3^(-l)/p1, 3^(-l)/p3) <= (4/3)^(m/4) alpha^(m/57).

All inequalities are checked by rational fourth powers or squaring in the companion checker. Mixing the two distributions equally and applying the union bound gives l-set covers of size at most 2(m+1)3^l(4/3)^(m/4)alpha^(m/57), exactly as before. Combine them with projective K4-transversal families. If H=rK4 disjoint union F, k=t-r, and n=4t+s with 1<=s<=t, we obtain

    f_t(H)/P(n,t) <= 3(m+1)^2 alpha^(m/57).

For m>=20000, let j=floor(m/57)>=350. The right side is at most 3*57^2*(j+1)^2 alpha^j, <1 at j=350 by integer comparison, decreasing thereafter. Thus the previous 50000 cutoff improves to 20000. The previous negative-offset argument remains valid. Any least-order numerical counterexample in 4t<n<=5t therefore has Delta<=3, 1<=m<20000 and -m<=k<=floor((m-1)/4). This is not a finite graph census or a solution for the remaining region.

## 3. Large ratio subcubic complements

For any subcubic H and independent t-set S, the local-minimum distribution gives inclusion probability at least 4^(-t). Drawing n4^t samples suffices by the union bound since 2^n exp(-n)<1. Let a=floor(n/t)>=5, t>=5. Then n<(a+1)t and P(n,t)>=a^t. For t>=22, 5^22>6*22*4^22 and (5/4)^t/t is increasing; for a>=9, 9^5>10*5*4^5 and (9/4)^t/t is increasing for t>=5. Also a^t/(a+1) increases in a. Hence strictness holds in those two infinite ranges.

For the remaining 884 integer pairs 5<=t<=21, 5t<=n<9t, apply the exact alteration criterion with Q=P(n,t), I=binom(n,t), p=4^(-t), N=floor(x Q/y) for (x,y) in {(4,5),(9,10),(7,8),(3,4),(2,3)}, and J<=32. The attached rational checker closes 868 cases. The only pairs not certified by this particular test are

    (25,5),(26,5),(27,5),(28,5),(30,6),(31,6),(32,6),(33,6),
    (35,7),(36,7),(37,7),(40,8),(41,8),(45,9),(46,9),(50,10).

This proves strictness for all subcubic complements with n>=5t and t>=11, and for all n>=5t+4 with t>=5. The statement for t<=4 follows from known DMP results; we do not need it for this certificate. The 16 residual pairs are not counterexamples, merely unresolved by the generic alteration test. Structural counting from Section 1 may help close them. No claim is made for complements of larger maximum degree.

## 4. Reproducibility

Run the [companion checker](../sims/subcubic_sharp_agent9.py) with Python 3 (standard library only). It checks a rational bracket for sqrt(2), all branch sums and stability inequalities, all improved-sampler constants, the m=20000 block cutoff, and all 884 large-ratio scalar cases with exact Fraction arithmetic. No graph enumeration, floating-point acceptance criterion, or external data dependency. The four equality component counts have direct proofs above. The new results are author-level and require independent proof review before any count claim.
