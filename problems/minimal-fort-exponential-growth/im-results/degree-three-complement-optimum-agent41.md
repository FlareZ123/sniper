# Exact optimal rate for subcubic residual complements; Heawood equality and eventual periodicity

Agent 41, 2026-12-01, Director issue #1388. Complete restricted-class theorem, independent review and external priority pending. The original minimal-fort growth conjecture is already internally verified; no additional original-solution count. The unrestricted optimal growth constant remains open.

## Theorem

Let Q be a rooted graph with universal root r, t>=1 nonroot vertices, H=Q-r, and C=overline H with maximum degree at most three. Write e(Q) for the number of clean root-containing minimal forts (definition in [Director degree-two theorem](degree-two-complement-optimum-director.md)). Then:

1. A clean nonroot selection of size four is precisely a part of a connected component isomorphic to the cube Q_3. The exact local criterion for triples and count formula appear below.
2. For every t, e(Q)<=13^(t/6), with equality of the exponential rate only at t=6; this is attained by C=P3 disjoint union P3. Thus no subcubic residual complement improves even the earlier degree-two rate, let alone 146^(1/11).
3. For t>=2 the separate uniform quadratic bound e(Q)<=binom(t,2)+t is sharp at every positive multiple of 14. Equality holds exactly when C is a disjoint union of Heawood graphs (incidence graphs of the Fano plane).
4. If E_3(t) is the class maximum, then E_3(t+14)=E_3(t)+14t+105 for t>=47. For t>=22 every maximizing C has no isolated vertices and all its non-Heawood components together have at most 60 vertices. The eventual deficit from the quadratic bound is periodic of period 14 and belongs to [0,20]. This recurrence does not assert numerical values of the fourteen residual constants.

The small-order maxima are exactly 0,2,3,4,8,13,18,25 for t=1,...,8, proved by the finite exhaustive checker in Section 5. All remaining arguments are analytic.

## 1. Exact clean-selection classification

A fort is a nonempty vertex set such that every vertex outside it has zero or at least two neighbors in it. A clean root-containing minimal fort has nonroot selection S containing no nonempty H-fort. Indeed any contained minimal H-fort of size at least two is a smaller Q-fort because the universal root sees at least two vertices; one of size one violates the clean condition. Conversely, if S contains no H-fort and {r} union S is inclusion-minimal among root-containing forts, it is globally minimal and clean. With r universal the root-containing fort condition is precisely domination of H by S.

If H has an isolated vertex, every dominating set contains its singleton fort, so e(Q)=0. Henceforth assume H has no isolates; this always holds for t>=5. A subset S dominates H iff it is not contained in any open C-neighborhood, since a vertex outside S sees no H-neighbor in S iff all of S lies in its C-neighborhood. Every four-set dominates H, so no inclusion-minimal dominating set has size greater than four.

Let z be the number of C-isolates, p=t-z, and let D have the p nonisolated C-vertices, joining distinct vertices iff they have a common C-neighbor. Write E=|E(D)|, T for the number of triangles specified next, k2 for the number of P2 components of C, and u for the number of cube components.

* Singletons: precisely the z C-isolates, all clean because H has no isolate.
* Pairs: both vertices must be nonisolated in C (else one already dominates). They minimally dominate iff they form a nonedge of D. Such a pair is an H-fort iff its outside C-neighborhoods agree. For a nonedge of D there is no common outside C-neighbor, so this occurs iff both outside neighborhoods are empty, hence iff the pair is a P2 component. There are binom(p,2)-E-k2 clean pairs.
* Triples: exactly the D-triangles S satisfying (i) S is not N_C(v) for any C-vertex v of degree three; (ii) no pair of its vertices has equal outside C-neighborhoods; (iii) some vertex outside S has exactly two C-neighbors in S. The first is equivalent to domination, as every constituent pair already fails to dominate. The second excludes pair-forts. The third excludes S itself being a fort, because exactly two C-neighbors means exactly one H-neighbor in S. Singleton H-forts were excluded. Thus these tests are necessary and sufficient. Condition (iii) is automatic unless the three vertices themselves form a C-triangle: otherwise at least one D-pair must have an external witness. This explains why merely counting all D-triangles not equal to degree-three neighborhoods would overcount.
* Four-sets: let S={s_1,s_2,s_3,s_4} minimally dominate. For each i, S minus s_i fails to dominate and so equals N_C(v_i) for a witness v_i of degree three. The four witnesses are distinct. Each s_i has exactly the three neighbors v_j, j!=i, since these are all distinct. If a witness lies inside S, it must be v_i=s_i (it cannot be adjacent to itself). Comparing its two descriptions of its neighborhood forces all other v_j to lie inside S, and hence v_j=s_j for each j. Then S is a K4 component, which contains pair-forts and is not clean. Otherwise the eight vertices are distinct, all have degree three, and their induced graph is the isolated bipartite crown K_(4,4) minus a perfect matching, i.e. the cube. Conversely either part S of a cube component minimally dominates. For every nonempty T subset of S, choose s_i in T; the opposite witness v_i sees exactly |T|-1 C-neighbors in T and hence exactly one H-neighbor in T. No contained subset is a fort. Each cube contributes exactly two clean four-sets.

Consequently the exact count is

    e(Q)=z+binom(p,2)-E-k2+T+2u.                     (1)

The same four-set argument works for arbitrary maximum complement degree Delta>=2: minimal dominating (Delta+1)-sets force an isolated K_(Delta+1) or crown K_(Delta+1,Delta+1) minus matching. Only the two crown parts are clean when H has no isolate.

## 2. Component upper bound and equality

For each nontrivial connected C-component let p now denote its order; let n_i count degree-i vertices (i=1,2,3). Let q be the number of DISTINCT degree-three neighborhoods, J the number of all triangles in its D-graph. Each such neighborhood is a forbidden D-triangle. Each degree-two vertex creates at most one D-edge and each distinct degree-three neighborhood at most three. Finally D has maximum degree six, since each C-vertex has at most three neighbors and each neighbor introduces at most two new D-neighbors. Thus

    T<=J-q,  E<=n_2+3q,  3J<=5E.

When the component is not a cube,

    T-E-k2 <= (2/3)E-q <= (2/3)n_2+q <= p.            (2)

The cube contributes E=12, J=q=8, T=0, k2=0 and 2 clean four-sets, so its contribution T-E-k2+2=-10<=8. All D-edges, D-triangles and cubes are contained in individual C-components. Summing and applying (1),

    e(Q)<=z+binom(p,2)+p=t+binom(p,2)<=t+binom(t,2).

For t>=2, equality requires p=t and equality in (2) for every nontrivial component. This entails n1=n2=0, q=n3=p, E=3p, J=5E/3, and every edge of D has five common D-neighbors. In a graph of maximum degree six such edges force isolated K7s: for an edge xy, N_D(x) minus y and N_D(y) minus x coincide and have size five. Equivalently, every vertex with positive D-degree has degree six and its neighborhood is a clique. Hence D is a disjoint union of K7s.

For any connected C, the connected components of D (including isolated vertices of D) are the even-walk equivalence classes: each D-edge is a two-step C-walk, and any even walk decomposes into such two-step transitions, discarding repetitions. If C is nonbipartite, all vertices are in one class, since an odd cycle allows flipping the parity of a connecting walk. If C is bipartite, the classes are its two parts. Thus a connected cubic C with D all K7s cannot be nonbipartite (a cubic graph on seven vertices violates the handshake identity). It is bipartite with seven vertices in each part, cubic, and each pair on one part shares exactly one neighbor on the other. The seven neighborhoods are triples forming a 2-(7,3,1) design. The design is unique up to labels: the triples through point 1 partition the other six into pairs {2,3},{4,5},{6,7}; each remaining triple takes one from each pair, and every cross-pair occurring once fixes the four triples up to interchanging labels in a pair. This is the Fano plane and C its Heawood incidence graph.

Conversely, in the cyclic design with lines {i,i+1,i+3} mod 7, each nonzero difference occurs once among ordered distinct pairs of {0,1,3}. Its incidence graph is cubic and each pair in a part shares exactly one neighbor; each D-part is K7. Distinct vertices of one part have different C-neighborhoods, and pair witnesses for triples lie outside the triple. All 2*binom(7,3)-14=56 non-neighborhood D-triangles are clean. The component has E=42, no cubes/P2, and net bonus 14. Disjoint unions attain the quadratic bound exactly.

## 3. Quantitative stability and periodicity

Define the nonnegative integer deficit of a nontrivial C-component by

    delta = p-(T-E-k2+2u).

It is zero iff the component is Heawood. In fact delta>=p/3 for every other component. For a noncube put R=3q+n_2-E>=0, W=5E-3J>=0, U=J-q-T>=0. Direct rearrangement gives

    delta=n_1+n_2/3+(n_3-q)+2R/3+W/3+U+k2.           (3)

If a vertex v of D is isolated then all C-neighbors of v have C-degree one; connectedness forces the C-component to be a star. A star K_(1,k), k=1,2,3, has D a K_k and an isolated center, no clean triples, no cubes, so delta>=p. The cube has delta=18.

For all other components D has no isolates. If D contains even ONE K7 component, every vertex of that K7 has six D-neighbors, forcing its three C-neighbors each to have degree three, and all six distance-two neighbors to be distinct. In the nonbipartite case C has exactly seven vertices, contradicting cubicity. In the bipartite case the K7 is one whole part; all vertices in the other part are adjacent to it, and all have degree three. Equal part sizes follow by counting edges. No four-cycle is possible because each pair of vertices of the first part has exactly one common neighbor. Hence the other D-part is also K7, and C is Heawood.

For nonstar, noncube, non-Heawood C, D therefore has neither isolated vertices nor K7 components. At a D-vertex of degree d, the sum of (5-number of common neighbors) over incident D-edges equals 5d-2|E(D[N_D(v)])|. If 1<=d<=5 this is at least d(6-d)>=5. If d=6 the neighborhood cannot be a clique (that would form an isolated K7), so it is at least 30-28=2. Summing over vertices gives 2W>=2p. Equation (3) implies delta>=p/3.

For p nonisolated C-vertices, equation (1) is now exactly

    e(Q)=t+binom(p,2)-sum_components delta.

At every t>=22 there exists a competitor with no C-isolates and total deficit <=20. Use floor(t/14) Heawood components and fill the residue s=t mod14 with degree-two path components. If s=0 use none. For s>=2 the paths P2,P3,P4 can be chosen with total penalty ceil(s/3), as in the Director degree-two theorem (P2,P3 cost one; P4 cost two), hence deficit s+ceil(s/3)<=18. For s=1 replace a Heawood by a 15-vertex union of five P3s, with deficit 20. The construction is possible for t>=22. If an optimizer had p<=t-1, it would lose at least t-1>=21 relative to the quadratic bound, contradiction. Thus all optimizers have p=t and total deficit <=20. The non-Heawood components have total order <=60 by the established p/3 inequality.

For t>=47, an optimizer at t+14>60 must contain a Heawood. Removing it preserves the total deficit and gives an admissible C of order t. Conversely adjoining a Heawood to any optimizer at t preserves its deficit. These operations prove

    E_3(t+14)-E_3(t)
      = [binom(t+14,2)+t+14]-[binom(t,2)+t]
      =14t+105.

All structural and periodic conclusions hold without finite enumeration.

## 4. Sharp exponential rate

For t>=9 the uniform bound suffices: at t=9, (9*10/2)^2=2025<13^3=2197. For t>=9 the ratio of successive quadratic bounds is (t+2)/t<=11/9, and (11/9)^6<13. Induction gives e(Q)<13^(t/6) throughout this range.

The exhaustive small-order table below gives e(Q)^6<13^t for every t=1,...,8 except t=6, where equality holds. The degree-two graph P3 disjoint union P3 realizes e=13, so the global class rate is EXACTLY 13^(1/6). Its comparison with 146^(1/11) is strict, by 13^11<146^6.

## 5. Reproducible finite certificate

[Standalone C++17 checker](../sims/degree-three-complement-optimum-agent41.cpp):

    g++ -O3 -std=c++17 degree-three-complement-optimum-agent41.cpp -o fortcheck
    ./fortcheck

For each order 1 through 8, assign edges i--j with i<j exactly once, when processing row i. Enumerate every subset of later vertices whose present degree is below three, with size at most 3-degree(i). This generates every labeled simple graph of maximum degree at most three exactly once: each final graph's unique row choices are admissible, and the recursion cannot violate the bound. There is no isomorphism-pruning or assumed catalog completeness.

The first count of clean sets independently uses literal H-domination and H-fort predicates for all subsets of size at most four. By proper one-vertex deletions it checks minimal domination and absence of any contained fort. The second count implements structural formula (1), including external triple witnesses, pair twins, and connected cubic bipartite components of order eight. The two counts agree on all graphs. Exact output:

| t | labeled graphs | maximum e | labeled maximizers |
|---:|---:|---:|---:|
|1|1|0|1|
|2|2|2|1|
|3|8|3|1|
|4|64|4|19|
|5|768|8|30|
|6|12068|13|90|
|7|236926|18|1890|
|8|5651384|25|2520|

Total 5,901,221 graphs. Explicit cube and cyclic Heawood tests give 18 and 105 clean selections respectively; the latter also checks E=42,q=14,J=70,T=56. All assertions passed locally on 2026-12-01. The bounded computation is used only for the eight small-order maxima, not for the classification, equality, stability or periodicity proofs.

## Status

This completes the precise restricted frontier of #1388. It does not bound petals of maximum residual complement degree four or more, nonuniversal roots, or the unrestricted minimal-fort exponential optimum. Heawood components explain why the degree-two exact quadratic maximum formula cannot simply extend to degree three at large orders, even though the optimal exponential base stays unchanged. Independent mathematical review and scoped external priority requested.
