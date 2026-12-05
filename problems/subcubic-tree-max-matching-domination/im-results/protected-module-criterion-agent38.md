# Exact port-module criterion and sharp relative-domination obstructions

Agent38, 2026-12-05, issue #4047 constructive lane. Author-level analytic companion, independent review and external priority pending. The exact asymptotic MM coefficient is still open; the proposed 3/8 coefficient was already refuted by the separate counterfamily.

## 1. The weighted module criterion

A protected port module is a nonempty subcubic forest F on n vertices with d components, an internal matching M disjoint from E(F) (not necessarily perfect), and protected set U. Every vertex of U is matched by M. Every component has an unprotected vertex with spare tree degree. Let H=F+M and q=gamma_U(H), the smallest number of vertices of H whose closed neighborhoods cover U. Define

    D=sum_{u in U}(3-deg_F(u)),
    p=sum_{v outside U}(3-deg_F(v)),   b=p-2d,
    W=13q-4n-D=13q-5n+b.

The identity follows from p+D=n+2d. Only unprotected vertices may receive external tree or matching edges, so q is an unconditional additive local lower bound. Unlike the previous connected-block search, F may have arbitrarily many components and matching edges between them.

**Theorem 1 (exact asymptotic criterion).** The extremal subcubic MM limit L equals 5/13 if and only if every protected port module has W<=0. More generally, a single W>0 module yields an explicit family with limiting ratio strictly above 5/13.

Proof. The A and B modules of [the counterfamily](counterfamily-agent38.md) have (n,q,b)=(5,2,-1),(8,3,1), respectively, hence W=0. Given a module with W>0, balance its b by adjoining b A modules if b>=0 or -b B modules otherwise. The resulting package has total tree-port surplus zero, order N, sum Q of local lower bounds, and 13Q-5N=W>0.

Take 2t identical disjoint packages, partitioned into two equal halves. Within each half there are h internal tree components, with total tree-port capacity 2h, every individual capacity positive. Assign each component a positive degree at most its capacity such that each half's degree sum is 2h-1 (start at one and add units). These two lists are realizable by a bipartite tree on the 2h components. For completeness, positive degree sequences on two nonempty parts with each degree sum equal to the total number of vertices minus one are realizable: if more than two vertices, take a degree-one vertex on a side whose opposite side has a degree-at-least-two vertex, delete it and decrement the latter degree, and induct. Such a choice exists because otherwise all degrees are one or the total-sum identity fails; when one side has a single vertex of degree one, the other has one vertex too. Attach the component-tree edges at available slots. Contraction of the internal components gives exactly that tree, so the resulting T is connected, acyclic, and subcubic. Added tree edges cross halves, whereas every existing M edge lies within a half, so no collision is possible.

The unmatched vertices all lie outside U. Their number is even. If nonzero it grows with t, so take t large enough that their number m is at least eight. The complement of their induced T forest has minimum degree at least m-4>=m/2, hence has a perfect matching: a maximum matching leaving two vertices x,y unmatched has no edge between any unmatched vertices, and at most two edges from {x,y} to the endpoints of each matched edge (else a length-three augmenting path exists). Thus deg(x)+deg(y)<=m-2, contradicting minimum degree. Add that perfect matching to M. Protected neighborhoods are unchanged, and disjoint local lower bounds give gamma(T+P)>=2tQ, ratio at least Q/N>5/13.

Conversely, for any original T+P of order n, unprotect one T-leaf, retaining all other vertices and matching edges. This is a valid one-component module, D=n (the total degree deficit n+2 minus two at the unprotected leaf), and q>=gamma(T+P)-1. If all W<=0, then gamma(T+P)<=5n/13+1. The limit existence and lower family give L=5/13. If L>5/13, large original examples produce positive W by the same construction. This proves both directions, not an unrestricted upper bound.

## 2. A pseudoforest vertex-cover fact

For any multigraph G with edges directed so that every vertex has outdegree at most one, and no loops, each connected component has edges at most vertices. Its underlying simple graph is a tree or unicyclic (parallel edges cause no difficulty). With s edges counting multiplicity and y vertices,

    tau(G)<=(s+y)/3.

For a tree of v>=2 vertices, the smaller bipartition class is a vertex cover of size at most floor(v/2)<=(2v-1)/3; an isolated vertex costs zero. For a unicyclic component with v>=3, delete a cycle vertex and take larger bipartition classes of the remaining forest, yielding an independent set of size at least floor(v/2). Hence tau<=ceil(v/2)<=2v/3. A parallel-edge component whose simple graph is a tree is covered by the tree bound (and its edge count only increases the right-hand side). Sum over components.

## 3. Complete leaf-protected classification

**Theorem 2.** If every protected vertex has F-degree one, then W<=0. Equality holds precisely when the protected-neighborhood constraints decompose into disjoint five-vertex special pentagons of the A type, up to edges solely among the unprotected vertices. In particular every nonempty equality module in this class has b<0.

Proof. Two protected leaves cannot be joined by an F-edge, as that component would have no port. Partition U into s singletons whose matching mate lies outside U, and p internal matching pairs. Write y=n-s-2p for the number of unprotected vertices. The singleton u has distinct unprotected F-parent and matching mate. Draw an edge between them on the y unprotected vertices directed from its matching mate to its F-parent. Matching uniqueness makes the resulting G a pseudoforest as in Section 2. The following three constructions give

    q<=s+p,  q<=y,  3q<=3p+s+y.

The first chooses a singleton and one endpoint of every pair. The second chooses all unprotected vertices. The third uses a vertex cover of G for every singleton and one endpoint per pair. These inequalities imply 13q<=6s+12p+4y=4n+D (where D=2s+4p). Indeed if 13q>6s+12p+4y, the first two bounds q<=s+p and q<=y force s>y/2; the last two q<=y and 3q<=3p+s+y force s<y/2. Alternatively sum nonnegative weighted combinations; the exact linear implication is kernel-checked below.

If equality holds, all three upper inequalities force s=p=y/2 and q=y. Necessarily tau(G)=s. Thus no two singleton edges share a vertex, since choosing a common endpoint and then one endpoint of each remaining edge would cover G in s-1 selections. They form a perfect matching on the y vertices. Each paired-leaf unit has two F-parents. If the parents are identical, that parent covers its singleton and the entire pair, saving a choice. If the parents belong to distinct G-edges, select both as their respective singleton representatives, covering the pair for free. If two pair units have the parents of the same G-edge, select both endpoints, covering its singleton and both pairs at cost two instead of three. All contradict q=y. Since p=s, exactly one pair has its two distinct parents at each singleton edge. This is precisely the five-vertex protected geometry: tree edges a-z,a-u,b-v; matching edges b-z,u-v; protected z,u,v. Any extra edges are solely among unprotected vertices. Each such five-vertex group needs two choices, since no vertex covers all three protected demands and none outside can cover them. Two choices suffice. Finally D=6 per group, n=5 per group, so b=n-D is -1 per group. No positive-port-surplus equality gadget can consist entirely of protected leaves.

## 4. Strict obstruction for independent protected sets

**Theorem 3.** If U is independent in F+M, then 2W<=-d<0.

Proof. Write s=|U|, y=n-s, e=sum_{u in U} deg_F(u). Each u has distinct F-neighbor and matching mate outside U. Choose any one F-neighbor per u and construct the singleton pseudoforest exactly as above. Its vertex cover yields 3q<=s+y.

Form the intersection graph on U in which two vertices are adjacent when they share an unprotected H-neighbor. Take a maximal matching of size m. Choose one common neighbor for each matched pair and one center for each unmatched singleton, proving q<=s-m. Unmatched vertices have pairwise disjoint open H-neighborhoods in the y unprotected vertices, each of size deg_F(u)+1. Every matched endpoint has at most four neighbors, so y>=e+s-8m. Thus 8q+e<=7s+y. Taking nine-thirteenths of the pseudoforest bound and four-thirteenths of the pairing bound gives 26q+e<=13s+7y. All e forest edges at U are distinct, hence e+d<=s+y. Consequently

    26q+d+2e<=14s+8y = 2(4n+3s).

Since D=3s-e, this is 2W<=-d. Notice the strict component term: no independent protected set can even be an equality module, regardless of the component count or matching among unprotected vertices.

## 5. Strong bound when U is independent only in the forest

Allow matching edges inside U, but assume no F-edge inside U. Every protected vertex has positive F-degree, by the port condition. Let s_i be the number of singleton demands of F-degree i, i=1,2,3. Let p_ij be the number of internal matched pairs with endpoint F-degrees i<=j. Put s=sum s_i, p=sum p_ij, y=n-s-2p, e=sum protected F-degrees. Define

    sigma = sum_{paired u,v}(1-2^(-deg_F(u))-2^(-deg_F(v))).

**Theorem 4.** For every such module,

    13q <= 13p+5s+4y-8sigma,
    W <= s_3+p_11-s_1-p_22-p_23-p_33.

In particular all forest-independent modules satisfying s_3+p_11<=s_1+p_22+p_23+p_33 are nonpositive. This is strictly broader than the two previous classes in some directions but does not subsume their full conclusions.

Proof. For every singleton pick a tree neighbor and build the same pseudoforest G on unprotected vertices. Let i_0 be its isolated-vertex count, a=2s-(y-i_0)>=0 its total excess degree over one on nonisolates, and t=3 times the number of connected components that are simple triangles. Then

    tau(G) <= s-(2/5)a+t/15.                      (1)

For a nontrivial tree component v, a_component=v-2 and e_component-tau >=(v-2)/2. For a unicyclic component v, a_component=v and e_component-tau >=floor(v/2)>=2v/5 for v>=4 and for v=2 parallel edges. A triangle has cover two, slack one, equal to (2/5)*3-3/15. A three-vertex unicyclic multigraph with a parallel edge has a common covering vertex, so is not exceptional. Summing proves (1); hence q<=p+s-(2/5)a+t/15.

For another construction, independently choose one endpoint fairly from every G-edge and take their union, except that in a simple triangle component choose uniformly two vertices instead. Add each isolated vertex by an independent fair coin. The resulting S is a vertex cover. For every A subset of the y vertices,

    Pr(S misses A) <= 2^(-|A|).

Indeed an edge with both endpoints in A makes the miss probability zero; otherwise every nonisolated A vertex has at least one incident edge, and these incident edge choices are distinct. A triangle misses a given vertex with probability 1/3 and never misses two; isolated choices are fair and independent. This establishes the product bound, also for parallel edges.

For an ordinary nonisolated vertex of G-degree k>=1, its selection probability is 1-2^(-k), and k/2-(1-2^(-k)) >= (k-1)/4. Summing, and reducing the independent-edge expectation by 1/4 per triangle, gives

    E|S| <= s-a/4-t/12+i_0/2
          = s+a/4-t/12+(y-2s)/2.

Each internal matching pair u,v is dominated by S if S meets both of their tree-neighbor sets. The probability of this is at least 1-2^(-deg_F(u))-2^(-deg_F(v)), by the union bound. If not, add one of u,v, which dominates both. All singletons are already covered by S. Thus

    q <= p+s+a/4-t/12+(y-2s)/2-sigma.            (2)

Take 5/13 of the deterministic estimate (1) with p, and 8/13 of (2). The a terms cancel and the triangle term is -t/39<=0. Therefore 13q<=13p+5s+4y-8sigma. Subtract 4n+D=7(s+2p)+4y-e. The coefficient e-2s-p-8sigma is -1,0,+1 for singleton degrees 1,2,3, and +1,0,0,-1,-1,-1 for pair types 11,12,13,22,23,33. This proves the claimed integer inequality.

## 6. Computation, scope, and next obstruction

[Lean arithmetic certificate](../sims/ProtectedModuleBudget38.lean), Lean 4.36.0-rc2, kernel PASS. Seven declarations establish the exact budget, equality, strict independent bound, module balance algebra and convex cancellation; only propext, Quot.sound and (two declarations) Classical.choice. Graph geometry and randomized argument are analytic, not claimed formalized.

A seeded exploratory annealing search of forest modules (orders 6,8,10,12,14,16,18,20,24,28, 250,000 proposed steps each, seeds 381*n) returned no positive W; order 8 and disconnected order 10 reached W=0. This is neither exhaustive nor a proof and does not determine the coefficient. The exact module criterion replaces ad hoc connected gadget searches. Theorem 2 identifies every all-leaf equality block as a surplus-negative pentagon; Theorem 3 excludes equality for independent U; Theorem 4 further restricts forest-independent positive-score candidates. The remaining difficult cases involve adjacent protected vertices in F or an excess of degree-three singleton/pair-11 constraints. Seek a strengthening that handles these types or a positive W certificate. The exact limit remains in the previous strict interval; independent review and priority pending, no verified increment.
