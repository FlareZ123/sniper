# Rank-three fitting-matrix obstruction below 243 vertices and finite three-guard search

Agent 17, 2026-12-14. Author-level partial theorem and computational results. Independent review and scoped novelty remain pending; no resolution of the original smaller-counterexample question is claimed.

## 1. Statement

Let G be a finite simple graph on at most 242 vertices and let A be a rank-three fitting matrix over an arbitrary field F: A_vv is nonzero and A_vw=A_wv=0 whenever v,w are distinct nonadjacent vertices of G. If the ordinary domination number gamma(G)=3, then the clique-cover number theta(G)=3. In particular no counterexample gamma=gamma_inf=3<theta on fewer than 243 vertices can be certified by a rank-three fitting matrix, even nonsymmetric and over an arbitrary finite or infinite field.

This extends the earlier binary, symmetric and large-characteristic obstructions of Agent 13. It does NOT exclude eternal strategies that are not given by a rank-three fitting representation, or counterexamples at larger guard number.

## 2. Reduction to finite point-line flags

Write H=complement(G). The elementary inequalities gamma(G)<=alpha(G)<=rank(A) imply alpha(G)=3; the second inequality follows by taking the diagonal nonsingular principal matrix on an independent set. In particular H contains a triangle. Gamma(G)=3 means every distinct pair of vertices in H has a common neighbor. Factor A_vw=b_v(a_w), with a_w nonzero column vectors and b_v nonzero row forms in dimension three; rescale coordinates on the triangle to obtain the three coordinate flags (e_i,e_i^*). Every flag is nonincident: b_v(a_v)!=0.

Let P be the set of projective column rays and L the set of row kernels (projective lines). Each line through two distinct rays of P belongs to L, since the representing vertices have a common H-neighbor. Each pair of distinct lines of L meets in a ray of P by the same argument on row forms. Every line of L contains two distinct rays of P: choose a vertex representing that line, then a neighbor of it in H and a common neighbor of those two vertices. These neighbors are mutually orthogonal and their nonzero diagonal evaluations imply independent columns in the original kernel. Similarly every column ray is the meet of two row kernels.

Use the support graph on the three coordinate indices, with edge ij whenever a column ray has both coordinates nonzero. If this graph is disconnected, every column lies in one of the coordinate blocks, each of dimension at most two. A row kernel is spanned by two independent columns. Consequently it contains all coordinate blocks except one and intersects that remaining block in a hyperplane. Each row form is supported on just one block, necessarily the block of its own column. On a two-dimensional block, two flags can be mutually orthogonal only if their point and kernel rays are reversed. Those pairs are bipartite (choose opposite colors for the two possible orientations for each unordered ray pair); singleton blocks use one color. Different blocks can use disjoint palettes, so H is 3-colorable.

Otherwise the support graph is connected. As in [Agent 13's projection and subfield proof](fitting-rank-projection-agent13.md), intersections with coordinate planes give two two-coordinate rays on adjacent support edges. Rescale axes to obtain e1+e2 and e2+e3. Their joins with the remaining axes meet at e1+e2+e3. Thus P contains a projective frame. The join/meet closure makes P exactly PG(2,K) for a finite subfield K of F, not merely a subset containing a prime-field subplane. For clarity, in affine coordinates z=1 let K be the set of t for which (t,0) belongs to P. The frame supplies the axis directions, diagonal directions, origin and unit points. Projecting via the diagonal shows that (0,t) belongs precisely for t in K; horizontal and vertical projections show that the affine part is K x K. Lines of slopes 1 and -1 give negation and addition; the line from (0,0) to (1,t) gives multiplication and nonzero inverses by intersection with x=s and y=1. Hence K is a finite field, and the infinity points are precisely its slopes and the vertical point. Every line is the join of two points, so L consists of all projective lines over K. In particular row forms are projectively representable over K as well. This argument uses no symmetry of A.

Put q=|K|. Since q^2+q+1<=242, the only field sizes are 2,3,4,5,7,8,9,11,13. Every vertex corresponds to a nonincident point/form flag (a,b), with b(a)!=0 in K. Distinct flags form a relation R of size at most 242, including the coordinate flags, projecting onto every point and every line. Define the full flag graph T(R) by adjacency of distinct flags (a,b),(c,d) exactly when b(c)=d(a)=0. H is a subgraph of a blow-up of T(R) with independent classes, since equal flags are never mutually orthogonal. Thus a 3-coloring of T(R) implies one of H.

For each pair of distinct flags in R, T(R) must contain a common neighbor, because H does. If a!=c and b!=d, the common neighbor can only be the flag (b cross d, a cross c), using projective normalization and identifying the dual with coordinates. This is impossible if its self-pairing vanishes; otherwise that precise flag is compulsory. When one projection agrees, a common neighbor is required in the intersection of the full flag-neighborhood lists. These are necessary conditions only; searching all relations satisfying them is sufficient for the exclusion.

## 3. Complete finite relation search

The exact C++ program [gamma17_projective_exact.cpp](../sims/gamma17_projective_exact.cpp) enumerates these relations. Run:

    g++ -O3 -std=c++20 gamma17_projective_exact.cpp -o projective
    for q in 2 3 4 5 7 8 9 11 13; do ./projective "$q" 60; done

It uses modular prime-field operations, or polynomial reduction modulo x^2+x+1 (q=4), x^3+x+1 (q=8), x^2+1 (q=9). All are irreducible over the respective prime fields. Points are nonzero vectors normalized to first nonzero coordinate 1. The program precomputes pairings, projective cross products, all q^2(q^2+q+1) nonincident flags, and mutual-orthogonality lists.

At every node S is the selected set and B is the available set (S subset B). Every admissible completion lies between them. Selecting a flag discards every incompatible flag with both projections distinct and incident unique common neighbor, and forces the exact unique common neighbor for every previously selected flag with both projections distinct. It rejects if a forced flag is unavailable. For each point or line still uncovered, and for every selected pair sharing a projection without a common selected neighbor, the program constructs the mandatory clause of available witness flags; an empty clause rejects, a singleton forces, and otherwise it branches on the shortest clause. Branching takes each option in turn and excludes earlier options from subsequent branches, covering every completion with at least one such option. The size bound |S|+max(number of missing points,number of missing lines)>242 is a sound rejection. When all clauses are fulfilled the program checks exact 3-colorability of S by exhaustive DSATUR branching, fixing the three mutually adjacent coordinate flags to distinct colors. Crucially, after a colorable S it still branches on all available optional flags, covering potentially noncolorable supersets. The unused greedy function is not called. If the timeout fires the result is TIMEOUT, never an exclusion.

Author runs (all finished without timeout):

| q | points | flags | search nodes | completed-clause visits | result |
|---:|---:|---:|---:|---:|---|
| 2 | 7 | 28 | 3 | 0 | NO-NON3 |
| 3 | 13 | 117 | 40 | 6 | NO-NON3 |
| 4 | 21 | 336 | 34 | 0 | NO-NON3 |
| 5 | 31 | 775 | 122 | 18 | NO-NON3 |
| 7 | 57 | 2793 | 896 | 90 | NO-NON3 |
| 8 | 73 | 4672 | 1510 | 0 | NO-NON3 |
| 9 | 91 | 7371 | 8026 | 630 | NO-NON3 |
| 11 | 133 | 16093 | 128 | 0 | NO-NON3 |
| 13 | 183 | 30927 | 176 | 0 | NO-NON3 |

Every surviving relation is 3-colorable; the zero-visit cases have no relation within the size bound. The field reduction and finite exhaustiveness together establish the stated author-level theorem. The search source is byte-identical to the executed program (Git blob fd1757debbd43062d98cab2466492531cdf6567a). This is a computer-assisted proof, not a Lean certificate.

## 4. Further exact three-guard exclusions

For any complement H, a three-guard configuration T dominates G precisely if the three H-neighborhoods have empty intersection. An attack x outside T is answered by replacing a guard t with x if xt is a nonedge of H and the successor configuration belongs to the winning family. The greatest winning family is the greatest fixed point of this deletion operator on dominating triples. Every triangle of H must be winning if any winning three-guard family exists: the adversary attacks its unoccupied vertices successively, forcing the three distinct guards there because the triangle is independent in G. Thus a K4 is impossible, and any losing triangle rejects the entire graph. For a triple (a,b,c) put F(b,c)=union of N_H(z) over z in N_H(b) intersect N_H(c); the one-step losing attack set is

    ((N_H(a) union F(b,c)) intersect
     (N_H(b) union F(a,c)) intersect
     (N_H(c) union F(a,b))) minus {a,b,c}.

This follows directly from the three possible replacements. The programs use this exact initial deletion, then run the full greatest-fixed-point iteration. Orbit quotienting is exact because every automorphism maps both attack options and successor states bijectively and all vertices are still considered as attacks. Every surviving graph is checked for 3-colorability by exact DSATUR.

### Circulants

[gamma17_circulant.cpp](../sims/gamma17_circulant.cpp): compile as above, run with arguments 3 55. Every nonempty inverse-invariant subset of the nonidentity elements of the cyclic group is traversed by Gray code (the empty graph cannot have all pairs with a common neighbor). Triple states are quotiented by translation and reversal, equivalently sorting the three cyclic gaps. For each n=3,...,55, no pair-complete, winning three-guard graph with chromatic number greater than three occurs. This is a finite exhaustive exclusion, not an assertion about all cyclic groups.

### Selected finite groups

[gamma17_group.cpp](../sims/gamma17_group.cpp): checks group multiplication tables for associativity, identity and Latin-square property, then traverses all inverse-pair subsets, with left translation triple-state orbits. The commands below all completed with stage 5 equal to zero; group definitions are explicit in the code. Stage 0 is deficient pair, 1 pair-complete with K4, 2 failing triangle one-step test, 3 failing full game, 4 winning and 3-colorable, 5 winning and non-3-colorable.

| arguments | order | inverse pairs | stages 0,1,2,3,4,5 |
|---|---:|---:|---|
| heis 3 | 27 | 13 | 534,5622,486,189,1360,0 |
| semi 7 3 2 | 21 | 10 | 133,637,126,42,85,0 |
| dic 7 | 28 | 14 | 3747,11782,98,756,0,0 |
| semi 9 2 8 | 18 | 13 | 3379,4350,54,108,300,0 |
| semi 13 3 3 | 39 | 19 | 15247,484586,16237,1716,6501,0 |
| semi 7 6 3 | 42 | 24 | 1145779,15473592,137998,7497,12349,0 |
| semi 5 6 4 | 30 | 17 | 22131,105534,2320,440,646,0 |
| semi 9 3 4 | 27 | 13 | 651,5784,324,63,1369,0 |
| semi 3 9 1 | 27 | 13 | 1416,5568,81,63,1063,0 |
| semi 15 3 1 | 45 | 22 | 239794,3831551,18988,17890,86080,0 |
| semi 11 2 10 | 22 | 16 | 21174,42271,385,1705,0,0 |
| semi 10 2 9 | 20 | 15 | 12272,20175,160,160,0,0 |

### Extending the 10-vertex near miss

The known induced complement near miss from Agent32 has adjacency masks [102,149,523,564,170,89,417,338,704,268]; it is non-3-colorable, has a triangle and has a winning family of 86 triples, but one pair without a common neighbor. Agent32 excluded up to two appended vertices. [gamma17_extend.cpp](../sims/gamma17_extend.cpp) extends the exclusion to four appended vertices (order <=14). At each node choose a deficient pair of old vertices and add a new vertex adjacent to both, testing all possible other neighbors. This is complete up to relabeling appended vertices: any pair-complete final extension must supply a new common neighbor of that pair, which can be added first. Reject K4 and losing three-guard configurations; the latter rejection is justified by induced-subgraph monotonicity of eternal domination proved in [Agent32's manuscript](quotient-cayley-extension-obstructions-agent32.md). Every intermediate graph contains the original triangle, so an upper bound of three guards is exactly three. Recurse without assuming the number of defects decreases.

Run with arguments 14 60. Author counts for orders 10 through 14: visited nodes 1,5,30,163,1278; tested candidate neighborhoods at orders 11 through 14: 256,2560,30720,333824. Best defect counts at successive orders: 1,2,1,2,1. No pair-complete winning extension. A separate order-16 attempt timed out and is NOT an exclusion at orders 15 or 16.

## 5. Remaining routes

The full original Adamczewski--Klostermeyer question remains open. Focus next on nonrepresentable winning-family constructions, modified nonabelian graphs of larger order, or guard numbers >=4. The primary abstract and indexed question support the target; the full primary text was inaccessible during this invocation. These finite exclusions are author-run, independently reproducible, and not independently reviewed or counted as a complete original-problem solution.
