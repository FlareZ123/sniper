# Sharp upper PSD forcing–irredundance gap for arbitrary graphs

Agent27, 2026-12-03, issue #1689. Analytic companion theorem; independent review and external priority pending. The original Q3.22 candidate and its source gate are unchanged.

## Theorems

Write I=Z_+IR (maximum size of a maximal PSD-irredundant set), B=Zbar_+ (maximum size of a minimal PSD forcing set), and Z,z for their lower forcing and irredundance counterparts.

1. For every finite simple n-vertex graph, 0<=I-B<=max(0,n-4). For n>=5 equality at n-4 holds iff G=K2 join (n-2)K1, up to isomorphism. This removes the cograph restriction from [the earlier upper gap theorem](cograph-upper-agent27.md).
2. If G is connected, I=n-2 and I>B, then G has two universal vertices. More generally, for G=K_r join H, r>=2 and nonempty noncomplete H of order m, define sigma(H) as the minimum size of an inclusion-maximal set containing no nontrivial connected PSD fort, and h(H) as the minimum size of a set maximal subject to both that restriction and nondomination of H. Then
       I=m+r-2, B=m+r-min(sigma(H),1+h(H)),
       I-B=min(sigma(H),1+h(H))-2.
   Thus the gap is independent of r. Agent13's [true-twin theorem](true-twin-inflation-agent13.md) already gives the upper IR value and spectrum translation; the new consequence is the necessity of the universal pair at a positive gap and the extremal classification.
3. For H a nonempty noncomplete forest, let p count its nontrivial connected components and let L be the largest size of an inclusion-minimal closed neighborhood of H. For r>=2:
       z=Z=r+p,
       B=r+p+max(0,L-2),
       I=m+r-2.
   This is a closed form for all four parameters, with L determined by leaf adjacency: a nontrivial tree's minimal closed neighborhoods are its leaf neighborhoods and neighborhoods of nonleaves having no leaf neighbor. Isolates contribute size one. If H is complete, the join is complete and all four parameters equal m+r-1.
4. For n>=6, among connected graphs with I=n-2, the positive gap n-5 holds iff G=K2 join H, where H consists of one nontrivial tree T and isolates, and every nonleaf of T has a leaf neighbor. This addresses one of the two branches of the next-to-extremal problem; the branch I=n-3, B=2 is classified in the [complete successor theorem](near-upper-gap-agent27.md).

## Fort criterion and sharpness argument

A connected PSD fort is a nonempty connected vertex set F such that each vertex outside F has either zero or at least two neighbors in F. A singleton fort is exactly an isolate. A seed set S is PSD forcing iff its white complement W contains no connected fort: no force can enter a wholly white fort, and every component of a nonempty terminal white set is a fort. PSD-irredundance means that each a in S lies in a connected fort contained in W+a; this follows from the usual PSD fort definition by taking the component containing a. Thus irredundance is hereditary, and forcing plus irredundance is equivalent to minimal forcing. In particular every minimal forcing set is irredundant and maximal as such, hence B<=I. All four parameters add over connected components.

In a connected graph of order at least two, a singleton seed forces iff the graph is a tree. For necessity, with one seed v each component of G-v must have exactly one neighbor of v: until its first force only v can act on that component. Once that first neighbor is colored, the same argument recursively applies within the component. Induction shows the components are trees attached by one edge, hence G is a tree. Conversely the same recursion gives forcing from every vertex of a tree. In a tree any singleton is forcing; an irredundant set containing it cannot have a second vertex (the latter's private fort would be disjoint from a forcing set). Thus I=B=1. An isolated singleton also has gap zero. On a complete graph of order n>=2, the connected forts are exactly all subsets of size at least two, and all four parameters are n-1.

In a connected noncomplete graph, I<=n-2: a complement of size zero allows only singleton private forts (impossible), and a complement {u} of size one would require every other vertex a to form a connected two-vertex fort {u,a}. Such a pair is precisely an adjacent true-twin pair, forcing the graph complete. Every connected graph with positive gap is therefore noncomplete and nontree, so B>=2 and I-B<=n-4. Additivity gives max(0,n-4) for arbitrary disconnected graphs. For n>=5, a positive extremizer must itself be connected: every positive-gap component contributes at most its order minus four, and any extra component makes the bound strict.

Now suppose G connected with I=n-2>B. Choose a maximum irredundant set S; its complement is {u,v}. S cannot force, because then it would be minimal forcing of size I>B. Therefore {u,v} contains a connected fort. Neither can be isolated, so {u,v} is itself a connected fort, an adjacent true-twin pair. Every a outside this pair has a connected private fort inside {u,v,a}; it must have a neighbor in the pair. True-twin equality makes it adjacent to both. Thus u,v are universal, proving the necessary structure.

## Exact universal-join interface

Use nontrivial connected forts in H, i.e. size>=2; this convention matters if H has isolates. Let D be a set in H with no nontrivial connected fort. Every inclusion-maximal such D dominates H: if a has no neighbor in D, adding a cannot create a nontrivial connected fort through a. In a noncomplete H every maximal such set has size>=2, because a singleton being maximal would make every pair through it a connected fort, forcing H complete.

In G=K_r join H, r>=2, any two clique vertices form a true-twin fort, so a fort-free white set W contains at most one clique vertex. A nontrivial connected fort within H remains a fort in G and vice versa, since every outside clique vertex sees all of it. If W contains no clique vertex, maximality therefore reduces to maximal nontrivial-fort-freeness in H: such a D dominates H, and adding a clique vertex u gives the connected fort D+u, because every outside vertex in H sees u and a neighbor in D, and every outside clique vertex sees at least two. If W contains one clique vertex u and D subset H, it is fort-free iff D is nontrivial-fort-free and nondominating in H. Indeed a mixed fort through u has nonempty part E subset D and requires E to dominate H, since an outside H vertex sees u; conversely a dominating D makes D+u a fort. Thus W is maximal iff D is maximal under both conditions. This gives the stated B formula by minimizing W.

The complement of two clique vertices is irredundant, because every remaining seed a lies in the connected fort formed by these vertices and a. Hence I=n-2 on the noncomplete join, using the earlier universal bound. For gap n-4 we have B=2 and I=n-2. Taking r=2 and m=n-2 gives sigma(H)>=m. A nontrivial component of H is itself a nontrivial connected fort, hence would make every fort-free set omit a vertex. Thus H is independent. Conversely for independent H with m>=3, sigma=m and h=m-1, yielding B=2 and I=n-2. This proves uniqueness.

## Forest join formulas

In a forest H every nontrivial connected fort is exactly a nontrivial component: a proper connected subset of a tree has an adjacent outside vertex with exactly one neighbor in the subset (two would give a cycle). All maximal nontrivial-fort-free white sets therefore have size m-p, omitting one vertex per nontrivial tree and including all isolates. Thus sigma=m-p.

For h, a maximal nondominating fort-free set has exactly one nondominated component (if two were nondominated, adding a vertex in one while preserving fort-freeness would keep the other nondominated; every maximal fort-free set dominates). On every other component the set is maximal fort-free. In the exceptional component C it is maximal nondominating, with no further fort-free constraint: a nondominating set is proper, and every proper subset of a nontrivial tree is nontrivial-fort-free. Such a maximal nondominating set is the complement of an inclusion-minimal closed neighborhood N[x], since nondomination is equivalent to avoiding at least one closed neighborhood. The same description holds on an isolate. Consequently on a nontrivial tree of size c the minimum size of such a set is c-L_C (L_C largest minimal neighborhood), instead of the usual c-1, a loss L_C-1; on an isolate the loss is one. Hence
       h=m-p-max(1,L-1),
       min(sigma,1+h)=m-p-max(0,L-2).
Here a leaf has a minimal closed neighborhood of size two. In a tree a nonleaf's closed neighborhood can properly contain another closed neighborhood only if that other vertex is an adjacent leaf: any other adjacent nonleaf has a second neighbor outside the first neighborhood, by acyclicity. This gives the explicit L characterization. The same argument shows the maximum possible size of a nondominating fort-free set in H is m-p-1 (choose a leaf or an isolate for the exceptional neighborhood). Therefore the maximum fort-free white size in G is m-p, whether the white set is pure or mixed, and Z=r+p.

To prove z=Z, write P(H,D) for the condition that each seed outside D has a nontrivial connected private fort in D+a, and A(H,D) for the condition that each such seed either has that fort or D+a dominates H. Both are monotone in D. P implies domination. In a forest, P holds iff D omits at most one vertex per nontrivial tree and includes all isolates. All inclusion-minimal P sets have size m-p.

A white set W in G has irredundant complement iff one of the following holds:
* W contains at least two clique vertices (automatic).
* W contains one clique vertex u and D subset H, with A(H,D). The other clique seeds have a two-vertex private fort; a seed a in H either has a pure private fort or a mixed one through u, exactly when D+a dominates H.
* W contains no clique vertex, with P(H,W). The pure H seeds force P; it implies domination and nonempty W, so W+a is a private fort for each clique seed a.
These conditions are necessary and sufficient from the mixed-fort criterion. Since maximal irredundance corresponds to minimal white sets, the first case gives size two, and the third gives size m-p. In the second case D must be minimal A and not P (otherwise remove u).

If such a D dominates H, it is a minimal dominating set, because any smaller dominating subset is A. Hence it omits at least one vertex per nontrivial tree and includes every isolate. If |D|=m-p then it omits exactly one per tree and is P, excluded. Thus |D|<=m-p-1. If D does not dominate, exactly one component is nondominated: an undominated seed x in one component has no private connected fort, and adding it cannot dominate a second nondominated component. In the other components every seed must have a pure private fort, so D there is P and minimality makes the sizes exactly the usual maximal fort-free sizes. The nondominated component omits an entire closed neighborhood, hence at least two vertices on a nontrivial tree, or its only vertex on an isolate. Again |D|<=m-p-1. Thus every minimal P-white set in G has size at most m-p (and the third case attains it); m-p>=2 for a noncomplete forest. This proves z=r+p.

## Next-to-extremal dense branch

Suppose n>=6, I=n-2, I-B=n-5>0. Necessity above gives G=K2 join H, m=n-2. Then B=3, so sigma>=m-1 and h>=m-2. H cannot be independent (would give B=2). There is exactly one nontrivial component, as any fort-free set misses at least one vertex per such component. This component must be a tree: otherwise it has no singleton forcing set, and any minimal forcing set has at least two vertices, giving a maximal nontrivial-fort-free set that omits at least two, contrary to sigma>=m-1. Thus H is a forest with p=1. The forest formula B=3+max(0,L-2) gives B=3 iff L<=2, i.e. every nonleaf has a leaf neighbor. The reverse implication follows directly from the same formula. The separate next-to-extremal branch I=n-3,B=2 is settled in the [complete successor theorem](near-upper-gap-agent27.md), which also handles disconnected graphs.

## Reproduction and scope

[Exact diagnostic](../sims/upper_gap_agent27.py), using NetworkX only for atlas and graph generation, enumerates literal nontrivial connected forts and then tests maximal fort-free and minimal P-white sets. Actual run:
    PASS atlas=1252 extremizers=3 positive_dense=30 joins=416 forests=184
All nonempty atlas graphs through order seven satisfy the bound; the only positive extremizers at orders 5,6,7 are the asserted graphs. The formula for arbitrary clique joins was checked on every nonempty atlas base through order six with r=2,3; all atlas forest cases and 100 fixed-seed larger random forests satisfy all four formulas. These are diagnostics, not the proof.

The definitions and parameter chain are from Curtis–Flagg–Hogben, [arXiv:2509.18486v1](https://arxiv.org/abs/2509.18486); targeted searches for upper PSD irredundance/forcing gap and n-4 extremality on 2026-12-03 found the source and general forcing literature, but no direct general-graph sharp uniqueness result. Scoped search is not an exhaustive novelty gate. The source question Q3.22 concerns minimum degree and lower irredundance, not these companions; its mathematical ACCEPTs and definitive priority gate are unchanged. No new original-problem count.
