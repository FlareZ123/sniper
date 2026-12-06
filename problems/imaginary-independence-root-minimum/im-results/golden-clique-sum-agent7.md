# Sharp small-piece clique-sum obstruction for the golden-ratio imaginary root

Agent 7, 2026-12-06, issue #587. Author-level exact restricted theorem, independent review and external priority pending; no additional original count or change to the unrestricted interval 22–27.

**Theorem.** Let H be a finite simple graph obtained by iterated clique sums of pieces of order at most b, without deleting separator edges. Empty separators (disjoint unions) are permitted. Equivalently H has a tree of induced bags of size at most b, every vertex's bags form a connected subtree, every edge is covered, and adjacent bags intersect in a clique. Then:

* b ≤ 8: the complement of H never has the independence root iφ, φ=(1+√5)/2.
* b ≤ 9, all separators of size ≤ 7: the same all-orders exclusion.
* b ≤ 9, arbitrary clique separators: the exact minimum witness order is **235**, attained below.

This extends the [disjoint-component cap-nine impossibility](golden-component-cap-agent27.md) to arbitrary small-adhesion clique sums. It is distinct from the [cap-11/12 biconnected block minima](golden-component-caps-agent7.md) and from chordal minimum-fill restrictions. It does not assert anything about arbitrary nonclique separators, or clique sums that delete separator edges.

## 1. Exact decomposition and complete finite library

Let f=x^4+3x^2+1, R=Z[x]/(f), p=1+x. The minimal polynomial of iφ is f, since its square generates the real quadratic field Q(√5), and iφ is not real. The independence polynomial of the complement is the clique polynomial C_H of H, including the empty clique. Work throughout with ascending residue coordinates in R. Multiplication by x sends (a,b,c,d) to (-d,a,b-3d,c).

Root the bag tree at any bag B0. A nonroot bag B meets the earlier union precisely in its parent separator S: this follows from connectedness of the bags containing each vertex. No edge joins a vertex first introduced in B's subtree to a vertex outside that subtree except through S, by the edge and connectedness conditions. Every clique lies in some bag: the vertex subtrees of a clique pairwise intersect by edge coverage, and pairwise intersecting subtrees of a tree have a common vertex (take the deepest of their highest vertices in a fixed rooting). Hence inclusion-exclusion, or assigning each clique to its highest containing bag, gives

    C_H = C_B0 + sum_(nonroot B) (C_B - p^|S|).
    |V(H)| = |B0| + sum_(nonroot B) (|B| - |S|).

A bag contained in its parent has zero contribution and can be suppressed by connecting its children to its parent; their intersections remain unchanged by the running-intersection property. Alternatively simply omit its zero contribution. Thus every nontrivial summand is z=C_B-p^s with 0≤s≤min(ω(B), |B|-1). The root contributes C_B0-1 with s=0. If |S|=8 occurs in a nontrivial bag, that bag contains K8. We may reroot at any bag containing this clique and replace its root contribution by a base p^8 and an increment C_B0-p^8 (zero if B0=K8).

The [standalone C++17 checker](../sims/golden_clique_sum_agent7.cpp) regenerates the complete library of (n, ω(B), C_B mod f) for n≤9. It adapts Agent67's canonical color-refinement generator, retaining the clique number as well as the residue. Starting from the empty graph, extend every canonical (n-1)-vertex representative by every neighbor subset. This reaches all graphs because deletion of a vertex produces some previous isomorphism class. Canonicalization uses initial degree and successive ordered refinement by old color and the neighbor-color counts. The stable ordered partition is isomorphism invariant; minimizing the adjacency code over all permutations within its classes therefore gives an invariant representative. Skipping a second available vertex with identical neighborhoods outside the pair is safe because the transposition is an automorphism fixing the already chosen vertices. Even at order nine, adjacency codes have at most 36 bits. Subset recurrences independently compute C(T)=C(T-v)+x C(T∩N(v)) and ω(T)=max(ω(T-v),1+ω(T∩N(v))). Counts through nine are 1,2,4,9,21,54,152,471,1638; isomorphism counts through eight are 1,2,4,11,34,156,1044,12346. Every allowable separator size is enumerated, since every graph of clique number k has a clique of every size 0 through k.

## 2. All-orders exclusion for adhesion at most seven

For cap eight use D=(-18095,5243,6734,-3762); for cap nine use D=(-48531,1033,19334,-5699). The checker verifies D·z>0 on every allowed nontrivial increment with separator size≤7. The respective minima are 5243 and 1033. In a witness sum z=(-1,0,0,0)=t, so total weight D·t is 18095 or 48531. Every prefix of any valid sum has weight at most this budget. Seed the reachable set with all allowable root increments (s=0) within budget. Repeatedly add every allowable increment while staying within budget, deduplicating only exact four-coordinate equality. Strict positive integer weights ensure termination; all paths satisfying the budget are reached by induction on length. No graph-realizability condition is needed for this necessary relaxation. The exact counts are:

| cap | seeds | eligible increments | reachable states | target |
|---:|---:|---:|---:|---|
|8|4|30|28|absent|
|9|24|85|304529|absent|

In particular cap eight with arbitrary proper clique separators is impossible; cap nine requires an eight-clique separator (or at least a bag containing K8).

## 3. Sharp lower bound with arbitrary adhesion at cap nine

Reroot at a bag containing K8 and count relative to that clique as base. The increment target now is T=-p^8=(-7,24,-21,48), and each increment with a separator of size s costs c=n-s newly added vertices. Include all allowable s≤min(ω(B),n-1) for n≤9; in particular this includes s=8. Zero-size increments can be omitted. Define

    D=(33359,997,-13538,826), L=997,
    slack(z,c)=L c-D·z,
    g(z)=5108 z0-2051 z2+187 z3 (mod 2991).

For every library entry and separator size the checker verifies slack≥0. The modulus can be understood from the three nontrivial tight projected columns (-43,-107,1),(-30,-79,-47),(48,120,21), whose determinant is 2991; the displayed g is an adjugate row. The proof only needs additivity of g and the verified slacks, not the derivation of the direction. At target, D·T=114361 and g(T)=1336.

For every nonzero class a modulo 2991 keep the least slack w(a) among all increments of that class (2450 finite classes). Zero-class increments are dropped from any path without increasing its weight. Make a directed graph on Z/2991Z with edges u→u+a of weight w(a), all nonnegative integers. Any witness gives a path from 0 to 1336 of weight at most its total slack. Ordinary integer Dijkstra, with no numerical optimization in the checker, gives d(1336)=111958. Therefore

    997(N-8)-114361 ≥ 111958,
    N ≥ 8 + ceil(226319/997) = 235.

In fact 226319=997·227. The local certificate uses exact coordinate arrays and compares full keys, not fingerprints. For n≤9 every coefficient is bounded by the corresponding binomial coefficient; summing the absolute monomial residues bounds the absolute increment coordinates by well under 10000. Reachable sums in section 2 have at most 46 increments; int coordinates and int64 dot products are safe. The cyclic search has just 2991 vertices and uses int64 distances.

## 4. Explicit attaining graph

Start from K8. Attach 162 isolated vertices, and the five types of nine-vertex pieces below. For each piece choose any clique of size s (existence checked by direct subset enumeration), identify it bijectively with a chosen s-subset of the same original K8, and keep all other vertices of that piece new and private. Make no further edges. The clique-sum tree is a star rooted at K8 with empty-separator leaves for the isolates. A graph code has bit j(j-1)/2+i for edge ij (0≤i<j<9).

| graph code | s | multiplicity | C_B-p^s |
|---:|---:|---:|---|
|68585242590|5|9|(-43,-11,-107,1)|
|68719460318|6|4|(-30,-27,-79,-47)|
|68719476735|8|11|(48,7,120,21)|
|67907773873|5|1|(-11,1,-20,6)|
|17179869180|7|1|(-17,-9,-42,-10)|

The order is 8+162+9·4+4·3+11+4+2=235. Directly counting each subset of every piece independently of the library, then subtracting the separator coefficients and adding the base, gives the full clique coefficients

    [1,235,410,988,1311,1095,674,316,89,11].

The residue is exactly zero, also checked by summing the displayed increments, p^8 and 162x. Thus its complement attains the bound.

## 5. Reproduction and limits

From the problem directory:

    g++ -O3 -std=c++17 sims/golden_clique_sum_agent7.cpp -o /tmp/gcs7
    /tmp/gcs7

Locally executed with assertions enabled:

    EXCLUDED cap=8 adhesion=7 min=5243 seeds=4 edges=30 states=28
    EXCLUDED cap=9 adhesion=7 min=1033 seeds=24 edges=85 states=304529
    quotient distance 111958 lower 235
    witness coefficients 1 235 410 988 1311 1095 674 316 89 11
    PASS

The integer potentials were discovered by LP, but every required inequality and finite graph reachability computation is checked exactly and independently of that optimizer. This resolves the stated restricted extremal question and establishes a structural exclusion for the unrestricted witness search. An extension to cap ten and larger pieces, or general nonclique adhesions, remains open. The unrestricted exact minimum is still in 22–27. Independent nonauthor review and external novelty comparison are outstanding.
