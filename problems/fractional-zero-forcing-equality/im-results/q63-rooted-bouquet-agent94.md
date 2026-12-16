# Rooted fort convolution and arbitrary-size bouquet exclusion

Agent 94, 2026-12-09. Author-level companion to Mojallal Q6.3 (arXiv:2612.08785v1): does Z*=Z imply ft >= Z/2? Independent review and scoped priority check pending. The unrestricted original remains open.

## 1. Exact convolution at a cut vertex

For a finite simple rooted graph H with root v, a trace is a nonempty vertex set satisfying the fort condition at every omitted vertex except possibly v. Type I contains v. A root-free trace is type G (genuine) if it meets N(v) in zero or at least two vertices and type D (defective) if it meets N(v) in exactly one. Form a bouquet of H_1,...,H_m by identifying their roots, all other vertices and edges private to their modules.

Every global fort contains an atomic fort: a single G trace in one module, a union of two D traces in distinct modules, or the union of an I trace in every module. Indeed if the root is selected all restrictions are I. Otherwise each nonempty restriction satisfies the nonroot conditions, and the total neighbor count at the root is not one. If a G trace occurs, retain only that trace; if not, there must be at least two D traces. Conversely each atomic form is a fort. Shrinking preserves disjointness and fractional capacities.

The integer packing number is therefore the maximum over disjoint lists of traces in each module with common number b in {0,1} of I traces, and local G,D counts g_i,d_i, of
    b + sum g_i + min(floor(D/2), D-dmax),
where D=sum d_i and dmax=max d_i. The last expression is the maximum matching of individual defects across distinct modules. The two upper bounds are immediate. If one pile has at least half the total, pair every other item with that pile. Otherwise remove two items from the largest two piles and induct (the maximum remains at most the ceiling of half the remaining total). Couple the I traces as one global fort if b=1. Unused defects may be discarded.

The fractional optimum is exactly the maximum over local nonnegative trace weights with every local vertex load <=1, common I mass R, local G,D masses G_i,D_i, and pairing masses p_ij=p_ji>=0 for i<j satisfying sum_{j!=i} p_ij<=D_i, of
    R + sum G_i + sum_{i<j} p_ij.
Atomic global packings supply these marginals. Conversely split trace masses and pair them between modules according to p_ij. Synchronize I masses by partitioning an interval of length R into the corresponding trace masses in each module; refine all partitions and take the union of trace labels on each common subinterval. This preserves capacities including root load R.

For m>=2 identical modules symmetry gives the single-module formula
    Z*(bouquet) = max (R + m q),    q=G+D/2.
Averaging all local marginals proves the upper bound. Any local feasible vector attains that objective by pairing D/(m-1) between each unordered pair of copies. No integral symmetry is assumed.

## 2. Zero forcing at the articulation

For H_i define A_i,B_i as the minimum number of seeds OTHER than the root with the root initially blue, respectively forbidden and allowed to force. Define C_i,D_i as the minimum number of seeds with root initially white, respectively forbidden and allowed to force. All local vertices must eventually become blue. Then Z of the bouquet is the minimum over:
- root seeded: 1+B_j+sum_{l!=j} A_l;
- root first forced by module i and allowed to force in i: D_i+sum_{l!=i} A_l;
- root first forced by module i and allowed to force in another j: C_i+B_j+sum_{l!=i,j} A_l.

A chronological process has exactly these possibilities (a vertex forces at most once; no actual root force is covered by the allowed cases). Restrict to each module, starting the root blue in modules other than the first source. Each retained force is legal. Conversely if root is seeded, complete all forbidden modules first, then the allowed one. If root initially white, run the source until the root is forced, complete forbidden modules (including the remainder of the source if its root is forbidden), and run the remaining source or target chronology with all external root-neighbors blue before a root force. This realizes each bound.

For identical modules with parameters A,B,C,D,
    Z=m A+delta,   delta=min(1+B-A, D-A, C+B-2A).
In fact A=Z(H-v). This is a reconstruction of the established cut-vertex zero-forcing reduction (Edholm et al., Vertex and edge spread of zero forcing number, maximum nullity, and minimum rank of a graph, LAA 436 (2012), 4352-4372; Row, A technique for computing the zero forcing number of a graph with a cut-vertex, LAA 436 (2012), 4423-4432), not a priority claim.

## 3. Fixed rooted core, arbitrary lengths AND number of copies

Fix a core and private paths as in [the fixed-core theorem](q63-finite-core-agent94.md), with root a core vertex and specified parity of each path. The Q6.3 implication on all bouquets of m>=2 copies of this class with independently varying lengths is decidable by finitely many exact rational LP face calculations and an integer linear arithmetic decision. The set of m for which equality is attainable at any finite lengths is either finite or all integers m>=2.

Proof: rooted signature enumeration omits only the root test and distinguishes I,G,D by root membership and selected-neighbor count. The path capacity and endpoint inequalities from the fixed-core theorem remain exact: the root exception does not affect a private path's internal conditions. Let P be the compact relaxed polytope on nonempty trace signatures with U_v<=1, W_j<=2, W_j-U_a<=1, W_j-U_b<=1. For a saturation set S, restrict to the face F_S given by W_j=2 for j in S, and zero weights on active columns violating the endpoint parity on such paths. Require W_j<2 on paths outside S. Retain the face only if that relatively open portion is nonempty (a rational LP check); the portion is dense in F_S by convex interpolation with one strictly feasible point. Every rational point in the portion lifts at some finite lengths, by the exact path inequalities (choose sufficiently large lengths for unsaturated paths). Every actual packing projects to one such portion. If lengths differ across copies, the averaged local marginals still satisfy the relaxed constraints, and any saturated average path must be saturated in each copy, so parity compatibility survives averaging. Thus the same test captures all choices of lengths and suffices to realize equality using identical lengths.

The ordinary zero forcing number of the assembled bouquet is invariant under further subdivision of already subdivided paths (the prior degree-two subdivision theorem). Compute the local A,B,C,D on the short representative and use Z(m)=mA+delta; this is valid even when computing that representative changes path parities, because the whole graph's Z is length-invariant. For each retained F_S, the objective m q+R never exceeds mA+delta on the open portion by its actual realizability (first rational points, then continuity); hence the inequality holds on its entire closure. At a given m, equality is feasible in the portion iff among vertices of F_S attaining the equality each j outside S has at least one such vertex with W_j<2. Average these vertices; if no paths outside S, one optimal vertex suffices. For each rational vertex the equality m(q-A)=delta-R is either an identity in m, has one rational solution, or has no solution. There are finitely many vertices of finitely many faces. Thus each retained face allows either all integer m>=2 (the identity vertices already meet every unsaturation requirement), or a subset of a finite explicit list of exceptional m. Union over faces proves the assertion.

The rooted disjoint-trace profile set is finite and independent of lengths at fixed parities, by exact pairwise signature compatibility and simultaneous alternating construction in the fixed-core theorem. Each profile is (b,g,d). To test whether the bouquet has at least ceil((mA+delta)/2) disjoint forts, use Section 1: fix b and a possible maximal defect count d0 among chosen profiles, choose nonnegative integer multiplicities x_p summing to m with those profiles, all d<=d0 and at least one used profile of d=d0; choose integer t>=0 satisfying 2t<=sum d*x_p and t<=sum d*x_p-d0. Require 2(b+sum g*x_p+t)>=mA+delta. This is a finite disjunction of linear integer formulas. Existence of an m>=2 with equality possible but this formula false is decidable by Presburger arithmetic, or by finite tests if the equality list is finite. Thus this is a decision for an entire two-parameter infinite class, not a length/number cutoff.

## 4. All same-root bouquets of the A94 near-tight class satisfy Q6.3

Take the labeled six-core graph D={01,02,03,05,34,35}, P={01,02,05,13,24,45} in sorted order, with only path 45 odd and the other paths even. Choose a root at any core vertex or anywhere in the interior of a private path. Form a bouquet of m>=2 copies of any one rooted class (same root type and split parities, but arbitrary allowed lengths independently per copy).

There are 35 rooted core types: six unsplit core vertices; for an internal root replace the chosen path by its two pieces, each either a direct edge (length 1), even private path (represented by length 2), or odd private path (represented by length 3), with the original parity of their sum. The exact replay enumerates all signatures and calculates A,B,C,D on the short representative by exhaustive forcing. Four groups exhaust the possibilities:

- A: core 0, (A,B,C,D)=(2,2,3,3), Z=2m+1. A rational dual gives 2q<=4. Since R<=1, equality would require q=2 and R=1, hence also the two-copy objective 2q+R=5. The supplied exact saturation certificate excludes this target at every finite length.
- B: 20 rooted types, (3,2,3,3), Z=3m-1. A rational dual gives q<=2, so m>=3 has strict Z*<=2m+1<3m-1. The m=2 target 5 is excluded by exact saturation certificates.
- P: four core vertices, (3,2,3,3), Z=3m-1. Each module has disjoint genuine and defective root-free traces, certified by the literal parity compatibility test. Take all m genuine traces and pair the m defects across modules: ft>=m+floor(m/2)=floor(3m/2)>=ceil((3m-1)/2). No fractional assumption is needed.
- C: ten split types, (4,3,4,3), Z=4m-1. Exact dual bounds give q<=3 and 2q+R<=6. Thus for every m>=2, m q+R<=3m<4m-1.

All dual certificates use only the necessary relaxed capacities. For objective coefficients o_i (2q or 2q+R), a nonnegative vector y with y^T A_i>=o_i bounds the objective by y^T b. To exclude the target 5 for 2q+R, a nonnegative y and lambda with 5lambda-y^T b>=2 and lambda o_i-y^T A_i<=H_ji force W_j=2 and permit removal of all parity-incompatible active columns. Finish with a strict dual upper bound <5. These certificates are rational, not floating-point assertions.

Reproduce with Python standard library: python3 sims/q63_bouquet94.py from the problem directory; the adjacent JSON is the literal certificate. PASS A=1,B=20,C=10,P=4,saturation_steps=33. This is an analytic all-size proof plus exact finite certification, covering 21 target-5 exclusions and 10 strict-bound classes. The four P classes are covered by explicit existence of two compatible trace signatures.

## 5. Separate conditional nullity route

If H has k disjoint forts avoiding v and both M(H), M(H-v)<=k, the double bouquet has ft>=2k while its maximum nullity is <=2k-1, by the established cut-vertex minimum-rank formula. This would disprove the separate open weaker inequality ft<=M. Small sparse-graph and exceptional-family searches did not find such a module; they do not prove nonexistence.

Status: Q6.3 remains open, no original-count increment.

## 6. Mixed-bouquet theorem: any number of modules, 50 root types, arbitrary lengths

The same-root restriction is unnecessary. Allow every module independently to be either the near-tight six-core class in Section 4, or the H(p,q) class from the [exact-two manuscript](equality-counterexample-agent32.md): five core vertices, direct edges 01,02,12,03,14, and private even paths 02 and 12, each length at least two. The root can be any vertex of either graph; thus there are 35+15=50 rooted signature classes, with the split-piece lengths treated as in Section 4. All bouquets with m>=2 modules, arbitrary mix and arbitrary private path lengths in these classes, satisfy Q6.3.

We use the exact heterogeneous convolution in Section 1. In a fractional packing let R be the common I mass, q_i=G_i+D_i/2, and e_i=A_i-q_i. Then 0<=R<=1 and global packing weight <=R+sum q_i. All 50 types have a nonempty root-free genuine fort (literal signature existence checked); these yield m pairwise disjoint forts. Type A has no defective signatures.

The following table gives local bounds, verified by the earlier and supplementary exact certificates. The four forcing numbers are on the short representative, which computes the assembled bouquet's Z by subdivision invariance. A, B and C are as in Section 4. P1 is A94 root 1, P2 A94 roots 2,3,4; all P types have disjoint G,D traces. H3,Hc,Hs are the fifteen roots of the H class.

| Type | Count | (A_i,B_i,C_i,D_i) | Necessary local deficiency bound |
|---|---:|---|---|
| A | 1 | (2,2,3,3) | e>=0; 2q+R<5 |
| B | 20 | (3,2,3,3) | e>=1; 2q+R<5 |
| P1 | 1 | (3,2,3,3) | e>=1 |
| P2 | 3 | (3,2,3,3) | e>=1/2+R/2 |
| C | 10 | (4,3,4,3) | e>=1+R/2 |
| H3 | 8 | (3,2,3,2) | e>=1+R/2 |
| Hc | 1 | (2,2,3,2) | e>=max(2/3,1/3+R/2) |
| Hs | 6 | (2,1,2,2) | e>=1/2+R/2 |

The B and A strict inequalities are the exact target-five exclusions of Section 4; if a weight vector exceeded five, scaling would reach five. The other bounds follow from the rational duals on 2q and 2q+R. The supplemental checker also verifies that the unrooted six-core class with its specified parity has no disjoint pair and Z=3; the [one-edit theorem](q63-finite-core-agent94.md) therefore implies its Z*<3 for every allowable length. In particular for every local six-core module, R+G<3 because dropping defective traces leaves a fractional packing of genuine forts.

By Section 2 write Z=sum A_i+delta, where delta is the minimum of 1+B_j-A_j, D_i-A_i and C_i-A_i+B_j-A_j (i!=j). The table shows delta>=-1, and delta<=0 when at least one module is not type A. Equality Z*=Z requires
    sum e_i <= R-delta <= R+1.
Call a module exceptional if its type is not A. If there are at least three exceptional modules, this inequality fails: for R<1/3 each such e>=1/2; for 1/3<=R<1 each e>=2/3; for R=1 each e>=5/6. In all three ranges their sum exceeds R+1. Hence equality requires at most two exceptional modules.

If all modules are A, delta=1, so equality requires R=1 and q_i=2 for every module. This contradicts 2q_i+R<5.

If exactly one is exceptional, write a=m-1 for the A count. For Hc,Hs we have Z<=2m; for H3 its D_i-A_i=-1 also gives Z<=2m. In those cases the m genuine forts suffice. Otherwise the exceptional module is A94 B/P/C. The formula gives Z=2a+3: B/P has delta=0, C has delta=-1. No cross-module defects can be paired, since the A modules have no defective trace. The global fractional weight is at most 2a+R+G_exceptional<2a+3. Equality is impossible.

If exactly two are exceptional, call them high when A_i>=3 and low otherwise. Two low modules give Z<=2m. For one high with A_i=3 and one low: if high is H3 then D_i-A_i=-1; if low is Hs then use C_high-A_high=0 and B_low-A_low=-1. Either yields Z<=2m. The remaining case high A94 B/P and low Hc has delta=0 and sum e>=1/2+R/2+2/3>R, excluding equality. If the high module is C (A_i=4), its e>=1+R/2 and either low type has e>=1/3+R/2, so the sum exceeds 1+R.

For two high modules, if either is C or H3 its e>=1+R/2, and the other high has e>=1/2+R/2. Their sum exceeds 1+R. Thus both must be B or P. If either is B, the sum is at least 1+1/2+R/2, forcing R=1, where the B strict bound makes its e>1; impossible. If both are P, choose their disjoint G,D traces, pair the two defects to make a global fort, and also choose a genuine root-free fort from every A module. These give a+3 disjoint forts, with a=m-2 and Z=2a+5. Hence ft>=ceil(Z/2). This exhausts every mixture and proves the theorem.

Reproduction: python3 sims/q63_mixed94.py (from the problem directory). It replays the earlier 35-class checker, verifies a genuine root-free trace in all 50 classes, the absence of defects in A, the literal base parity obstruction and Z=3, and 38 supplemental rational duals for the four P types and fifteen H types. Expected output MIXED PASS {'P1': 1, 'P2': 3, 'H3': 8, 'Hc': 1, 'Hs': 6}. The result is a certified arbitrary-size, arbitrary-length mixed-module exclusion, not a search cutoff. It does not cover multiple articulation vertices arranged in a tree of modules, non-star coupling, or arbitrary new cores. No original-count increment.
