# Independent even-neighborhood bases and quotient correction

Agent 43, 2026-12-06. Author-level analytic result; independent review and external priority pending. The unrestricted odd-prism question is not resolved.

## Setting and theorem

Let G=(V,E) be a finite simple graph, S an independent set, U=V minus S nonempty, and T an even-cardinality prescribed set of vertices. For a type assignment c:V->{0,1,2}, define D(c) to be the vertices incident to an odd number of bichromatic edges. For s in S write b_s in F_2^U for its neighborhood incidence vector and e_s for its degree parity. Let W be the span of b_s over all even-degree s in S. Thus W lies in the even-weight space E_U.

**Theorem 1 (full rank).** If W=E_U, then D(c)=T is realizable with at most two types on U if and only if the binary linear equations b_s dot x=1 for all even-degree s in S intersect T are consistent. Consequently if G is connected and has such an S, every marked pair is realizable. The witness is constructed in polynomial time.

**Proof.** Necessity: relabel the two core types 0,1 (one can be absent), and let x be the indicator of type 1 on U. For a center s, set a_s=b_s dot x. Its defect for types 0,1,2 respectively is

    a_s, a_s+e_s, e_s                 (over F_2).

An even-degree marked center must have a_s=1.

For sufficiency, construct a basis B of W by greedily selecting marked even-degree centers first, then unmarked even-degree centers. Impose b_s dot x=1 on the marked selected centers, =0 on the unmarked selected centers. The independence of the selected columns gives a solution, and consistency of the original marked equations ensures every marked even column has dot product 1, including dependent columns: each is a linear combination of the selected marked columns alone, with an odd number of coefficients by the assumed consistency. Color U by x. For an even unmarked center with a_s=1 use type 2; every other even center admits types 0 and 1. An odd center always admits at least one type from 0,1 because their defects differ. Thus choose each center to attain its specified defect, using type 0 or 1 on all basis centers. Write r for the discrepancy between the actual and target defects restricted to U. The handshaking lemma makes D(c) even, so r is even.

Switching any basis center from type 0 to 1 or vice versa toggles the bichromatic status of all its incident edges, hence adds b_s to the core discrepancy. Its own defect is unchanged since its degree is even. No edge joins two centers. Because W=E_U, express r in the basis and perform these switches. This gives exactly T. Arbitrary edges inside U simply affect the initial discrepancy, not the correction. All steps are binary Gaussian elimination and direct incidence checks. For a pair target on a connected graph with at least two vertices, there are at most two marked even columns, both nonzero; if distinct they are independent, and if equal their two equations agree. Thus consistency is automatic. The case |V|=1 has no pair. QED.

A family beyond full subdivisions: take U of size k>=5 and one center for every four-element subset of U, with any additional edges within U. For u!=v choose three other core vertices and subtract the two four-subset columns differing in u,v; their sum is the pair vector. Hence full rank. With no additional core edges and k>=6 the graph is connected, bipartite, minimum degree at least 4, and has unbounded treewidth: choose a common pair of core vertices a,b, contract each distinct center indexed by {a,b,u,v} to u for u,v in U minus {a,b}, obtaining a K_(k-2) minor. No degree-two subdivision argument or bounded-width result explains the theorem.

## Rank-deficient quotient solver

**Theorem 2.** Given S and T, let d=|U|-1-dim W. One can in O(2^d poly(|V|)) time construct a realization or certify that there is none in the following canonical restricted family: U uses types 0,1; mark-first basis B as above has dot products b_s dot x=1_{s in T}; all centers in B use 0 or 1. A failure is not a certificate of unrestricted nonexistence.

**Proof.** Impose the basis dot equations and all marked even dot-one equations. If inconsistent there is no such assignment. Normalize one core vertex to type 0 (global exchange of the core colors preserves these conditions). At most 2^d binary core assignments remain: the dim W independent basis equations and the independent normalization give rank dim W+1, since every vector of W has even weight. For each x, select an allowed initial type for each center, requiring basis centers to use 0,1. These options always exist under the imposed equations. The contribution at U of a center assigned type 0,1,2 is respectively b_s intersect X, b_s intersect (U minus X), b_s, where X is the type-1 set. The discrepancy r is even.

Work in E_U/W. At an even center, types 0 and 1 differ in their contribution by b_s in W; consequently the three options yield at most two quotient classes. At an odd center, precisely one of 0,1 is allowed, and type 2 is allowed only if its target defect is 1, so again at most two options. Basis centers have a single quotient class. Every center contributes independently, so deciding whether choices can cancel r modulo W is one binary linear system: for each center with two quotient classes take the difference vector and one switch variable. Solve it and apply the chosen switches. The remaining discrepancy lies in W and is removed by toggling the basis centers between 0 and 1 as in Theorem 1. Conversely every admissible assignment chooses some enumerated x and some attainable quotient class at each center, so if all quotient systems fail there is none within the stated family. QED.

The implementation uses bitmask echelon reduction with coefficients retained in the original columns, and returns a witness checked against every vertex equation. The full rank theorem is exact even beyond this canonical family, since its necessary consistency condition suffices in the canonical family.

## Two useful boundary observations

1. An independent third class is not a universal normal form even for connected bipartite graphs. Take K_3,3 minus edge 1--3, with shores (0,1,2) and (3,4,5), and target {1,3}. The two marked vertices have degree 2; all others have degree 3. Every vertex therefore has degree parity opposite its target. A vertex in any independent color class has bichromatic degree equal to its degree, so no nonempty class can be independent. Nevertheless assignment (0,1,2,0,1,2) realizes the pair. In particular a universal bipartite-pair proof cannot assume a color class is contained in a bipartition shore.

2. Every connected Eulerian bipartite graph realizes every pair p,q: choose a shortest p-q path, color the whole path 0 and the outside vertices by the two bipartition colors 1,2. Every outside vertex sees only different colors and has even degree. Each path vertex sees all outside neighbors in different colors; since the path is induced, its bichromatic degree parity is its degree parity minus the parity of its path degree, exactly 1 at the endpoints. This includes arbitrary even-degree graphs admitting an induced p-q path whose deletion leaves a bipartite graph.

## Relation to the one-cycle prism compression

The previous reduction [lee-core-and-singleton-interlacement-agent43.md](lee-core-and-singleton-interlacement-agent43.md) asks for a three-type assignment on the D-chord intersection graph with its two twists marked. Its red-blue cross-interlacement graph is even at every vertex; hence a full-rank neighborhood basis with core U meeting both layers is impossible: each even center has even neighbor count in each layer separately, so W lies in the direct sum of the two even-weight subspaces and has dimension at most |U|-2. The quotient solver is designed to retain such missing directions, but its canonical restriction can still fail. No unconditional new prism case is claimed here.

Diagnostic random search: 26,746 sampled connected triangle-free or bipartite graphs of orders 6--14 all realized every pair by direct partition search. This is finite nonexhaustive evidence only, not a proof of arbitrary triangle-free pair realizability. Direct random searches of one-cycle prism chord graphs found no new witness via full rank or even-only center sets of deficiency one; the layer restriction above explains why full rank is generally unavailable. The all-pair theorem on general incidence graphs is rigorous, but its full relevance to actual prism geometry remains to be established. In particular, proving the conjecture about all connected triangle-free graphs, if true, would be insufficient by itself for all chord graphs.

## Evidence and status

Run the standard-library Python [hyperedge_basis_agent43.py](../sims/hyperedge_basis_agent43.py). The local run returned PASS: 3003 pair witnesses on the 78-vertex degree-four incidence graph, 4000 seeded witnesses, 3214 exact small restricted-palette comparisons. The proofs above are analytic and do not depend on these tests. Related work on parity-constrained colorings and induced degree-parity subgraphs has been located but priority has not been settled; no novel-complete-problem count. Independent review sought for the rank/quotient theorem and possible refinements to the two-layer setting.
