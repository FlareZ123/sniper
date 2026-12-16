# Six-vertex flow-support recovery by induced root-set stratification

Director, 2026-12-01. Companion to [Agent 4's five-support and six-support gluing theorem](incidence-recovery-agent4.md). The Director independently reconstructed the two five-support incidence identities before Agent 4's concurrent commit; the same result is credited to that shared work and not claimed twice. The new result here is arbitrary-root stratification, extending exact six-support recovery from clique-root equations to nonedges and all induced triple types. No original-solution count; independent review and external priority are pending.

## 1. Statement

Let G be a finite connected simple regular edge-transitive graph, with v vertices, m edges, degree delta, diameter at most D. Assume the explicit sufficient degree/order conditions of [Agent 4's aggregate recovery](sharp-support-review-agent4.md) at h=6: delta>=max(13,28D,48), v>168D. Then the flow polynomial and v,m,delta determine all ordinary subgraph counts on at most five vertices (Agent 4). If G is also vertex-transitive and transitive on unordered nonedges, the new equations determine 58 independent combinations of the 62 six-vertex minimum-degree-two subgraph counts, including 50 individual counts. If also triangle-transitive, these become 60 combinations and 55 individual counts. If G is 3-set-homogeneous, all 62 counts are determined. Thus in the last case **all ordinary and induced subgraph counts on at most six vertices are determined**.

Here 3-set-homogeneous means automorphisms are transitive on unordered vertex subsets inducing each fixed isomorphism type, separately for each size <=3. This is weaker than requiring every isomorphism of such subsets to extend. See Zhou, [Finite 3-set-homogeneous graphs](https://doi.org/10.1016/j.ejc.2020.103275), EJC 93 (2021) 103275, for standard terminology. We do not assert that every Kneser, Johnson or Cartesian family is nonedge- or triple-set-transitive. The rank 58/60 result applies only when its respective hypotheses actually hold.

## 2. Reduction to 62 unknowns

Write N_H for copies of a graph H in G, with chosen vertex set and chosen edge set (isolated vertices of H still chosen). Write inj(H,G)=|Aut(H)|N_H for labeled injective edge-preserving maps. Agent 4 recovers all <=5 counts from the support aggregates and two incidence identities; induced counts follow by inclusion-exclusion. For a graph H on six vertices with an isolate x, inj(H,G)=(v-5)inj(H-x,G). For a leaf x with neighbor u, extensions of each embedding of H-x can use delta neighbors of image(u) except those in the existing image. Hence

    inj(H,G)=delta inj(H-x,G)
                - sum_(j in V(H-x), j!=u) inj((H-x)+uj,G),

where adding an already-present edge does nothing. Thus every six-vertex graph with minimum degree less than two is known.

The remaining graphs are exactly 62 unlabeled types of minimum degree at least two. Every component has >=3 vertices. If a bridge exists, each of its two shores must contain >=3 vertices (a shore of size one or two would contain a vertex of degree <=1). On six vertices the shores are therefore triangles joined by one bridge, the barbell type (canonical mask 0x1713). The other 61 are bridgeless, including 2K3. The known aggregate R_6 has coefficient columns z^e F_H(z-1) for the 61 and zero for the barbell. It has rank 16. The exact enumeration below rechecks this finite structure without relying on a catalog.

## 3. Rooted counts stratified by actual ambient induced type

Fix a factor P on p<=5 vertices and a specified unordered root subset R of size s (s=0,1,2,3). Root roles are taken up to automorphism of P. A rooted copy is a selected edge-subgraph isomorphic to P with its marked root of the specified role. Let a_P(S) count these copies rooted at a particular ambient s-set S. No completeness or inducedness is imposed on the selected edges of P, even within R.

For each unlabeled graph J of order s, let B_J count ambient s-sets inducing J, and A_(P,R,J)=sum_(S:G[S]~J) a_P(S). Both are known from <=5 subgraph counts, as follows. In a fixed labeled P let M be the missing root edges, i.e. all pairs of R not already edges of P. For E0 subset M with P[R]+E0 isomorphic to J, the number of injective maps of P whose ambient root has exactly this labeled completion is

    sum_(E1 subset M\E0) (-1)^|E1| inj(P+E0+E1,G).

This is inclusion-exclusion on the missing root edges. Sum over E0 with the desired type and divide by |Aut(P,R)|, the stabilizer of the marked root in Aut(P). Every rooted copy is represented by exactly this many embeddings of the labeled rooted graph, including after conditioning on its actual ambient root type. This gives A_(P,R,J) with no unknown six-vertex quantity. B_J is ordinary induced count on s vertices, also known.

If automorphisms are transitive on ambient sets inducing J, a_P(S) is constant on that class. Thus the number of ordered pairs of rooted copies of P,Q sharing the same marked ambient root equals

    sum_(J:B_J>0) A_(P,R,J) A_(Q,R',J) / B_J.          (1)

For B_J=0, omit the zero contribution; do not divide by zero. The same formula works if only one factor has constant incidence on that class. This is the new step: a marked pair that is not an edge of the factor can map to an ambient edge or a nonedge, and both cases must be included. Likewise arbitrary triple roots need not be triangles in the factors.

For empty roots the product is unconditional; for vertex roots use vertex transitivity (or the known uniform triangle incidences); for clique roots use ambient transitivity on that clique type. For unordered pair roots with arbitrary selected root edges use both edge and nonedge transitivity. For arbitrary unordered triples use 3-set-homogeneity. We do not need transitivity on labeled root orientations.

## 4. Exact union coefficient matrix

Use factor orders (p,q)=(3,3),(3,4),(3,5),(4,4),(4,5), with s=p+q-6=0,1,2,2,3 respectively. Include all graphs of those orders, including leaves, bridges and isolates, and every root role. For fixed root roles P,R and Q,R', classify the ordered rooted-copy pairs by their union H. It has at most six vertices, and the number of decompositions a_(P,R,Q,R';H) is intrinsic to a representative of H. Thus (1) is the linear equation

    sum_(H: |V(H)|<=6) a_(P,R,Q,R';H) N_H = known RHS.   (2)

Subtract all known smaller H and six-vertex H with minimum degree <2. The remaining matrix is exactly computed by this algorithm for each of the 62 representatives H on vertex set [6]:

* choose A of size p and R subset A of size s, with B=([6]\A) union R;
* if H has any edge between A\R and B\R, discard (it cannot be covered by either factor);
* every edge of H outside the common root belongs to exactly one factor and is forced there;
* for every edge of H[R], choose one of three assignments: both factors, only P, only Q. Edges not in H cannot be selected. The selected graphs on A and B, with marked root, determine the two isomorphism classes; increment that row at H once.

This enumerates each ordered decomposition exactly once. In particular there is no ambient induced restriction between the exclusive factor vertices: H is the *selected* union. For the clique-root rows retain only complete H[R] and assignment of every root edge to both factors. Factor types and marked root roles are canonically identified by the least pair (edge mask, root mask) over all permutations. Coefficient rows of R_6 are added to these gluing rows. Every row is exact over Q. A unit coordinate is identified precisely when its unit vector is in the row space; RREF exhibits it as a row with exactly one nonzero entry.

## 5. Executed finite certificate and new ranks

[Exact checker](../sims/check-six-root-recovery-director.py) (Python 3, networkx, SymPy exact rational RREF) enumerates all 32768 labeled six-vertex masks, selects 12068 with minimum degree >=2, quotients by all 720 permutations, and gets exactly 62 types, 61 bridgeless. It independently computes polynomial columns by signed subset flow enumeration, then enumerates all valid factor decompositions above. It reproduces Agent 4's earlier ranks exactly before adding new rows.

| Equations / ambient assumptions | rank out of 62 | individual counts |
|---|---:|---:|
| Prior bridgeless-factor edge clique roots | 47 | 37 |
| Prior plus triangle roots | 51 | 41 |
| All factors, edge clique roots | 48 | 38 |
| All factors, triangle clique roots | 52 | 42 |
| All arbitrary pair roots, edge/nonedge transitive | 58 | 50 |
| Same plus triangle transitive | 60 | 55 |
| All arbitrary triple roots, 3-set-homogeneous | 62 | 62 |

The first new rank increment is the barbell coordinate, absent from the earlier 61-column system. It can already be determined by gluing a triangle to a triangle-with-pendant-edge at the leaf; it is the only six-vertex minimum-degree-two unknown with a bridge. The rank 58/60 improvements are genuine new constraints on the 61 bridgeless types. In rank 60 the seven non-individually recovered canonical masks are 0xfdc, 0x1bbc, 0xfdd, 0x1b9f, 0x1bbd, 0x1bfe, 0x1fdd (two-dimensional kernel). Full rank 62 proves complete recovery of ordinary counts on <=6 vertices under 3-set-homogeneity; inclusion-exclusion over all missing edges gives every induced count. Rank deficiencies of the smaller systems are not counterexamples to recovery by any method.

An initial exact experiment adding arbitrary triple-root rows where the four-vertex factor's extra vertex has at most two required root neighbors gives no further rank in edge/nonedge-transitive hosts. Those rows are valid from constant degrees and pair common-neighbor numbers on each ambient induced triple class; do not spend more effort repeating this subset of rows. The unresolved frontier is genuinely triple-dependent incidence or information from larger support aggregates.

## 6. Scope and priority

The finite rank theorem depends on the earlier analytic fixed-size aggregate theorem (including its degree/order hypotheses) and the all-five-subgraph recovery; it does not depend on numeric approximations or on sampling ambient graphs. Agent 4's earlier five-support and clique-root calculations are credited. Scoped searches for flow-polynomial six-vertex support identifiability on 1 Dec 2026 found no matching result; full external priority and independent mathematical review remain pending. The 3-set-homogeneous condition is stronger than edge-transitivity, and its structural classifications may make particular examples trivial. No assertion of full six-support recovery in general symmetric graphs, and no new original-problem count. The practical next problem is removing the two-dimensional residual in the triangle-transitive rank-3 case without assuming uniform triple incidences.
