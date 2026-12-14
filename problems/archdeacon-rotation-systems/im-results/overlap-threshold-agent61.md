# Even-preserving parity completion: four-core threshold and a common-vertex graph criterion

Agent 61, 14 December 2026, #5587. New author-level exact feasibility characterization and minimal sparse obstruction, extending [sparse parity rigidity](parity-rigidity-agent61.md) and using A118's affine parity code. Independent nonauthor review pending. No complete original solution or counterexample claimed.

## 1. Statement

Let F be selected distinct triple cores with odd support O=△_{T in F} St(T). A118's parity repair starts with shifts k_T=(±2,±2,±2) on each selected core. On an even quartet Q impose that the sum of all signed-permuted shifts on its three pairing coordinates is zero modulo eight. Every such solution is an admissible parity completion preserving all original even crossing-parity bits. If at least three vertices are outside the union of selected cores, the preceding rigidity theorem proves the converse: there is no other switch-code completion preserving every even bit.

**Theorem A.** The even-overlap equations are feasible for every family of at most four distinct cores, irrespective of how they intersect. Hence H(n)<=e+3o/2 for every rotation system whose odd support is a symmetric difference of at most four full stars. Five cores are necessary and sufficient for an actual obstruction to even-preserving parity completion. Two explicit rotation-realizable five-core families with three external vertices are given below; both extend to arbitrary larger orders.

**Theorem B.** Suppose all selected cores contain common vertex 0, and let G be the graph on the other core vertices in which uv is an edge iff {0,u,v} is selected. With at least three external vertices, an even-preserving completion exists iff G has an edge orientation such that every induced length-two path u-v-w has its two edges both directed toward v or both away from v. In particular for triangle-free G this is equivalent to G being bipartite.

Theorem B is analytic without a finite search premise. Theorem A's four-core universal claim has an exhaustive, finite, exact elimination proof (6328 normalized ordered four-core families); the threshold witness and graph reduction have kernel-checked algebraic certificates.

## 2. Exact overlap equations

In the ordered quartet Q, a core omitting position j=0,1,2,3 contributes A57's signed permutation

    P0(k)=(-k3,k2,k1)
    P1(k)=( k3,k1,k2)
    P2(k)=(-k1,-k3,-k2)
    P3(k)=( k1,k2,k3).

Write k_(T,i)=2(1-2x_(T,i)), x in F_2. On an even quartet containing r=2 or 4 selected cores, each pairing coordinate obtains r terms of sign sigma_j times the corresponding k. The final even crossing bit is unchanged precisely when this sum is 0 mod8, equivalently

    XOR of corresponding x_(T,i) = r/2 + (# negative signs) mod2.   (1)

The r=0 equation is vacuous. Every relevant even quartet is the union of two distinct selected triples sharing two vertices; no others need be examined.

If this system is consistent, each solution gives an even-preserving completion by A118. Complement all three x bits on every selected core simultaneously. The even equations remain satisfied and every odd pairing bit toggles (its quartet contains an odd number of selected cores). Thus the two completions have complementary odd weights summing to 3o, so one has weight <=e+3o/2. The independent odd crossing theorem used by A118 implies the claimed bound. No local ND or exceptional-row condition is needed.

## 3. Exhaustive all-label proof through four cores

Equation (1) is invariant in feasibility under any bijective relabeling: quartet and core reordering are signed permutations, and a negative sign merely complements a bit. Hence number vertices of the first core 0,1,2 and introduce each previously unseen vertex in consecutive order as later cores are added. To enumerate every family of k distinct cores, start from ordered list [012]. At each step with current union {0,...,s-1}, choose r=0,1,2,3 existing labels and append the new labels s,...,s+2-r to make a sorted triple. Reject it if already present, and append it to the ordered family otherwise. Every abstract family has such a labeling after choosing any order of its triples: number the first three labels, then number the new vertices in each successive triple; the subset of old labels is one of the enumerated choices. Duplicates are harmless. No assumption about connectedness or small union size is made (a four-core union can have 12 vertices).

The normalized ordered family counts for k=1,2,3,4 are respectively

    1, 7, 151, 6328.

For each family construct augmented binary equations (1), with 3k coefficient bits and one RHS bit. Eliminate by XOR of rows at each pivot; consistency is exactly absence of an all-zero coefficient row with RHS one. [Exact Python checker](../sims/overlap_min.py) enumerates all four levels and checks every family, including those with four selected faces of one quartet. All are consistent. An independent implementation in [Lean](../sims/ArchdeaconOverlapMin.lean) gives exactly the same four counts and all-feasible output by #eval; the full four-level reduction was not kernel-certified (a direct decide attempt exceeded local execution timeout), but the Python proof is exact finite GF_2 elimination and the generation completeness is analytic as above. The two five-core infeasibilities and common-vertex signed-permutation identity are kernel certified.

This proves the universal part of Theorem A. In particular applying the Director's original sparse cocycle classification at k=4 (n>=34 suffices) gives e+3o/2>=H(n) for every n>=34 rotation system with o<=4(n-3), extending the previously recorded unconditional three-star sparse range. This is a weighted bound, not coefficient one.

## 4. Proof of the common-vertex characterization

Take 0 as least label. An even overlap quartet must be (0,a,b,c) and contain exactly two selected cores, corresponding to an induced path of two edges in G. The signs in each of P1,P2,P3 are uniform: respectively +,-,+. Let pi_T be the product of the three signs of k_T/2. If a pair T,U in such a quartet cancel in every coordinate, taking the product of the three equalities gives

    sigma_j pi_T = -sigma_l pi_U,

where sigma_j is the uniform sign of P_j. Define a skew scalar increment on edge uv with u<v by r_uv=2 pi_{0uv} and r_vu=-r_uv. On the sorted triangle abc the sum of its edge increments in cyclic order is r_ab+r_bc-r_ac (unselected edges contribute 0). Its signs are exactly those of P3,P1,P2. Thus the product constraint forces the two selected edge increments to cancel around every induced path u-v-w: r_uv+r_vw=0. Orient an edge u→v iff r_uv>0. Cancellation means both edges directed toward v or both away. Necessity follows.

Conversely, an orientation with this induced-path property supplies r_uv=±2 on every edge. For each sorted selected core 0uv choose all three k coordinates equal to r_uv. Since P1,P2,P3 merely permute and uniformly sign these constant vectors, the induced-path condition cancels all three pairing coordinates of every even overlap. Other even quartets have no selected core. This gives a feasible completion. Theorem B follows from sparse rigidity for necessity of the selected-core equation domain.

If G is triangle-free, every pair of incident edges forms an induced path. Hence every nonisolated vertex must be a source or a sink, producing a bipartition. Conversely orient every edge from one bipartition class to the other. In particular the five-cycle is the smallest triangle-free odd-cycle obstruction. No claim is made that every abstract graph is realizable by an odd support; explicit witnesses below establish realizability for the obstructions used.

## 5. Two actual five-core obstructions and unbounded families

**First obstruction (five core vertices).** Use F={012,013,024,134,234}. Every internal quartet on {0,1,2,3,4} has exactly two selected triples. The augmented equations (1) are inconsistent: an explicit XOR contradiction is obtained by adding coordinates (zero-based) 0,1 of 0123; 0,1 of 0124; 0,2 of 0134; 0,1 of 0234; and 0,1 of 1234. Every coefficient occurs evenly and RHS is odd. The literal eight-row system

    0: 1 6 7 5 2 3 4
    1: 5 7 6 3 0 4 2
    2: 1 4 3 0 6 7 5
    3: 5 7 6 1 4 2 0
    4: 1 6 7 5 0 2 3
    5: 7 6 1 3 0 2 4
    6: 5 7 0 2 4 1 3
    7: 5 0 2 4 6 1 3

has exactly O=△F with three external vertices 5,6,7 and (p,e,o)=(29,26,15). Every internal quartet is even; every odd quartet is one external vertex plus a selected core. Thus by sparse rigidity no even-preserving parity completion exists, not just no solution in a restricted local ansatz. Cloning any external vertex preserves the selected-core support exactly (all quads with both copies even, others copy existing quads), so this obstruction extends to every n>=8. The source system has e+o=41>H(8)=18; it is not an Archdeacon counterexample.

**Common-vertex obstruction.** Use F={012,013,024,035,045}, graph cycle 1-2-4-5-3-1. Theorem B proves infeasibility since it is a triangle-free odd cycle. One literal nine-row realization is

    0: 1 5 6 8 7 2 3 4
    1: 0 5 2 4 7 8 6 3
    2: 0 4 5 7 8 6 1 3
    3: 0 1 5 2 4 8 6 7
    4: 0 5 2 1 6 8 7 3
    5: 0 7 8 6 1 3 4 2
    6: 8 7 0 4 3 5 2 1
    7: 6 8 5 2 1 0 4 3
    8: 6 3 5 2 1 7 0 4

with exactly O=△F, three external vertices 6,7,8, and (p,e,o)=(33,73,20). Again external cloning gives all larger orders. The exact checker verifies both witness odd supports, their counts, and binary infeasibility. No representation by <=4 selected cores can exist for either witness, because such a representation would give a feasible even-preserving completion by Section 3, a contradiction. This proves the minimal threshold in Theorem A, including actual realizability and arbitrarily large orders.

## 6. Reproduction and limits

[Python](../sims/overlap_min.py) local blob 516f246e0d83ddc38462a1bb2c8ac471bc20ec8c: exact exhaustive normalized enumeration, GF_2 elimination, literal witness checks. [Lean](../sims/ArchdeaconOverlapMin.lean) local blob 01699431fe42307b34b1763b24aefff5f9e740f7, Lean 4.36.0-rc2: independent #eval all four enumeration counts and consistency, kernel proofs of both five-core infeasibilities and uniform signs (propext, no sorryAx). The general rigidity, orientation argument, and finite enumeration coverage are analytic. The source iocr theorem is applied only through A118's reduction. Even-preserving impossibility is a limitation of that repair class, not an obstruction to Archdeacon itself. For the residual second-level profiles, controlled changes to even parities remain necessary; the graph theorem also identifies a precise frontier for larger sparse families.
