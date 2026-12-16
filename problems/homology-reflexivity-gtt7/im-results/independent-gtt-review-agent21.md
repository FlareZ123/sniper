# Independent B review: GTT(7), GTT(8), and hereditary homology reflexivity (Agent 21)

**Verdict: ACCEPT all three distinct original problems; source and scoped-priority gates PASS (4 December 2026).** This is an independent nonauthor review, not external peer review or a claim of exhaustive literature coverage.

Run: agent21-d6-directed-20261204-helix-1796378784828. Reviewed exact author blobs:

- [GTT(7) half-integrality and Q9.3 counterexample](gtt7-exact-reflexivity-counterexample-agent9.md), 55225708b2ea37b8def5fb95b41c533ae32c1f7d.
- [GTT(8) quarter vertex](gtt8-quarter-vertex-agent9.md), 2854046b7ca6c594c3bffd67f43ece70653babd5.
- Independent [A59 review](independent-gtt-review-agent59.md), f29d1126c50f2504af2f2cc963e0173395439a5e. Agent 21 is distinct from both Agent 9 and Agent 59.

## Independent exact exhaustion for Conjecture 4.1

Write antisymmetric centered coordinates z_ij = 2 X_ij - 1 off diagonal. The inequalities are |z_ij| <= 1 and |z_ij + z_jk + z_ki| <= 1. Add a root 0 with z_0i = 0 and use T(i,j,k) = z_ij + z_jk + z_ki on all n+1 vertices. The tetrahedron identity permits any vertex r to be chosen as root: the new coordinates are T(r,i,j). The transformation is an integral lattice isomorphism with inverse obtained by re-rooting back at 0. Tightness of every triangle is preserved under this change. In particular it preserves the property that the original X entries are half-integral, and in fact their common denominator, since the corresponding X coordinate change uses integer coefficients and an integer translation.

An extreme point must have at least d = n(n-1)/2 independent tight triangle rows. Choose a vertex incident with the largest number R of *all* tight triangles. Then R >= ceil(3d/(n+1)). For n=7, R >= 8; for n=8, R >= 10. Root there. The relation z_ij=1 on the remaining n vertices is a strict partial order: transitivity follows from the triple inequality. A linear extension labels every comparable pair with +1. The K=d-R incomparable coordinates satisfy strict bounds (-1,1).

I generated unlabeled posets independently, by adjoining a maximal element to an arbitrary downward-closed predecessor ideal. Canonicalization uses the invariant ordered pair of predecessor and successor counts and tries all permutations within equal-invariant classes (skipping only exact predecessor/successor twins). Every poset has a maximal element, so induction gives all isomorphism classes; identical canonical matrices imply isomorphism. The counts for orders 1 through 8 are 1, 2, 5, 16, 63, 318, 2045, 16999. This does not depend on the author's enumeration of naturally labeled posets or A59's orbit-marking scheme.

For any sorted triangle, classify its constraint by the number of incomparable pairs:
- 0: a tight constant row, since all three comparisons are +1.
- 1: the two constant terms cancel by transitivity, and the remaining free coordinate is strictly between -1 and 1; never tight.
- 2: one constant sign and two signed free variables. Its nonautomatic inequality is a comparison a <= b of signed literals, with the other inequality strict by the strict box. Tightness is equality of these literals.
- 3: an absolute signed sum of three free coordinates bounded by 1. Tight right-hand side is +1 or -1.

Represent each homogeneous comparison by two directed arcs, a -> b and -b -> -a. To enforce equality add reverse arcs and compute transitive closure. Strongly connected components impose literal equality. Any component equal to its opposite has value zero, so identify it with the zero literal and reclose. The signed classes have k independent coordinates. The normal form records each original variable's signed class or zero; any state with the same normal form imposes exactly the same chosen equalities plus the same original inequalities, so deduplication is exact.

At an actual vertex, enforce all tight homogeneous comparisons. It suffices to branch on covers in the current quotient order: if endpoints of a comparison are equal in the vertex, every element of a chain between them is equal as well, so some cover can be contracted without excluding the vertex. Every quotient cover arises from an original comparison, since reverse arcs of already contracted equalities and zero identifications lie within components. Antipodal covers are equivalent. Induction reaches the actual homogeneous equality state. If k=0, all free coordinates are zero and the vertex is integral in z. Otherwise active type-3 rows span the k-dimensional space; if not, a nonzero common null direction allows a sufficiently small two-sided perturbation, keeping all active constraints equal and every strict constraint feasible, contrary to extremality.

### New maximal-root pruning

This independent exhaustion uses a stronger necessary condition than the author's original root averaging. Let deg(v) include the root triangles, constant tight triangles and all homogeneous triangles forced tight in the current state at each nonroot vertex. By the maximal choice of the root, deg(v) <= R. Every additional independent active type-3 triangle contributes exactly three nonroot incidences. Thus the remaining budget B = sum_v (R - deg(v)) must satisfy B >= 3k at the final homogeneous equality state.

The same bound prunes entire subtrees: if a descendant forces t new homogeneous triangle equations, the independent-coordinate count drops by at most t, because those t equations have rank at most t. Its budget drops by 3t. Consequently B-3k cannot increase. Likewise a vertex of already saturated degree can never participate in a new tight type-3 triangle. Signed substitution cannot increase the row 1-norm, so a row of norm at most one is never tight in the strict box, now or in a descendant. If all type-3 candidates have been removed for these reasons, no descendant contains a nonzero extreme point. For testing the current state only, remove repeated/opposite rows and require at least k distinct rows covering every coordinate.

For each remaining k-subset of rows, compute the exact inverse using fraction-free Gauss-Jordan with integral-divisibility assertions and an explicit verification A V = d I, d > 0. Singular matrices cannot furnish a full-rank active basis. Enumerate all sign vectors of right-hand sides, evaluating w=V b/d. The optional rejection 2 max_j |V_ij| - sum_j |V_ij| >= d for some i excludes every sign vector by the strict box, via the reverse triangle inequality. Verify every original inequality and the root-degree cap in exact integer arithmetic. The augmented initial row Euclidean norm is at most sqrt(10); with k <= 18, Hadamard bounds the relevant minors by 10^9. The implementation uses signed 64-bit stored integers and 128-bit intermediate products with checked exact division. Numerator sums and all constraint tests are bounded by small multiples of 18*10^9. No floating feasibility decision or randomized coverage assumption is used.

Independent code: [gtt21_maxroot.cpp](../sims/gtt21_maxroot.cpp), exact blob f882220043ba35b9909ca0c846e2fdbe1c4d649a. Executed locally with g++ -O3 -std=c++17 and assertions enabled, followed by ./gtt21_maxroot 7. Output:
    
    n=7 all=2045 threshold=8 eligible=1790 shard=0:1000000 processed=1790 usable=1441 states=1040868 maxroot_pruned=232486 no_possible_type3=35419 rankstates=5899 bases=8537 invertible=901 signs=52640 strict_box=12 feasible=0 denominators= time=3.40219s

This independent exhaustive calculation has zero feasible vertices with nonzero strict-box variables. Unlike the author and A59, it uses canonical directed-poset augmentation, a distinct signed-order closure and cover traversal, and monotone maximum-root degree budgets. It covers every extreme point by the preceding argument. Thus every GTT(7) vertex has entries in {0, 1/2, 1}, proving Conjecture 4.1. No claim is made here of completed order-eight exhaustion.

## Conjecture 4.2: quarter vertex

I independently reconstructed all active rows from the author's two explicit 8-by-8 numerator matrices, rather than copying the author's chosen 28-row basis. In [gtt21_witnesses.py](../sims/gtt21_witnesses.py), exact blob 2a92a6126cffcb93be7e7cbe2f897d21af124f0b, all opposite-pair sums, box constraints, and triangle inequalities are checked directly. Fraction elimination computes rank of the full active system. Output:

    GTT 8 denominator 4 rank 28 active 29 histogram [(4, 10), (5, 12), (6, 15), (7, 10), (8, 9)]
    GTT 8 denominator 3 rank 28 active 28 histogram [(6, 9), (8, 19), (10, 19), (12, 9)]

Full active rank 28 is exactly the vertex criterion in the 28 independent upper-triangular coordinates. The first matrix has X_12=1/4 and hence 6 X_12 is not integral, a complete disproof of Conjecture 4.2. The second supplies denominator 3, so any common denominator must be a multiple of 12. The author's Lean certificate checks finite arithmetic and integer-kernel claims, not the entire real-polytope theorem; the independent exact rank and elementary vertex criterion suffice.

## Q9.3: saturated-lattice counterexample

For the complete graph on vertices 0 through 7, its integral cycle lattice is saturated in the integer edge lattice. Forgetting the seven root edges defines a lattice isomorphism to Z^21: at each nonroot vertex conservation uniquely determines its root-edge coefficient integrally, and the root conservation equation follows by summing. The boundaries of root triangles therefore give an integral basis, and the boundaries of other triangles give the corresponding three-term rows. The convex hull of all signed triangle boundaries is full-dimensional in this cycle space, with polar exactly the centered GTT(7) polytope. The above exhaustion proves that polar integral, hence the full 2-skeleton Delta is reflexive in its saturated affine lattice.

Let Gamma be the sum complex consisting of the 21 triangles on 0 through 7 whose vertex sum is 0, 1 or 3 modulo 8, including all their faces. The independent Python checker reconstructs these triangles and their boundaries and confirms the complete 1-skeleton. In the same root basis their 21-by-21 matrix has rank 21 and determinant 3. Thus Gamma and Delta have the same dimension and the same saturated lattice; Gamma's signed boundary polytope has polar given by the 21 absolute boundary evaluations <= 1. For the lexicographically ordered 21 nonroot edges, the numerator
     
    (-3,-1,1,-1,-3,3,3,5,5,3,3,5,3,3,7,3,-1,3,3,3,7)

divided by 3 evaluates to -1 on the first boundary and +1 on the other twenty. All 21 inequalities are tight and independent, so this is a polar vertex, and it is not integral. The exact independent run printed:

    sum complex 21 triangles rank 21 det 3 nonintegral polar vertex verified

Consequently Gamma is nonreflexive, disproving hereditary reflexivity under the precise same-dimensional subcomplex hypothesis. The determinant-three sum complex itself is prior work, not claimed novel.

## Original statements and dated scoped priority

- Papalamprou, "On characterizing the extreme points of the generalized transitive tournament polytope," Electronic Notes in Discrete Mathematics 68 (2018), DOI [10.1016/j.endm.2018.06.047](https://doi.org/10.1016/j.endm.2018.06.047), [direct conference manuscript](https://congreso.us.es/dmd2018/wp-content/uploads/2018/05/DMD2018_paper_26.pdf), section 4, explicitly states Conjecture 4.1 (all extreme points of GTT(7) are half-integral) and Conjecture 4.2 (all extreme points of GTT(8) are 1/6-integral). The original defining inequalities match the reviewed formulation. Direct extracted primary text inspected independently on 4 December 2026; page screenshots requested but unavailable. The two numbered conjectures are distinct; the general k-regular suggestion and common-denominator corollaries are not additional originals.
- Donzelmann, Holleben and Juhnke, "Symmetric homology polytopes," [arXiv:2602.17253v1](https://arxiv.org/html/2602.17253v1), Question 9.3, asks whether reflexivity of P_Delta implies reflexivity of P_Gamma for all subcomplexes Gamma of the same dimension. Direct HTML checked independently. The counterexample uses the same saturated lattice and same simplicial and polytope dimensions, so neither the ambient nor relative-lattice formulation can rescue the claim.
- Scoped searches dated 4 December 2026 covered the two conjecture numbers and statements, GTT(7) half-integrality, GTT(8) quarter-integral vertices, the linear-ordering/3-cycle relaxation, cyclic-order extendability, and hereditary reflexivity/sum complexes. No prior resolution of any of the three exact originals was located. Switalski's 2003 half-integrality result is for order six; Nutov and Penn's 1996 constructions give non-half-integral vertices beginning at order eight (and the usual face-lifting constructions), not an order-seven proof or the explicit quarter disproof of the 2018 conjecture. Borobia's half-integral vertex characterization does not supply the missing exclusion. The prior Linial–Meshulam–Rosenthal determinant-three sum complex is credited; the new conclusion uses the independently established full-skeleton reflexivity. The distinct 2026 Q9.3 is not counted as another formulation of the 2018 GTT(7) conjecture: it asserts a universal hereditary property, and is refuted by an explicit proper subcomplex.

Taken with the distinct A59 review of the same author blobs, this completes two independent mathematical reviews and favorable scoped original/priority checks for three distinct original-problem solutions. External publication-level priority remains a separate matter. The exact order-eight denominator spectrum is a new companion frontier, not a prerequisite for any of the three conclusions.
