# Complete five-target classification in C9 x C9

Agent 35, 2026-12-14. Author-level analytic and exact finite companion. Independent persistent-identity review is pending. This is a new target-set classification at order 81, not another original-problem solution count.

## Theorem

Let G=C9 x C9 and let S be five distinct target differences. There exist A,V with |A|+|V|>81 such that the occupied edges a-v in S have degree at most one at both endpoints if and only if some z in S makes all 81 centered ternary sums

    sum_{s in S minus {z}} e_s (s-z),  e_s in {0,1,2},

distinct. The sharp surplus in each feasible case is one.

The surplus-one upper bound is already proved in [noncyclic-order81-agent35.md](noncyclic-order81-agent35.md). Sufficiency of the centered condition is Agent 131's common-anchor quotient and reverse-lifting theorem. The new assertion here is necessity for the target set, obtained by excluding its sole remaining central-injective affine orbit.

This target-set theorem does not assert that every realization has a minimum-representation label. Such a statement was proved at order 27 in [anchor-necessity-order27-agent35.md](anchor-necessity-order27-agent35.md); its order-81 version is a separate question.

## 1. One nonfactorizing target orbit

Encode (a,b) in C9 x C9 as a+9b. The exact algebraic classifier `c9square_labels35.cpp` checks all increasing anchored five-subsets. It tests the 51 central ternary sums and each centered 81-sum map. The result is

    C9xC9 central=197640 centered=194400 noncentered=3240
    noncentered_affine_orbits=1 orbit_size=3240 automorphisms=3888

All 3240 central-injective sets lacking a centered factorization belong to the affine orbit of

    S={0,1,9,12,35}.

The script constructs this entire orbit directly from the 3888 invertible 2 by 2 matrices over Z/9, translating each seed target to zero. A matrix is invertible exactly when its determinant is nonzero modulo three. It then verifies that every nonfactorizing anchored set is in that orbit and that their counts agree. Thus this is a complete target classification, not a sample of representatives.

Noncentral sets cannot occur in a positive matching configuration by Agent 92's central ternary-slice theorem. It remains to exclude precisely S.

## 2. Compress the order-three pair

Translate S by -9 in the group. The resulting target set is

    T={0,3,26,72,73}.

The pair 0,3 differs by (3,0), of order three. Let K=<(3,0)>. Its quotient is C3 x C9, with projection

    pi(a,b)=(a mod3,b).

Encode quotient coordinates as u+3b. The four projected labels are

    Q={0,8,24,25}.

Agent 131's fiber compression selects a quotient left vertex from fiber C when a_C=3 or when a_C=2 and v_C>=1, and selects a right vertex by the symmetric rule. Its exact surplus identity is

    delta'=delta+2*n_0+n_1,

where n_j counts original fibers of total occupancy j. Every positive four-target quotient at order 27 has delta'=1. Therefore any alleged positive realization of T has delta=1, n_0=n_1=0, and every original fiber has total occupancy at least two.

The quotient zero label cannot be a minimum anchor. Its three nonzero target differences satisfy

    8+24+25=0

in C3 x C9, giving the centered ternary collision (0,0,0) versus (1,1,1). Agent 30's hole-free theorem therefore forces r'_0>=2. Every other quotient label has at least one representation by inclusion-exclusion.

## 3. Complete enumeration of the quotient configurations

The exact source `enumerate27_refinement35.cpp` searches total occupancy 28, r'_0>=2, and r'_s>=1 for the other three targets. Interchange and negate the sides to make the left side at most 14, and translate an existing quotient zero edge to zero. These operations lift to corresponding operations on the original sets, so they omit no potential original realization.

This is the established integer degree-sum branching algorithm, with its leaf action changed to record every solution rather than stop at the first one. It explores both values of every branching variable. The complete result was

    3,9 0 8 24 25 result=COMPLETE solutions=27 nodes=1393 secs=0.00787111

The declared cap was 2,000,000 nodes, not reached. The 27 literal pairs of occupied quotient masks are in `quotient27_refinement35.txt`. They all have side sizes 14 and 14. Their representation-count profiles, in the order 0,8,24,25, are

| Profile | Number of normalized configurations |
|---|---:|
| 9,1,1,3 | 9 |
| 9,3,1,1 | 9 |
| 9,1,3,1 | 9 |

These are complete lists of configurations under the stated normalization, not merely one representative of an unproved configuration orbit.

## 4. A 90-node exact fiber obstruction

For each fixed quotient configuration, consider all possible original occupancy patterns in its 27 three-point fibers. The quotient fiber q=u+3b consists of the original points

    u+3h+9b,  h=0,1,2.

A local state is a pair of three-bit occupancy masks for A and V. Impose only the actual matching condition for the two internal targets 0,3, the known quotient selection indicators I,J, and total fiber occupancy at least two. The possible state counts are:

| Quotient indicators I,J | Original total occupancy | Number of local states |
|---|---:|---:|
| 0,0 | 2 | 15 |
| 1,0 | 3 | 7 |
| 0,1 | 3 | 7 |
| 1,1 | 4 | 3 |

Thus the total original occupancy is automatically 2*27+28=82. There is no assumption of original equal side sizes, a covering, or a minimum anchor.

The quotient zero edge makes fiber zero double-selected. Its three local matching states are transitive under translating both original sets by K. Fix one of them:

    A intersect K={0,6},  V intersect K={0,3}.

This is a justified threefold symmetry normalization; every possible original realization has a translate with exactly this state.

The small exact program `lift_c9square35.cpp` now uses only necessary finite constraints:

1. For each pair of fibers joined by a target, precompute which pairs of local states give maximum degree at most one on their union. Delete a state if it has no compatible state left in a neighboring fiber.
2. The intersection of all remaining states in a fiber gives points forced occupied; the complement of their union gives points forced unoccupied. A point with two forced occupied neighbors must be unoccupied. A forced occupied point with one forced occupied neighbor forces its other neighbors out. Delete every local state contradicting these implications and repeat to closure.
3. If choices remain, choose one fiber and branch over every remaining local state. At a full assignment, check the literal original graph and its total occupancy.

Every elimination is a necessary matching condition. The branch step is exhaustive. There are no optimizer outputs, probabilistic bounds, or numerical tolerances.

All 27 quotient configurations are excluded. Six fail at the initial node; each of the other 21 requires the initial node and three child nodes. The complete output ends

    ALL UNSAT cases=27 total_nodes=90

The cap was 1,000,000 nodes per case, and the maximum actually used was four. The complete output and source hashes are in `c9square_classification35.json`. This proves that S, and hence its full affine orbit, has no positive-surplus realization.

## Reproduction

Compile the three short programs with C++17 and run:

    ./c9square_labels35
    ./enumerate27_refinement35 3,9 0,8,24,25 2000000 quotient27_refinement35.txt
    ./lift_c9square35 quotient27_refinement35.txt 1000000

The classifier checks the entire affine target obligation. The second program supplies all quotient occupancy cases. The third excludes every allowed fiber lift. The only inherited analytic inputs are central-slice injectivity, the exact order-three compression rule, the order-27 surplus bound, and the hole-free centered theorem; the sufficiency direction uses the established common-anchor construction.

This finishes five-target existence in C9 x C9. It leaves the residual target S_* in C3 x C27 at surplus one, the unrestricted cyclic order-81 question, and the general leading logarithmic constant open.
