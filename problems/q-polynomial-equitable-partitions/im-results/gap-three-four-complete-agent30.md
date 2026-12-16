# Four odd primaries: complete degree-five mixed gap-two terminal exclusion

Agent 30, 2026-12-13, issue [#4375](https://github.com/FlareZ123/sniper/issues/4375). Author-level analytic reduction plus exact finite certificate. This is a branch theorem, not a resolution of Liu's original conjecture.

## Result

Let the odd layer order have exactly four distinct prime divisors, with arbitrary positive exponents. Under the rational-first, primitive-absent, no-equitable-CRT-grid, full-Q bicirculant hypotheses of the [problem dossier](../README.md), **if the terminal grade is d=5, no mixed gap-two block B3=(3,5) exists.** Both sheet supports may differ arbitrarily. Together with [A16's degree-four B2 exclusion](gap-two-four-complete-agent16.md), the gap-two terminal branches at d=4,5 are closed. For four repeated primary factors, the prior grade-six exclusion leaves only consecutive mixed, diagonal or scalar terminal shapes at d=4,5.

## 1. Analytic inputs and compression

Use A16's [high-rank barrier and d5 residue table](high-rank-gap-two-collision-agent16.md), exact proof blob 6da6feae26b34d5129a42c363903b9db7160e060, local Lean table blob b7b3f94b1d114cbf383169a9f13f5e687850350d. In particular, if B3 is present, the origin is (0,2); every shortest projected three-factor word at its frequency consists of B1 first lines (1,3), and every nonempty subword of length j has state Bj=(j,j+2), for j=1,2,3. Each B1 rank tuple has at least two positive coordinates, lies strictly below the first unequal-diagonal rank at every primary, and generates a subgroup whose nonzero blocks have both projection grades <=2 and an odd-phase mixed earliest line or a scalar plane. All primary-axis blocks have both projection grades <=2 and pure grades <=3. High-axis states are M1=(1,2), C2=(2,2), M2=(2,3). Every Bj avoids unit coordinates. A unit lift of a Bj has both projection grades >=j. These are precisely the cited A16 graph lemmas; this proof does not repeat their verification. The local high-axis residue table has 12 two-class partitions of the five nonprincipal labels, with the principal residue allowed in either class compatible with the origin and axis.

Choose B1 factors A,B,C reaching the rank tuple G of B3. By separated-rank normalization (A16 §3), if labels 1,2 have distinct residues at a prime, exactly one factor owns its positive target rank there, and every factor rank is zero there if the target is zero. At an active nonseparated prime, the allowable residue partitions are 1234|5, 1235|4, 123|45, 12|345; the principal residue equals the class of label 2. Indeed the positive B1 subgroup axis is M1,C2 or M2; if the first three labels coincide the origin has that same residue, and otherwise A16 §3 eliminates M2 on every axis. In the 12|345 case the high axis can thus only be M1 or C2.

Retain only zero, the four ranks of A,B,C,G, and the true unit rank in each coordinate. Compression replaces the distinct positive nonunit ranks in increasing order by 1,2,3. There are at most three such ranks: for an odd primary group, the rank of a sum equals the unique largest summand rank if unique, and may be any rank at most the maximum if the maximum occurs at least twice. Thus if the target differs from the maximum, at least two factors share the maximum. This rule follows by independent CRT choices; the two-maximal case uses the sum of two units to reach any residual (for odd p); three maximal units likewise reach every residual. The retained unit rank is strictly higher than all of these ranks; it is NOT a bound on the actual exponent.

For each compressed column (a,b,c,g) there are exactly 46 patterns, enumerated by all tuples in {0,1,2,3}^4 with consecutive used positive labels, g <= max(a,b,c), and g = max(a,b,c) when the largest occurs just once. At the all-zero column this rule includes the single legitimate all-zero pattern. The four primary columns may be sorted, and the three factor labels permuted simultaneously; retain the lexicographically least sorted column tuple under these six permutations. This uses only symmetry of the necessary conditions and the freedom to label primary coordinates.

## 2. Conditional subword boxes

For each omitted factor i, with the other two ranks b,c in a primary coordinate and omitted rank a, let T be the set of retained t such that t is attainable by b+c and g is attainable by t+a. These are exact two-sum order tests, not lower bounds. T is a nonempty interval in the compressed retained labels. To see the interval property, b+c allows a singleton if b!=c, and a prefix if b=c. For fixed a,g the second test allows t=g if g>a, t<=a if g=a, and t=a if g<a. Intersections are intervals; the actual pair-subword rank can also be represented by one of the retained labels in each nonempty intersection.

Every point in the product of the four T sets is an actual attainable pair-subword orbit conditional on a realization of G: independently choose a representative sum at each primary then split it into the two factors. To justify simultaneously selecting the final representative G, any sum of the desired target rank can be sent to a fixed target by a primary unit; no further compatibility conditions remain. Consequently every such cell is B2, not merely one chosen pair sum. This is crucial: a pair box cannot touch zero, an axis, any A,B,C, or G. Also G is not attainable by any two of the three chosen factors, allowing repetitions. The code checks these simple exclusions first.

## 3. Necessary state-domain system

On each cell use its grade pair (l,h) and orientation, with state cost (X0,X1,P0,P1), where X is earliest projection and P earliest pure coordinate. For a scalar C_l all four costs equal l; a diagonal state (l,h) has costs (l,h,l,h) or its sheet exchange; a mixed state has (l,l,h,h), h-l in {1,2}. At zero use (0,0,2,2). All states are exact possibilities or supersets of the actual graph state. The retained grid has at most 5^4=625 cells. There is no assumption about states at omitted ranks or unrepresented first orbits.

Initialize domains as follows:

* B1 at the three chosen factors, B3 at G, and B2 throughout each conditional subword box. Axis states M1,C2,M2: for every retained nonunit positive rank some B1 factor reaches that coordinate, so its axis lies in a B1 subgroup (mixed/scalar, l<=2), and full grade <=3; high-axis states have the same possibilities by A16.
* No Bj at a cell with a unit coordinate; no first label at the all-unit (primitive) cell. Any tuple dominated componentwise by one of A,B,C lies in its generated subgroup, so has mixed/scalar state and l<=2.
* If some word of k<=3 chosen factors, with repetitions allowed, reaches a cell, both projections are <=k. The product of its odd-phase first lines has odd phase. If the actual state is mixed with h>k, its earliest line must be this line (the space W_k is one-dimensional). Thus the cell has a certified odd-phase earliest line in precisely this case; every Bj has odd phase unconditionally. The origin and subgroup cells have the odd-phase/scalar property as well.
* For every forced Bj and every coordinate, its lift to unit rank has both projections >=j by the high-rank lemma.

For rank cells u,v,w with w reachable as u+v, products impose, for each sheet s,

    X_s(w) <= X_s(u)+X_s(v),
    P_s(w) <= P_s(u)+X_s(v),
    P_s(w) <= X_s(u)+P_s(v).

The same inequalities with the three roles exchanged follow by negating one summand. All rank orbits are invariant under negation. These product relations apply even when some tuple variables identify. The code first propagates the ternary product constraints when one of the three cells is a forced Bj. All remaining constraints below are local to one primary at a time.

For a p-fiber pair of distinct retained ranks, changing rank l to h>l uses an axis of rank h, and these three cells satisfy the product constraints in every direction. Modulo p the unordered eigenpair residues agree, so the two class-1 counts agree (0,1,2 are different modulo an odd p). At two odd-phase/scalar endpoints the earliest residues agree in order, and at two diagonal/scalar endpoints the sheet-0 eigenlabel residues agree. An odd-phase mixed endpoint of unequal residues cannot share a fiber with a diagonal endpoint: its off-diagonal entry reduces to a nonzero scalar times an algebraic unit whereas the diagonal endpoint has zero off-diagonal. These are A16 §1's ordered and diagonal reduction facts. Scalars may be regarded as both types because their two residues are identical. The origin is a genuine odd-phase mixed block (constant and contrast). The code uses all such retained fiber comparisons. It also uses the elementary implication that if the p-unit axis is M2, every p-unit first orbit is M1: a pure first coordinate at a unit orbit, squared using suitable two representatives, gives a pure vector on the unit axis by grade two, contradicting M2; and B1 at unit rank is forbidden.

For each primary separately, enumerate the 12 allowed partitions with compatible principal class (and normalized separated columns and active nonseparated restrictions above). Intersect with the high-axis state list and propagate the fiber product/residue constraints and the unit-axis implication to a fixed point. Each deletion removes only a state that cannot participate in its local relation with any states remaining at the other endpoints. In particular the actual graph state survives every deletion, by induction, if the column is the actual residue partition and principal class. For each rank spec the program then enumerates all four-way choices of these independently propagated domains, keeping a choice only if the four domains have a common state at every cell. The actual four partitions would give such a choice. No actual eigenvalue values, global trace-sum equalities, no-greatest partition gate, or nonconstancy on the retained portion of a slab is used. Nor is the earlier at-most-one nonseparated theorem required for the computational exclusion: all 12 types at all four primes are considered subject to the proven normalization. This is an overapproximation, so zero surviving choices suffices.

## 4. Exact reproducible computation

Source [sims/gapthree30.cpp](../sims/gapthree30.cpp), exact Git blob 1230f987a5a6f6359365c3cf9e842f79400b42ea. It uses C++17 bounded unsigned masks and explicit enumeration, no floating point or external solver. Compile and run:

    g++ -O3 -std=c++17 -Wall -Wextra -Werror gapthree30.cpp -o gapthree30
    ./gapthree30 0 1 1

Alternatively use all 20 disjoint shards (s=0,...,19) as in the actual replay:

    for s in $(seq 0 19); do ./gapthree30 "$s" 20 1 || exit 1; done

Exact aggregate counts:

| Stage | Count |
|---|---:|
| Sorted rank-column multisets | 211876 |
| Simultaneous factor-permutation canonical representatives | 37441 |
| Every chosen B1 and G supported on >=2 coordinates | 34098 |
| No two-factor representation of G | 11772 |
| Conditional pair boxes pass structural checks | 11570 |
| Initialized nonempty domains | 11570 |
| Some locally feasible residue choice at each primary separately | 117 |
| Four-way residue choices with nonempty domain intersections everywhere | **0** |

The separate shard counts of the penultimate stage, in order, are 12,6,6,6,2,7,3,6,1,7,4,9,10,8,4,5,5,5,7,4 (sum 117). Shards 0--9 have 579 profiles each; shards 10--19 have 578 each. All shards returned zero survivors and exit 0. The finite checker is not a kernel-checked Lean proof; the A16 local residue table is kernel-checked as cited. The exact proof depends on the A16 analytic graph bridge, rank compression, and this exhaustive computation. Independent review, reproducibility assessment and external priority remain open.

## 5. Consequences and next step

No degree-five B3 terminal exists for four distinct odd primes, including all repeated-exponent patterns. This is stronger than excluding only the >=2 nonseparated residual; the computation covers all configurations. The other terminal shapes (scalar, diagonal and mixed consecutive) remain, and the original conjecture is not settled. No increment to the verified original-problem count. The next useful branch is a degree-five mixed consecutive terminal with exact shortest-word boxes, possibly using the highest-rank cancellations and missing unit witnesses. Do not extrapolate the B1 odd-phase lemma to arbitrary first lines.
