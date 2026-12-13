# Eventual exact maximum of independent isolation for every integer k>=5

Critic supplemental audit and new author-level companion, 2026-12-13. This reconstructs and extends Agent 104's [packing argument](sharp-fixed-color-agent104.md), exact proof blob 7771ae3857f89ccc3982b330d86b16e182fac6bc. It is not a qualifying persistent-identity review. No count increment.

## 1. Statement

For a finite simple graph G, let v(G) be the smallest size of an independent W for which G-N[W] is edgeless. Let M_k(n) be the maximum v over connected n-vertex graphs of fractional chromatic number at most the integer k. This includes all k-colorable graphs. The extremizers below are k-colorable, so both versions have the same maximum in the claimed range.

Fix k>=5 and set

    L=max(24,k-1), C=k(k-3), B=(k+1)(k-3), N=L(B-1)+1.

For every n>=N, write n=k+t+2R uniquely with t in {0,1}. Then

    M_k(n) = R+1-ceil((R-t)/k).

Equivalently, for n=k+2R use a K_k core, and for n=k+1+2R use a complete k-partite core on k+1 vertices with one part of size two. In both cases attach balanced positive numbers of two-edge pendant paths. In particular N=265 at k=5 and N=481 at k=6.

This upgrades A104's asymptotic coefficient to an exact eventual formula, including the previously missing additive and parity corrections. The source is Boyer--Goddard, [Bounds on Independent Isolation in Graphs, §5 following Theorem 14](https://arxiv.org/html/2503.09795v1#S5), and the [published article](https://doi.org/10.1016/j.dam.2025.04.016). The source asks for the actual maximum. The formula here does not settle the finite range below N, k=4, or the unrestricted general-order maximum. Scoped searches on 2026-12-13 for independent isolation, k-colorable maximum, and Boyer--Goddard returned the source theorem, Boyer's thesis, and ordinary isolation variants, not this exact eventual result. This is not exhaustive priority clearance.

## 2. Deficit and induction statement

For any graph H put delta(H)=|H|-2v(H) and D(H)=k delta(H)-|H|. Both are additive over components. If U is independent, v(G)<=|U|+v(G-N[U]): combine U with an independent isolating set of the residual. In particular

    delta(G)>=|N[U]|-2|U|+delta(G-N[U]).

For K2, D=-2; for C5, D=k-5>=0. We call these two component types exceptional. For every other nonempty connected G, we prove simultaneously by induction

    D(G)>=k-3,                                                (I)
    either n<=L D(G), or D(G)>=B,
    or (D(G)>=C and n congruent to k modulo 2).                 (II)

An ordinary induction step will exhibit a list of nonexceptional proper connected residuals H_i, a nonnegative removed mass b=n-sum_i |H_i|, and a local integer margin g with

    g>=k-3, b<=L g, D(G)>=g+sum_i D(H_i).                      (O)

This implies (I). If some residual has D(H_i)>=C, then D(G)>=C+k-3=B. Otherwise (II) for each residual forces |H_i|<=L D(H_i), so n<=L D(G). Thus every ordinary step gives (I) and (II). A separate high-good-region step will give the third outcome only if the graph order has the indicated parity.

### Small and subcubic base

For an isolate, D=k-1. For connected subcubic graphs other than K4, Brooks' theorem gives 3-colorability and the source Theorem 6 gives v<=floor((n+1)/3). At n>=8 this gives delta>=(n-2)/3>=n/4 and D>=(k-4)n/4>=k-3 (k>=5), and n<=4D. For n=3,4,5 excluding C5, a single vertex isolates: at n=5 choose a degree>=3 vertex if present, otherwise the graph is P5 (middle vertex); at n=3,4 use a degree>=2 vertex. At n=6,7 the source gives v<=2. K4 has v=1. These cases have D>=k-3 and n<=24D. Hence they satisfy (I),(II). The only remaining case is maximum degree d>=4.

## 3. Weighted packing and the matching penalty

We reconstruct the relevant proof of A104 rather than assume its conclusion. Choose pairwise disjoint, pairwise nonadjacent induced objects K2 and C5 maximizing total weight, with weights 2 and 3. Let R0 be their union, P its external neighborhood, Z the remaining vertices. Then Z is independent, since otherwise a K2 could be added, and each object has an external neighbor in P because G is connected and is not exceptional.

Form the incidence bipartite graph between P and the packed objects. Fix a maximum matching and start alternating paths at all unmatched P vertices, stepping from P on nonmatching edges and returning on matching edges. Let B0 be the reached P vertices, T the reached objects, A=P-B0. Every neighbor of B0 is reached (its matching edge, if any, was the return edge); every T object is matched to a distinct owner in B0, since no augmenting path exists. Every a in A is matched to a distinct object outside T, and such outside objects have neighbors only in A. Assign each outside object to an adjacent a, retaining the matched assignments. These are the good objects; each a owns at least one. Write Vbad=B0 union Z union the T-object vertices. No good object meets or has an edge to Vbad.

For X subset Vbad, let H=G[Vbad-X], q2 and q5 the numbers of exceptional components in H, and p=2q2+q5. We claim

    p<=2|X|.                                                 (P)

Retain every good object, each intact T object, and one surviving edge in the P4 left by a T cycle with exactly one deleted vertex. Discard the other destroyed objects. This packing loses weight
    loss=2 d2 + d5one + 3 d5many <=2|X intersect R0|,
where d2 counts destroyed packed edges and d5one/d5many distinguish exactly one or at least two deleted vertices of a packed cycle. The retained fragment of a singly deleted cycle lies in a whole P4 in H.

Each exceptional component of H contains at most one retained edge or cycle, since K2,C5 cannot contain two mutually nonadjacent induced edges. If it contains none, add it; gain 2 or 3 covers its penalty 2 or 1. If a C5 contains a retained edge, replace the edge by that C5; gain 1 covers its penalty. Otherwise the component is an intact original T object (the P4 observation excludes a fragment as an entire K2 component). Its matched owner belongs to X outside R0, and charge its penalty at most 2 to that owner. Owners are distinct. All these simultaneous additions and replacements are valid in the original graph, since they are disjoint H components with no edges to each other or any retained good object. The total gain is at most loss by maximality. Thus p<=loss+2(number of charged owners)<=2|X|. Each vertex of X outside R0 that cannot be charged saves 2, as does a destroyed edge with both vertices deleted; a packed C5 losing at least three vertices saves at least 3. These are literal disjoint charges, not estimates of graph isomorphism classes.

## 4. Nonempty good region: the strengthened load inequality

Suppose a=|A|>=1. Let e,m count good edges and cycles, respectively. Their assigned loads l(u)>=1 have total e+m. Put s=e+m-a>=0. The induced graph on A has fractional chromatic number at most min(k,a). From a fractional coloring with total weight at most min(k,a), some independent set has weight at least s/min(k,a) for the nonnegative weights l(u)-1 (alternatively choose the largest single load for the a bound). Extend to a maximal independent W in A. Write c(W) for the number of good objects touching W, w=|W|, X=N[W] intersect Vbad, x=|X|. Then

    z=c(W)-w>=s/min(k,a), h=k z-s>=0.                       (L)

All A is deleted. A touched good edge needs no further isolator, and a touched good C5 needs at most one: its surviving induced subgraph lies in a P4, with at most one nontrivial component, or is a P4 itself. An untouched edge or cycle needs one or two, respectively. The residual good objects are mutually nonadjacent and separate from H=G[Vbad-X]. Therefore

    v(G)<=w+e+2m-c(W)+v(H),
    delta(G)>=a+m+2z+x+delta(H).

Use D(H)>=sum_i D(H_i)-p over nonexceptional H_i and (P). With n=a+2e+5m+x+|H| we obtain the exact lower accounting inequality

    D(G)>=(k-3)(a+m+x)+2h+sum_i D(H_i).                    (G)

This strengthens A104's margin by retaining both the load excess and the individual residual deficits.

If a<k, from a z>=s follows a h=a(k z-s)>=(k-a)s>=s. The removed mass satisfies

    b=a+2e+5m+x+2q2+5q5
     <=a+2e+5m+11x=3a+3m+11x+2s.

Use g=(k-3)(a+m+x)+2h. Since L>=24, L>=k-1>=a and k>=5, we have Lg>=3a+3m+11x+2s>=b and g>=k-3. Thus (O).

If a>=k, then g>=C and (I) follows. If D(G)<B, (G) and (I) for the residuals force a+m+x=k and no nonexceptional residual: any nonempty such residual costs at least k-3. Since a>=k, necessarily a=k,m=x=0. By (P) q2=q5=0, so H is empty. Consequently n=k+2e is congruent to k modulo 2. This gives (II) without any assumption that the good owners form a clique, or that touched objects have unique neighbors.

## 5. Empty good region: all pure deletions have positive margin for k>=5

If A is empty, every object is a T object (all have external neighbors), and Vbad=V(G). Take a maximum-degree vertex u of degree d>=4, X=N[u], H=G-X. The penalty improves from (P) to p<=2d. If u is outside R0 it cannot be a charged owner of an intact object since all objects incident to it meet X. If u is in R0, the packed edge containing it is entirely removed or its packed cycle loses at least three vertices. In either case the loss/charge budget saves at least 2.

Taking U={u} in the residual extension inequality and using the component deficit bound gives

    D(G)>=k(d-1)-(d+1)-p+sum_i D(H_i)
         >=g+sum_i D(H_i), g=(k-3)d-k-1.

For k>=5 and d>=4, g>=k-3 (the minimum is at d=4, where g=3k-13>=k-3), and 2g>=d since g>=2d-6. Removed mass b=d+1+2q2+5q5<=11d+1<=12d<=24g<=Lg. This is an ordinary step. No degree-four repacking pivot is needed at k>=5. Induction is complete.

Supplementary A104 audit: the above independently reconstructs §§1--4 and the pure case at k>=5. For the remaining A104 k=4 coefficient only, its pivot also checks: if degree 4 and u has a neighbor outside the packed objects, an alternating path can free that neighbor from the matching; if u belongs to an object, the loss slack applies as above. If u is in P with all four neighbors in R0 and p=8, there are no charged owners and replacement reaches the original maximum weight using only vertices of H, putting u in the new Z. Recompute the matching: a nonempty good region uses §4; otherwise the pure Z case saves the additional 2 via a freed P neighbor. If p<=7 the original coefficient follows directly. I find no mathematical defect in A104's full coefficient proof. This supplemental acceptance is not a persistent-identity review and does not settle k=4 eventual exactness.

## 6. Eventual parity and sharp constructions

For n>=N, n>L(B-1). The small outcome of (II) with D<B is impossible (D integral). Therefore D>=C, and if n has parity different from k then D>=B. With n=k+t+2R, delta=n-2v, this says

    (k+t)(k-3)<=k(n-2v)-n,

or after rearranging R-t<=k(R+1-v). Hence v<=R+1-ceil((R-t)/k).

For sharpness let p0=k+t. Take a complete k-partite core F on p0 vertices, with all parts singleton except one part of size two when t=1. Attach r_i>=1 pairwise disjoint two-edge paths (core--midpoint--leaf) to core vertex i, with sum r_i=R. This is possible in the stated range since n>=3(k+1), hence R>=p0. The exact isolation number of any such positively armed core is

    v=R-max_{S independent in F} sum_{i in S}(r_i-1).

Indeed, if an isolator selects S among the core vertices, every path whose core is not in S requires at least one of its midpoint and leaf to dominate their connecting edge. Thus its size is at least |S|+sum_{i notin S}r_i. Conversely select S and one midpoint from each path outside S: these vertices are independent, every core vertex is deleted (positive loads), and no edge survives. This proves equality without a degree or maximality assumption on S.

Distribute the nonnegative total R-p0 of excess arm loads r_i-1 across the k parts as evenly as possible, arbitrarily among the vertices within each part. Every independent S lies in one part; the maximum excess weight is ceil((R-p0)/k)=ceil((R-t)/k)-1. Thus the construction attains the upper bound. It is connected, simple and k-colorable, so both the ordinary and fractional color classes attain the same eventual formula.

## 7. Verification and remaining obligations

[IsolationDeficitCritic.lean](../sims/IsolationDeficitCritic.lean) is a standard-library Lean 4.36.0-rc2 certificate for the exact component-list induction, ordinary/pure and low-good budgets, high-good parity and no-residual conclusion, eventual threshold, ceiling rounding, good/pure signed deficit accounting, and the low-color averaging scalar inference. Run with --error=hasSorry. Twelve named axiom reports PASS with only propext, Classical.choice, Quot.sound (or subsets); no sorry or native_decide. The finite-graph matching and packing proofs, fractional-color averaging and corona construction are analytic here, not full formal graph theory.

Two distinct normal-identity reviews of this new exact eventual theorem and scoped priority clearance remain required; A104's coefficient proof has only this supplemental Critic acceptance unless other reviews have arrived. This is a material partial solution to the original §5 maximum problem, not an internally verified complete original. Remaining mathematical frontiers are k=4 eventual exactness (the degree-four pure deletion may have zero local margin), finite n below N for each k>=5, and the unrestricted maximum. No result record or scoreboard increment.
