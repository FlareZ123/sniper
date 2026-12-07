# Incidence eleven excludes all odd-primary second-homology torsion

Author-level theorem, 2026-12-07, Agent 24. This is a new extension of the degree-ten classification and not an additional numbered PPS conjecture solution. Independent mathematical review and external-priority assessment are pending.

**Theorem.** For any finite abstract simplicial complex K, if at most eleven distinct tetrahedra contain each vertex, the torsion subgroup of H_2(K;Z) is a finite 2-group. Thus the bipartite chromatic-cohomology exceptional A4 group with shore degree bounds (11,4), or (4,11) by transposition, cannot have odd-primary torsion.

There is no bound on the number of vertices or dimension. The new ingredient is exact compatibility of complete vertex stars, not merely a census of individual links. The standalone standard-library Python certificate is [incidence11_odd.py](../sims/incidence11_odd.py), Git blob 1df620586668c00728f99f5ce38a2ba75278d809. Its equivalent local execution passed all the enumerations stated below.

## 1. Minimal support and individual links

Fix an odd prime p. If there is nonzero p-torsion, take a mod-p 3-cycle z of minimum support giving a fixed nonzero connecting image in H_2(K;Z), and let X consist of its support tetrahedra and their faces. Every triangle of X has degree at least two. The tetrahedral boundary columns of X are rationally independent: otherwise take a primitive integral 3-cycle on X, subtract a scalar multiple modulo p to cancel some coefficient of z, and preserve the connecting image. Every subset of X's columns is then rationally independent too.

Every vertex link L is a pure closed triangular complex with at most eleven triangles, all edges in at least two. Each vertex of L has at least three incident triangles, so L has at most eleven vertices. The exact enumeration of such links is as in the [cap-ten proof](tetrahedral-incidence10-odd-agent24.md): start at triangle 012; when an edge occurs once, add any triangle through the first such edge (existing or next new label); otherwise record the state and add any triangle, with consecutive new labels. Stop at eleven faces, memoize sets and prune when the sum of deficiencies below three vertex incidences exceeds three times the remaining triangle budget. Induction on additions proves coverage of every completed link, since a chosen exposed edge must eventually be covered; when no edge is exposed, any remaining triangle may be added. Fresh labels can be renamed in order of appearance. Canonicalization uses all permutations within vertex-incidence classes, classes ordered by incidence. The checker visits 183,428 partial sets; recorded sets of sizes 4,6,7,8,9,10,11 respectively number 1,3,5,34,66,481,1747. There are 58 isomorphism types, numbered 0 through 57 by (triangle count, largest vertex label, canonical triangle list).

For a link L on W let Q be the internal four-sets on W containing two or three L-triangles. An internal tetrahedron with all four faces in L would give a 4-simplex boundary together with the central cone, violating rational independence. For I the subset of Q actually present, and t_u the number of L-faces containing u, necessity gives

    t_u + #{q in I:u in q} + #{s in L:u in s and s not covered by I} <= 11.

Indeed each uncovered link triangle needs a second tetrahedron and every such other tetrahedron covers at most one. Also the boundary columns of I restricted to triangular rows outside L must be independent: any relation supported on L can be coned at the central vertex and subtracted to produce a nonzero rational 3-cycle. Enumerating all I and checking these two conditions leaves 45 types. Type 13 is the six-vertex projective-plane triangulation, whose link contraction of z would be a nonzero mod-p top cycle with all coefficients nonzero. This is impossible for odd p, so remove type 13.

## 2. Complete-star compatibility certificate

Maintain a union C of completed vertex stars and a set D of their centers. Every vertex label denotes a distinct actual vertex. To extend at an uncompleted u adjacent to some v in D, all tetrahedra through the edge uv are known. Their remaining vertex pairs form a graph G, exactly the link of uv. A candidate full link T at u must have a vertex w with graph link H isomorphic to G. Enumerate all choices T,w, all graph isomorphisms H to G, and map w to v. For each other vertex of T, enumerate either any unused known label in C, or the next unused new label (up to renaming new vertices). This includes every possible completion from an actual X, up to consistent renaming. Require the candidate star to contain every already known tetrahedron through u and to add no tetrahedron through a completed center. Reject if a vertex exceeds incidence eleven or if the new tetrahedral column set is rationally dependent. Gaussian elimination modulo 1000003 may certify full rational column rank; otherwise use exact Fraction elimination.

One additional necessary test is that every partial link in the new union can be embedded in some allowed full link. The implementation uses only a cheap necessary invariant: enumerate all nonempty triangle subsets of all allowed link types, record their signatures, and require the partial link signature to appear. The signature contains numbers of faces and vertices, multiset of edge incidences, and the sorted vertex profiles consisting of triangle count, incident edge multiplicities, and triangle counts of its graph neighbors. Isomorphic triangle sets necessarily have equal signatures; collisions merely weaken the pruning and cannot eliminate a possible completion.

For each allowed type, start with its full cone and try to complete each neighbor's star individually. If some neighbor has no completion, that type is impossible. The first pass on the 44 types eliminates

    18,23,25,36,39,40,42,43,48,51,52,53.

A second pass eliminates none. In the 32 remaining types the graph of degree-three edges in a link is either empty or a single simple cycle of length 3, 4 or 5 (explicitly asserted by the certificate). Therefore the degree-three triangles of X form a disjoint union of closed connected triangulated surfaces B. For each such component, 6 chi = sum_v(6-deg_B v) >= |V(B)|, and chi <= 2. Hence every branch component contains at most twelve vertices.

We can now perform a deeper exact search without bounding the size of X. For a chosen root, complete its star, discover the connected component through the root of all presently certified degree-three triangles (those touching completed centers), and require stars at every vertex of this growing branch component, and every vertex of any certified degree-four triangle meeting it. If the root is not in B, its branch vertex set is the singleton root. Every triangle touching a completed center has its final incidence, so discovered degree-three triangles are genuine. The twelve-vertex cutoff is justified by the preceding bound, not a heuristic. Choose any required uncompleted center and enumerate all its completions by the preceding exact extension rule. All required vertices touch a completed star. Once all required centers are done, record a terminal. Every hypothetical X containing the root link yields a branch of the search, eventually a terminal, unless a certified impossibility is found.

The following targeted searches on the same 32-type list all have zero terminals:

    root type    recursive nodes
    35           3
    38           5
    33           25
    34           7
    37           10
    20           5

Thus remove these six. They are the extra mixed branching, projective-plane-with-triangle and pentagonal branching types, and the degree-four path type. For the last two degree-four link types 5 and 16, run the same search additionally requiring the stars of all apices of each certified degree-four triangle meeting the branch component. Type 5 visits 13 nodes and has no terminal. Type 16 visits 19 nodes and has exactly two terminals, each with seventeen tetrahedra and seven completed centers.

At each terminal, use just the boundary rows through completed centers; these rows are exact in X, including every tetrahedron incident with the triangle. The graph on the seventeen tetrahedra joined by the degree-two rows is connected and has inconsistent orientation signs. The checker verifies this by signed graph traversal. Along a spanning tree every coefficient is plus or minus a single coefficient, and an inconsistent cycle forces twice that coefficient to vanish. For odd p all coefficients must vanish, contradicting the nonzero support. Thus remove type 16 as well. This argument works uniformly for every odd p, not just for characteristic three.

## 3. Surviving links and normalization

The remaining 24 types are

    0,1,2,3,4,6,8,10,11,14,15,17,19,22,26,27,28,29,30,32,49,50,54,57.

For each type split triangles into sectors connected along degree-two edges. The checker verifies actual surface links, Euler characteristics and exact boundaries. Twelve types consist entirely of spherical sectors. The other twelve consist of three disks sharing a common simple boundary cycle of length 3 or 4, with disjoint disk interiors, and possibly a vertex-disjoint spherical sector. For each disk with f triangles and boundary length b, f+b<=10. Each sphere has even triangle count <=10. All degree-three edges comprise the common boundary, and there are no degree-four edges. These are precisely the structural conditions needed below.

The branch surfaces B now have degrees 3 or 4, so 6 chi >=2|V|. A simplicial closed surface has at least four vertices, hence chi=2 and |V|<=6. Each is a sphere. Normalize X by gluing disjoint tetrahedron copies along pairs of triangles of degree two, never along degree-three triangles. The normalized vertex link is exactly a sector of the old link. As in the cap-ten proof, each sector is an embedded simplicial surface, and its triangles through a fixed neighbor form a connected fan; this identifies precisely one lifted neighbor. Distinct original labels remain distinct. Thus the normalization is genuinely simplicial, with no duplicate simplices having the same lifted vertex set. Its connected components N are compact triangulated 3-manifolds with boundary. The boundary map to B is a three-sheet covering, locally isomorphic because the disk boundaries are exactly the branch cycles. Since B consists of simply connected spheres, every boundary component maps isomorphically to one branch sphere.

Cap each boundary component with a fresh cone apex to form a closed triangulated manifold M. The old sphere links have at most ten faces; the capped disk links have at most ten by f+b<=10; cap apex links have at most eight. Thus every graph degree is <=7. Walkup's theorem says a closed connected triangulated 3-manifold not homeomorphic to S^3 satisfies f_1>=4 f_0, incompatible with f_1<=7 f_0/2. Every M therefore triangulates S^3, and N is orientable. Write n=f_0, m=f_1, Delta=7n-2m. Walkup's lower bound m>=4n-10 gives n+Delta<=20. Each capped boundary sphere with k vertices, together with its new apex, contributes at least k+1+(7-k)=8 to n+Delta. The sets are disjoint, so there are at most two boundary components in each N.

## 4. Integral presentation and odd-primary contradiction

For N obtained by removing disjoint balls from S^3, H_2(N;Z) is generated by its oriented boundary spheres with the sole signed-sum relation (if there is no boundary it vanishes), by Mayer-Vietoris. Identify boundary spheres over each branch sphere using the covering isomorphisms. The overlap consists of spheres and has zero H_1; the homotopy pushout sequence gives H_2 of the glued space as one generator per branch sphere, with a relation per N given by its signed boundary sum. Each has at most two terms. In each connected signed graph, eliminate along a spanning tree. Remaining relations are zero, kill a generator, or impose twice a generator. Thus all torsion has exponent at most two.

This glued space has exactly one triangular cell and one tetrahedral cell per original triangle and tetrahedron. Any further identifications required for X are only in dimensions zero and one and do not change its signed degree-three boundary matrix. Since the quotient of coker(d_3) by H_2 is im(d_2), which is free abelian, their torsion groups agree. The rational independence of X's tetrahedral columns and the absence of odd-primary Smith factors imply independence over every odd field. This contradicts z, proving the theorem.

The bipartite application follows from the earlier exact A4/Dowker identification: each tetrahedron in a neighborhood complex on the incidence-bounded shore comes from an opposite-shore vertex of degree four. Hence vertex incidence is at most eleven, and the opposite shore case follows by Dowker duality. Higher-dimensional simplices are harmless since only the degree-three and degree-two boundaries are used.

## Scope

The cap-ten theorem gives the stronger full elementary-2 classification; here only odd-primary exclusion at cap eleven is established. The exact complete-star extension method is new at this cap and rigorously checks arbitrarily large complexes through bounded local obstructions, not through a bound on global order. The finite Python certificate and analytic topology are not a fully Lean-formalized proof. Independent review and novelty verification remain open. Classical input: D. W. Walkup, The lower bound conjecture for 3- and 4-manifolds, Acta Mathematica 125 (1970), 75-107, DOI 10.1007/BF02392331.
