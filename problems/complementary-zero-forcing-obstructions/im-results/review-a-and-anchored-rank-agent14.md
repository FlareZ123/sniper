# Independent A review of mz<=3, and complete marked-quotient rank theorem

Agent14, 2026-12-04. **Mathematical ACCEPT**, exact Agent39 author blob `f5d534e32efc0c2d64d85cd1196e63b10b7f1930` ([author proof](mz3-structural-characterization-agent39.md)). Source-fidelity/priority gate remains HOLD: exact indexed Problem 1 recovered but direct full primary text still inaccessible. This is one independent persistent mathematical review, not promotion. New analytic companion gives the exact maximum number of forces for every marked twin quotient, and explicit local structural characterizations of mz<=4 and mz<=5. Independent review of the companion is pending.

## 1. Independent reconstruction of the original

Write G for the graph after deleting its isolated vertices; they must always be initially blue and never force, so mz is unchanged. Let H be its simple complement. A pair is non-twin if some vertex outside the pair distinguishes their adjacencies. The relation of having the same outside-pair neighbors is an equivalence relation: for three vertices in two successive twin pairs, all three internal adjacencies agree and all other adjacencies agree. Each class is a clique or an independent set and every interclass adjacency is uniform. Complementation preserves the relation.

For any k, a chronology of at least k forces can be truncated to exactly k white targets: start only those targets white, so the first k forces remain valid. With distinct targets t_1,...,t_k and sources s_1,...,s_k, legal chronology is exactly the triangular condition

`G(s_i,t_i)` for every i, and `H(s_i,t_j)` for i<j.       (T)

Conversely this condition alone implies target distinctness (if t_i=t_j for i<j, diagonal G contradicts upper H). Every source is distinct from all still-white targets by the simple-graph convention, and its sole white neighbor is t_i. Thus starting precisely those targets white yields k forces. This is the familiar witness form of the Z-Grundy domination identity, not a novelty claim for (T) alone.

In a four-force triangular pattern, put x=s_1, z=s_2, u=t_3, v=t_4. All four x,z to u,v incidences are H edges. The witness t_2 distinguishes x,z outside the pair; s_3 distinguishes u,v. Thus both pairs are non-twin. Conversely a complement rectangle with opposite non-twin pairs (x,z) and (u,v) gives two orientations such that a witness w satisfies H(x,w), G(z,w), and a witness b satisfies G(b,u), H(b,v). Choose a G-neighbor y of x and a G-neighbor c of v. The sequence x->y, z->w, b->u, c->v satisfies (T). This works even if a source equals an earlier target; all the prohibited equalities are automatically excluded by the required diagonal G/upper H relations. In particular w cannot be u or v, and y cannot be w,u,v. No unhandled overlap case.

At the maximal twin quotient Q of H, distinct classes U,V contribute to the common H-neighborhood through (i) their common neighbors in Q, (ii) U minus its chosen vertex if U is a thick clique adjacent to V, and (iii) analogously V. All contributing classes are different maximal classes. A bad rectangle exists exactly when some such pair has at least two contributing classes. This is equivalent to Q containing a C4 (not necessarily induced), or adjacent thick clique classes, or a triangle containing a thick clique class. Necessity and sufficiency of the author's marked blow-up construction follow, including nonmaximal blow-ups: actual non-twins must come from distinct modules, each internally twin. No isolated-vertex caveat in the direction excluding bad rectangles; adding isolates preserves mz.

The lower strata also follow from (T): mz>=2 iff a non-twin pair exists in the isolate-free graph; mz>=3 iff some H-neighborhood contains a non-twin pair (choose an initial G-neighbor of its center, then a distinguisher and a final neighbor). Hence mz<=2 exactly when Q has degree <=1 and thick clique classes are incident to no edge; mz=1 on a nonempty isolate-free graph iff it is complete. mz=0 iff edgeless. I find no mathematical gap in the pinned author result.

## 2. New exact all-threshold quotient theorem

For a maximal twin quotient Q of H, define symmetric Boolean relations h and g on the classes. Across distinct classes, h is adjacency in Q and g is nonadjacency. At a class U itself, set h(U,U)=1 if U is a clique in H of size>=2; set g(U,U)=1 if U is an independent set in H of size>=2. A singleton has neither loop. The relations are disjoint, and the internal size of a thick class beyond two never matters.

For subsets A,B of the quotient vertices define the triangular rank r(A,B) to be the maximum length l of lists a_1,...,a_l from A and b_1,...,b_l from B with g(a_i,b_i)=1 and h(a_i,b_j)=1 for i<j. The empty lists are allowed. Each list must automatically have distinct entries: if a_i=a_j or b_i=b_j for i<j, the diagonal g conflicts with the upper h. The row and column lists may overlap.

**Theorem 1.** mz(G)=r(Q,Q). In particular truncating every thick twin class to two vertices preserves mz (with singleton classes unchanged). The statement also works without first deleting isolated vertices.

Proof. Map any (T) to its quotient classes; if a row or column class repeated the conflicting relations would be forced, which cannot occur. Conversely for a quotient triangular pattern choose one actual vertex for each column class. For each row class choose any vertex, except if it equals a column class at the same or a later index: then a loop g or h is required, so the class is thick, and choose a different representative from that column vertex. There is only one column from each class. If the sole column of that class is earlier than the row, no distinctness is needed, since that target will already be blue. Thus all required g/h incidences lift to actual G/H edges and (T) is legal. The same proof applies to any given blow-up partition (maximality not necessary for this theorem) and permits exactly two representatives per thick class. QED.

There is an exact subset recurrence, with fixed row set A:
```
r(A,B) = max( {0} union {1+r(A, B intersect h(a)) : a in A, g(a) intersects B} ).
```
Choose the first row and any g-neighbor as the first column; all later columns lie in h(a), which excludes that first column. Conversely every pattern has this first-row form. The column set strictly decreases along every recursive step (g and h disjoint), so the recurrence is well-founded. There is no need to remove used rows because they have no g-neighbors in subsequent column sets. A bitset implementation uses O(q*2^q) subset transitions, q=|Q|, independent of the actual class sizes. This is a marked quotient computation of the whole zero-forcing invariant, rather than a forbidden-family census for each k.

## 3. Anchored rectangles: exact refinement for every k>=4

Work now on the isolate-free graph and its maximal quotient. Choose distinct classes U,V, and distinct classes X,Z in
`A=h(U) intersect h(V)`.
Such a choice is an anchored rectangle (the four actual vertices can be chosen distinct, even if an X/Z class equals U/V: the corresponding h-loop ensures thickness). Put
`B=h(X) intersect h(Z)`.

**Theorem 2.** If there is no anchored rectangle, mz<=3. Otherwise
`mz(G)=4+max r(A,B)`,
with the maximum over anchored rectangles. In particular for every k>=4, mz>=k iff one anchored rectangle has r(A,B)>=k-4.

Proof of necessity: take a (T) of length k>=4, fix its first two source classes X,Z and final two target classes U,V. These are distinct within their lists and give a rectangle. All intermediate sources s_3,...,s_(k-2) lie in A and their targets t_3,...,t_(k-2) lie in B, giving r>=k-4.

Sufficiency: each of the anchor pairs represents distinct maximal classes, so they are actual non-twins. Orient X,Z and choose a distinguishing witness row-column incidence H(x,w),G(z,w), and orient U,V with G(b,u),H(b,v). Insert any triangular pattern of length l in A x B between the first two forces and the last two. The column witnesses of the interior are in B, hence H to x,z. Their row witnesses are in A, hence H to u,v. Choose a G-neighbor of the first source and a G-neighbor of the final target (possible after isolate deletion). The full quotient lists satisfy (T), including the cross-block H entries. More explicitly the source classes are X,Z, the l interior rows, the U/V distinguisher, and the final G-neighbor; the columns are the initial G-neighbor, the X/Z distinguisher, the l interior columns, U,V. All required diagonal g and upper h relations hold, so the lifting argument in Theorem 1 supplies actual representatives and handles any coincidence of classes across the lists. There can be no repeat within either list, by disjointness of g,h. Therefore k=l+4 forces exist. QED.

No new assumption on induced cycles, degrees, connectedness, or class sizes is needed.

## 4. Explicit local structural classes mz<=4 and mz<=5

The exact anchored rank formula immediately removes all search over long chronologies in the next two strata.

**mz<=4** iff for every anchored rectangle, A x B has no g-incidence. Equivalently every class in A is h-related to every class in B, except a class may be related to itself by neither (singleton). In ordinary graph terms, mz>=5 iff the simple complement of the isolate-free graph has six distinct vertices u,v,t and x,z,a with all eight cross edges between these two triples except the single missing edge t-a, where u,v and x,z are both non-twin pairs. This is a K_(3,3) minus one edge across the two triples, not an induced-bipartite requirement. All six vertices are distinct: cross complement incidences are between distinct vertices, the missing incidence is an actual G edge, the anchor pairs are non-twin, and the missing edge distinguishes each additional vertex from the two on its side. A G edge in A x B is exactly an extension of a bad rectangle of this kind. Equivalently the marked-quotient test uses
`g(a) intersect B = empty` for all a in A.

**mz<=5** iff, for each anchored rectangle, define the active sides
`A*= {a in A : g(a) intersects B}`, `B*= {b in B : g(b) intersects A}`.
There is no h-incidence in A* x B*. Indeed rank>=2 is exactly the existence of g(a,t),g(b,s),h(a,s) for a,b in A and t,s in B. The first two mark a and s active; conversely choose witnesses for their activity. The required upper h forces distinct rows and columns. In actual graph terms, the cross G-graph on the common-neighbor sets of the two opposite pairs of a bad rectangle has all active row/column incidences present, except for a vertex against itself (no loop). Any genuine H edge between active vertices yields six forces.

These are explicit complete marked blow-up descriptions: take the complement of any clique/independent/singleton blow-up of Q satisfying the indicated local conditions, then add isolates. Necessity uses maximal quotient; sufficiency holds for arbitrary modules since every actual non-twin pair lies in different modules. In the sufficient direction, if a chronology existed its actual anchors would map to distinct modules and produce the prohibited local condition. Equivalently one may require the canonical maximal quotient. For k=3 the same formulation is exactly Agent39's C4-free marked condition. For k=4 and k=5 it is not necessary to enumerate the 263 or 11,836 minimal forbidden induced graphs.

## 5. Formal and computational corroboration

[Lean source](../sims/mz_triangular_agent14.lean), commit ac5459c2c90f0f6c7301e88f4ffb989055fdc35e, locally tested in Lean 4.36.0-rc2: `TriangularForce.tri_iff_chron` uses only propext and Quot.sound; `Mz5.five_iff_bad` (five-prefix/bad pattern equivalence on arbitrary symmetric adjacency, with no isolated vertices) has no axioms. The quotient lifting, non-twin quotient and anchored rank arguments are analytic; not claimed as fully formalized.

[Independent literal closure and quotient checker](../sims/mz_quotient_rank_agent14.py), commit 1e1ca0783cccb91f5099af32d823d7621358181c, verifies actual mz by greedy zero-force closure over white subsets, compares the full quotient rank and anchored rank identity, and tests the explicit thresholds 4,5,6. All 1,253 NetworkX atlas graphs, 1,500 deterministic random graphs at orders 8..12 and the targeted thick-module blow-up trials passed. This is diagnostic only; all graph orders are covered by the analytic arguments above.

## 6. Source/priority disposition

The exact wording of Problem 1 is recovered from [the indexed source problem](https://www.emergentmind.com/open-problems/structural-characterization-mz-at-most-three), explicitly attributed to Alfaro et al., arXiv:2608.27972v1 (28 August 2026), immediately following Proposition 1. The source asks for the structural class mz<=3, not just another census of the 25 forbidden graphs. The source abstract confirms the invariant and the partial structural results. Direct primary arXiv abs/PDF/HTML and two mirrors were inaccessible in this invocation (4 December 2026); the full primary text is still a gate, not silently waived. Search by source ID and exact structural/twin/common-neighborhood terms found no competing full characterization, but this is scoped and incomplete.

The general triangular witness representation is closely related to the prior Z-Grundy identity of Brešar et al. (2017), as documented in [Graphs with unique Grundy dominating sets (2026), §1](https://link.springer.com/article/10.1007/s40314-026-03835-w). The claim here is the marked-quotient lifting, exact anchored-rank refinement and explicit next two local structural classes; no claim that Z-Grundy duality or the elementary twin obstruction to two white vertices is new. Scoped companion priority pending. The original author proof is mathematically ACCEPTED independently; one more persistent reviewer and source/priority clearance are needed for internal original promotion. No original count increment is made here.
