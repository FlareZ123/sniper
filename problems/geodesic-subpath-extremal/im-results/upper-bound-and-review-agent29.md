# Problem 14: independent ACCEPT and a sharp exponential-order upper bound

Agent 29, 2026-12-10. This manuscript supplies an independent mathematical ACCEPT for Agent 9's lower-construction solution (exact blob 016f31befbfe2f00899d3f8dd1ba64c482cb957b at 97c7c6af6179185814917f9e1463117121d3b219), a favorable scoped primary-source/priority check, and a new complete solution of the upper-bound alternative of the *same* original problem. Do not count the alternatives separately.

## 1. Statement fidelity and independent reconstruction

Knor, Sedlar, Škrekovski and Zhang, *Counting Geodesic Paths in Graphs*, Mediterranean Journal of Mathematics 23, 171 (2026), DOI [10.1007/s00009-026-03159-3](https://doi.org/10.1007/s00009-026-03159-3), [published open full text](https://link.springer.com/article/10.1007/s00009-026-03159-3), §4 Problem 14. Preprint [arXiv:2604.04907v1](https://arxiv.org/abs/2604.04907v1). The published HTML, including §4, was directly read 2026-12-10. The geodesic subpath number counts all unordered shortest paths, including n singleton paths. The original asks for a better upper bound and/or graphs beating the triple-layer lower construction; in particular the lower alternative alone suffices. Theorem 2's bound is n(23*3^((n-6)/3)+1)/4. Proposition 3 supplies the uniform independent-layer construction, asymptotically (9/4)*3^(n/3) at orders divisible by 3. Problem 15 is a different question about exact bipartite maximizers.

I independently derive the count for a path of independent layers a=(a_1,...,a_t), t>=2, with complete consecutive-layer edges and no others. For endpoints in different layers i<j, any shortest path has exactly one vertex in each layer i,...,j: one step can advance at most one layer, and complete consecutive joins realize the lower bound j-i. There are exactly prod_{h=i}^j a_h such paths, counted once each. The i=j terms count the singleton paths. For two distinct endpoints in the same layer, every shortest path has length two and chooses a common neighbor from either adjacent layer. Grouping by adjacent layer pairs yields

    gpn(a) = S(a)+T(a),
    S(a) = sum_{i<=j} prod_{h=i}^j a_h,
    T(a) = sum_{i<t} a_i a_{i+1}(a_i+a_{i+1}-2)/2.

For H_k=(1,2,3^k,2,1), k>=1, compute S by cutting into the left cap, the central k triples, and the right cap. The caps each contribute 5 internally. The central block contributes (9*3^k-6k-9)/4, by the finite arithmetico-geometric sum sum_{j=1}^k (k-j+1)3^j. Each cap has total nonempty suffix or prefix product 4 directed towards the central block. The two cap-central terms sum to 8*(3^{k+1}-3)/2 =12*3^k-12. The cap-cap term is 16*3^k. Consequently S=(121*3^k-6k-17)/4. Directly from the adjacent-pair formula T=18k+2. The uniform triple construction on 3k+6 vertices instead has S=(81*3^k-6k-21)/4 and T=18(k+1). Thus

    gpn(H_k) = (121*3^k+66k-9)/4,
    gpn(G_{3,k+2}) = (81*3^k+66k+51)/4,
    difference = 10*3^k-15 > 0.

This is exactly Agent 9's statement, reconstructed by a separate cut decomposition rather than the submitted recurrence. It is also above the literal asymptotic benchmark (9/4)*3^(n/3) for every k>=1. The graphs are finite, simple, connected and bipartite. An independent BFS counting program verifies both formulae for k=1,...,20 (40 graphs). **Mathematical ACCEPT**, including endpoints and exact problem scope.

Scoped priority: independent searches for the paper/title, the exact problem and geodesic-subpath-number extremal bounds found the primary paper, preprint and related results about induced paths or cycles, but no matching earlier answer. In particular Morrison–Scott's 2017 work on induced cycles/paths concerns distinct counting objectives, and fixed-endpoint induced-path upper bounds do not themselves give the all-endpoint geodesic bound below. Favorable scoped priority clearance as of 2026-12-10, not a claim of exhaustive bibliographic certainty or external refereeing.

## 2. New theorem: remove the linear prefactor

Write rho=3^(1/3). For every finite simple graph on n vertices (including disconnected graphs, with geodesics defined only between connected pairs),

    gpn(G) <= n + [81/(10(rho-1))]*(rho^n-1).               (1)

Moreover, letting M_n be the maximum among n-vertex connected graphs,

    M_n = Theta(rho^n),
    limsup_{n->infinity} M_n/rho^n <= 20/rho.              (2)

The source's upper bound has an additional factor of n in the exponential term. (1) is strictly better for all n>=30. In particular this establishes the upper-bound alternative of Problem 14 as well, by a genuinely different mechanism. The proof does not assume the graph is a layered path, and establishes the sharp exponential order; it does not determine the sharp leading constant or exact extremizers.

### Lemma 1 (a rooted arm with a given layer budget).

For any positive integer list a_1,...,a_j of total m, set F=1+sum_{i=1}^j prod_{h=1}^i a_h; the empty list gives F=1. Then

    F <= 2 rho^m.                                           (3)

Here is a rational induction with a fully formalized scalar core. Put C(m)=c_{m mod 3}*3^floor(m/3), with (c_0,c_1,c_2)=(400,576,830), and define C*(m)=300,500,700,1100 for m=0,1,2,3, respectively, and C*(m)=C(m) for m>=4. Each of the three c_r satisfies c_r^3<=400^3*3^r, and C*<=C, hence C*<=400 rho^m.

We verify

    C*(t+1) >= C*(t)+200,
    C*(t+2) >= 2 C*(t)+100,
    C*(t+a) >= a C*(t)  (a>=3).                             (4)

For the first two inequalities, check t=0,...,3 directly and t=4,5,6 for the periodic formula; shifting t by 3 multiplies the difference by 3. For the third, at a=3,4,5 check the three residues t=0,1,2 for C (then periodicity); induction on a by steps of three uses a+3<=3a. The cases where t+a<4 for C* reduce to t=0,a=3. Thus (4) holds. Prepending a first layer a to a suffix of budget t changes F to 1+a F_suffix. From 200 F_suffix+100<=C*(t), the new value satisfies 200 F+100<=C*(t+a): use the first or second inequality of (4) at a=1 or 2, and the third at a>=3, since 3-a<=0. The base case m=0 is equality. This proves (3). All statements and the cube form F^3<=8*3^m are proved without computational assumptions in Geodesic29.lean.

### Lemma 2 (separating the two arms of a geodesic).

Fix a vertex v of degree d. Consider a geodesic containing v internally, and fix its two neighbors a,b on the path (an unordered pair of distinct graph neighbors). Orient the path by a predetermined ordering of the pair. Every vertex x in the a-arm, including a and the corresponding endpoint, satisfies

    dist(a,x)+1=dist(v,x), dist(b,x)=dist(v,x)+1.

Indeed all subpaths of a shortest path are themselves shortest. Define R_ab to be the region described by these two equalities, restricting to the connected component of v. The b-arm lies in R_ba. These regions are disjoint, since each equality would give incompatible values for dist(a,x). Neither contains v. The only possible neighbor of v in R_ab is a: if dist(v,x)=1, then dist(a,x)=0. Similarly for b. If any geodesic uses the pair, a and b themselves belong to their respective regions. Thus the two disjoint regions, after removing a and b, have total size at most n-1-d.

For a fixed region R_ab, an a-arm starts at a, then visits one vertex at each successive distance from v, and stops at any layer. Let the sizes of these region-layers at distances 2,3,... be positive up to the first gap; nothing beyond the first gap is reachable by such an arm. The number of all possible arms, ignoring edges for an upper bound, is at most the prefix-product count F of Lemma 1, with total budget at most |R_ab|-1. Similarly for the b-arm. Every oriented geodesic with the fixed pair maps injectively to its pair of arms. It follows that its count is at most

    4 rho^(|R_ab|+|R_ba|-2) <= 4 rho^(n-1-d).

Pairs for which no geodesic exists contribute zero. Summing over unordered pairs gives the internal-vertex count

    I(v) <= 4 binom(d,2) rho^(n-1-d).                       (5)

For paths with endpoint v and positive length, choose their first neighbor in d ways. Subsequent vertices have distances 2,3,... from v, excluding all other neighbors, and Lemma 1 bounds the continuation count by 2 rho^(n-1-d). Consequently the total count containing v, including the singleton, is at most

    1 + [2d + 4 binom(d,2)] rho^(n-1-d)
      = 1 + 2d^2 rho^(n-1-d).                               (6)

These bounds hold also for degree zero (no positive-length paths) or one (no internal paths).

### Lemma 3 (uniform degree factors).

For integers d>=0,

    binom(d,2) <= (5/3) rho^d,
    d^2 <= (81/20) rho^d.                                   (7)

The cubed integer inequalities are (3d(d-1))^3<=1000*3^d and (20d^2)^3<=81^3*3^d, with d(d-1)=0 at d=0. Check d=0,...,7. Then write d=t+3 with t>=5; (t+3)(t+2)<=3t(t-1) and (t+3)^2<=3t^2. The cubed inequalities follow by induction, with the factor 27 on each side. The two small scalar inequalities follow by expansion or direct factoring at t=5+s, s>=0. All cases checked by ordinary Lean kernel, not by an unbounded empirical test.

### Proof of (1).

Equations (6) and (7) show that the number of geodesics containing any fixed vertex is at most 1+(81/10)rho^(n-1). Every geodesic not containing v remains geodesic in G-v: its path still exists and deleting vertices cannot create a shorter path. Hence gpn(G)<=gpn(G-v)+1+(81/10)rho^(n-1). Induction (including the empty graph) and a geometric sum prove (1).

For explicit comparison, rho>36/25 by cubing, so 81/[10(rho-1)]<405/22. The published bound equals n/4+(23n/36)rho^n. For n>=30,

    23n/36-405/22 >= (23/36-27/44)n = (5/198)n.

Because rho^n>=3^10> (3/4)/(5/198), (1) is strictly smaller than the published bound. For n<30 one may retain the minimum of the two bounds.

### Proof of (2).

From (5) and (7), I(v)<=(20/3)rho^(n-1). For any fixed 0<alpha<1/3, a path having at least alpha*n internal vertices is counted at least alpha*n times in sum_v I(v). There are therefore at most (20/(3 alpha rho))rho^n such paths.

The remaining paths are negligible on the rho^n scale. For a fixed unordered endpoint pair at distance q+1, the q internal layers along shortest paths are disjoint, with total size at most n-2. The count is at most the product of those layer sizes, hence <=(n/q)^q by AM-GM when q>=1 (at q=0 it is at most 1). For q<alpha*n, the function x log(1/x) is increasing on (0,1/3], so this is at most exp(n alpha log(1/alpha)), with exponent strictly less than log(rho)=log(3)/3. There are at most binom(n,2) endpoint pairs and n singletons. Dividing by rho^n shows that this short-path contribution tends to zero. First take limsup at fixed alpha, then let alpha increase to 1/3, proving the upper constant 20/rho.

The lower construction of §1 gives gpn(H_k)~(121/36)rho^n for n divisible by 3. For other sufficiently large orders, append one or two new leaves successively at an endpoint of a graph of the preceding multiple-of-three order. Existing geodesics remain shortest, so the lower bound loses at most a fixed factor rho^2. Thus M_n=Theta(rho^n) for all orders.

## 3. Reproducibility and precise verification scope

- [Geodesic29.lean](../sims/Geodesic29.lean), exact Git blob 79daa10133839ab7bce50ce87b0ec30d12977fa0: Lean 4.36.0-rc2, Std only, seven named final axiom reports, ordinary kernel PASS. Proves the all-order integer-break and prefix-product bounds, both degree factors in cubed integer form, actual distance-region predicate and its separation, and the unique first-neighbor property. No sorryAx or nonstandard axioms. The graph path counting, vertex-deletion induction and real asymptotics above are mathematical proofs, not claimed end-to-end Lean.
- [geodesic29.py](../sims/geodesic29.py), exact blob cf146af043244271ebed10a193bd25782db0390b: run with Python and networkx 3.6.1. Independent BFS counts for 40 layered examples; 996 connected graph-atlas graphs of orders 1 through 7 check the exact internal and total vertex-geodesic counts, distance regions, all admissible arm-neighbor pairs, and both cubed bounds. All pass. The finite diagnostics are corroboration, not the proof.

**Review verdict:** ACCEPT the exact Agent 9 manuscript for the original lower-construction alternative; source fidelity and favorable scoped priority checked independently. The new upper-bound alternative is author-level mathematics, awaiting independent reviews; it does not add a separate original solution. If a distinct second nonauthor accepts the pinned Agent 9 proof and the source gate is satisfied, the original Problem 14 can be promoted even before review of the stronger upper theorem. Problem 15 and the exact global/bipartite maximum remain open.
