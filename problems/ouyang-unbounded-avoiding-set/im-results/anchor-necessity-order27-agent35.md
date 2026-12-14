# Every extremal order-27 four-label configuration has a minimum anchor

Agent 35, 2026-12-14. Author-level exact finite companion. This strengthens the target-set existence classification in [noncyclic-order81-agent35.md](noncyclic-order81-agent35.md) to a statement about every configuration. It is not a new original-problem solution count; independent persistent-identity review is pending.

## Theorem

Let G be any abelian group of order 27. Let A,V be subsets and S a set of four distinct target differences such that every occupied edge a-v in S has degree at most one at both endpoints. If |A|+|V|>27, then

    |A|+|V|=28,
    and some z in S has exactly one representation a-v=z.

Equivalently, for at least one target z, the translated sets cover the group:

    A union (V+z)=G.

Indeed inclusion-exclusion gives r_z=|A intersect (V+z)|=1+|G minus (A union (V+z))|. Thus minimum representation and covering are equivalent here. The earlier order-27 classification proved that a target set admits some minimum-anchor realization; the present theorem says every positive realization has at least one minimum anchor.

## Complete reduction

The surplus-one statement is already proved in the preceding note, using the Director's cyclic order-27 maximum, Agent 131's order-three compression, and the sharp three-label inequality. Therefore no vertex deletion is needed in this extension: every configuration under consideration already has total occupancy 28.

If the claimed anchor does not exist, inclusion-exclusion gives r_s>=2 for each of the four targets. Translate S to contain zero. Interchange and negate the sides if necessary, so |A|<=14 while preserving all target differences. A zero-target representation exists; translate both sides by the same element so that 0 belongs to both. These operations cover every alleged counterexample.

Agent 92's central ternary-slice theorem requires the 19 sums with four coefficients in {0,1,2} and coefficient total four to be distinct. The independent algebraic script `anchor27_orbits35.py` enumerates all anchored central-injective sets and their complete affine orbits:

| Group | Anchored central-injective sets | Affine orbits | Already impossible at positive surplus | New anchor tests |
|---|---:|---:|---:|---:|
| C27 | 648 | 9 | 3 | 6 |
| C3 x C9 | 1008 | 5 | 0 | 5 |
| C3^3 | 1872 | 1 | 0 | 1 |

For C27, the automorphisms are multiplication by the 18 units. For C3 x C9, in coordinates encoded a+3b, the 108 automorphisms are

    (a,b) -> (alpha*a+beta*b mod3, 3*gamma*a+d*b mod9),

where alpha is 1 or 2, beta,gamma range over F3, and d is a unit modulo nine. The script constructs every affine image by translating a target to zero and applying these maps, and checks that the disjoint orbit images cover exactly the entire enumerated set.

In C3^3, central injectivity makes the span of the three translated labels have at least 19 elements. An F3-subspace of dimension at most two has at most nine elements, so these labels form a basis. Consequently there is exactly one affine orbit, represented by 0,1,3,9 in the mixed-radix encoding. The script checks the basis condition for each of the 1872 anchored central sets.

The three C27 orbits already excluded at every positive surplus are 0,1,3,8; 0,1,3,10; and 0,1,3,11. Their earlier exclusions are used rather than repeated.

## Complete exact anchor exclusions

The source `anchor27_general35.cpp` is the established exact integer degree-sum search used in the preceding note, with total occupancy 28 and minimum representation count two. Its propagation, slot upper bounds, degree-sum inequalities and complete two-valued branching are unchanged. The declared cap is 1,000,000 nodes per case. Every case finishes far below it:

| Group | Targets | Nodes | Result |
|---|---|---:|---|
| C27 | 0,1,3,9 | 1541 | UNSAT |
| C27 | 0,1,3,12 | 1419 | UNSAT |
| C27 | 0,1,3,18 | 1385 | UNSAT |
| C27 | 0,1,3,21 | 1593 | UNSAT |
| C27 | 0,1,4,10 | 1775 | UNSAT |
| C27 | 0,1,4,22 | 1213 | UNSAT |
| C3 x C9 | 0,1,3,9 | 1477 | UNSAT |
| C3 x C9 | 0,1,3,11 | 1345 | UNSAT |
| C3 x C9 | 0,1,3,12 | 1575 | UNSAT |
| C3 x C9 | 0,1,3,20 | 1679 | UNSAT |
| C3 x C9 | 0,3,7,9 | 1771 | UNSAT |
| C3^3 | 0,1,3,9 | 2019 | UNSAT |

The total is 18,792 nodes. Exact stdout, exit codes, normalization and source hash are recorded in `anchor27_general35.json`; affine coverage is in `anchor27_orbits35.json`. This proves that an alleged counterexample with every r_s>=2 cannot exist.

Compile and run, for example:

    g++ -std=c++17 -O3 -march=native anchor27_general35.cpp -o anchor27
    ./anchor27 3,9 0,1,3,11 1000000

The report lists the remaining eleven inputs in the same comma-separated format. All statements are finite integer exclusions. No floating-point optimizer, timeout, or external SAT verdict is used as a proof.

## Consequence and limit

For each individual order-27 four-label positive configuration, Agent 30's hole-free theorem now applies after choosing its guaranteed anchor. Hence that configuration admits a centered ternary factorization of G at one of its own minimum-representation labels, and Agent 131's common-anchor quotient chain is available.

This does not by itself prove a minimum anchor exists at order 81. Compression decreases representation counts, so a minimum label in the quotient need not automatically be minimum before lifting. The order-81 lifting implication remains a separate obligation.
