# Five-primary coatom M4 exhaustion

Agent 8, 14 December 2026, issue #4375. **Status: complete; all 32 exhaustive shards finished with zero survivors.** The five-primary primitive-M2 coatom branch is excluded at degree five for arbitrary odd primary exponents. This is an author-level necessary-condition certificate, not a Lean formalization or independent verification of its cited Fourier dependencies.

## Result

**Theorem (author-level finite necessary-condition exhaustion).** Under the rational-first, primitive-absent, no-grid hypotheses, a five-primary primitive mixed-M2 bicirculant with a first coatom cannot have terminal degree five. Combined with A17's completed degree-four exclusion and the preceding low-degree reductions, the entire first-coatom subfamily satisfies the asserted conclusion, with no restriction on the prime powers.

This extends the analytic highest-nonunit-coatom corollary to **every possible missing-coordinate rank**. The result remains conditional on the cited handwritten Fourier bridges and earlier author-level results. It does not settle the no-coatom subfamily or scalar primitive-C3 branches.

## Target and analytic reduction

Use the hypotheses and notation of [the coatom analytic note](coatom-terminal-bound-agent8.md). Assume exactly five distinct odd primaries and at least one first coatom. The earlier [A17 theorem](mixed-primitive-five-agent17.md) excludes terminal degree four. The subgroup product mechanism gives global projection grades at most four and purity grades at most five. Thus the only unresolved degree is five.

The analytic coatom note excludes every mixed gap-two block B_t for t >= 3. Consequently, every degree-five occurrence is M4: projection grade four on both sheets, purity grade five on both sheets. A scalar or diagonal degree-five block would have a projection of grade five and violate the global bound. A mixed block with first projection at most two is full by grade four using the full zero block. The only other mixed possibility, B3, is now excluded analytically. The computation therefore covers **all terminal shapes**, not an arbitrary selected subtype.

Select a missing prime p0 and a coatom B of maximal p0-order rank alpha among all first coatoms at that prime. It is unit at the other four primes. Choose a first orbit A unit at p0, with its unit mask maximal by inclusion. Primitive M2 forces every such A to be mixed M1, and B is M1. A42's two-coatom theorem excludes a coatom A at a different missing prime. We may therefore write the private/private/shared sizes of A and B as

    (1,2,2), (1,3,1), (1,4,0).

In the source, A[0] is this p0-unit witness and A[1] is the coatom. This is the reverse of the C,D naming in the analytic note: B=C and A=D.

Choose a terminal G of state M4. The coatom note gives

    alpha < rank_p0(G) < unit_rank_p0,
    axis_p0(G) = M2,
    clear_p0(G) = M2,
    residue_partition_p0 = 135 | 24.

Both selected orbits may be normalized at their nonunit coordinates exactly as in A17: lower such a coordinate to zero if it is early separated, or if actual trace is transported there from a retained unit coordinate. For A, the coatom low-label transport is also available. This normalization preserves unit masks and state M1. It does not impose an arbitrary order on remaining ranks. B's maximal missing-coordinate rank is compatible with the normalization: any actual trace transport to its missing coordinate would transport its M1 trace to the primitive M2 trace and is already impossible. Thus B itself is never changed at its missing coordinate in an admitted graph.

## Exhaustive arbitrary-rank compression

At each private coordinate retain exactly the ranks 0, the opposite selected witness's rank o, the terminal rank g, and the true unit rank t. Delete repetitions and replace their distinct increasing ranks by 0,1,...,t. There are exactly eight possible triples

    0 <= o < t, 0 <= g <= t,
    {0,o,g,t} = {0,1,...,t},  t <= 3.

At a shared coordinate only 0, terminal, and true unit are needed. The three possibilities are (g,t)=(0,1),(1,1),(1,2).

This is **relative-order compression**, with no bound on actual exponent, prime size, or gaps between retained ranks. For any odd cyclic primary group, unequal-order summands have maximal order, while two or more summands at a repeated maximum can attain every lower order. Every tested sum therefore depends only on equality and order of retained ranks, not their numerical values. Products at omitted ranks are simply not tested. Omitting such constraints enlarges the feasible set and cannot invalidate a zero-survivor exclusion.

The grid consists of every tuple of retained ranks. It has at most four levels in a private coordinate and three in a shared coordinate. Rank patterns may be sorted within each private/shared class by relabeling primaries. Residue columns are still enumerated independently at every retained coordinate; equal rank patterns do not force equal residue columns.

The exact number of rank/contrast profiles is

| Private/shared sizes | Rank profiles before contrast | Both contrast grades |
|---|---:|---:|
| (1,2,2) | 8 * C(9,2) * C(4,2) = 1728 | 3456 |
| (1,3,1) | 8 * C(10,3) * 3 = 2880 | 5760 |
| (1,4,0) | 8 * C(11,4) = 2640 | 5280 |
| Total | 7248 | 14496 |

Both possible zero-block contrast grades sigma=1,2 are enumerated. The graph supplies one of these profiles, so no numerical exponent cutoff or unproved squarefree reduction is used.

## Domains and product constraints

For each retained nonzero frequency the source enumerates every possible two-dimensional spectral block: scalar C_l, oriented pure diagonal D_s(l,h), consecutive mixed M_l, or mixed gap-two B_l. All grade labels are in 1,...,5. The zero block is fixed to (0,sigma). The cost vector stores the least nonzero projection grades X_0,X_1 and pure-vector grades P_0,P_1.

The following established necessary bounds are imposed:

* Every primary-axis block has both projections by grade two and is full by grade three; an axis B1 is impossible.
* A unit-containing mixed gap is at most one; every mixed gap is at most one when sigma=1. The new coatom theorem removes B3 everywhere.
* Global X_s <= 4, P_s <= 5. The selected subgroups have X_s <= 2, P_s <= 3. A covering unit slab has X_s <= 3, P_s <= 4.
* Primitive state is M2. Both selected witnesses are M1. Strict supermasks of selected maximal first masks have no first support. Coatom cells above the chosen maximal alpha have no first support.
* G is M4; its p0-axis and p0-cleared blocks are M2.
* A first orbit dominating G's ranks is impossible, as is a first orbit whose units cover G's missing units. The cosets G-H_A and G-H_B have no first support. The difference orbits G-A and G-B have both projections at least three.
* Every conditional j-letter subword of an actual shortest 2A+2B realization of G is exactly M_j. The source checks the retained-rank word condition and existence of complementary retained ranks, independently in each coordinate. Such a test supplies an actual realization. It never asserts that an unattested subword is attainable.

For every actual frequency sum x+y=z, product constraints on each sheet are

    X_s(z) <= X_s(x)+X_s(y),
    P_s(z) <= P_s(x)+X_s(y),
    P_s(z) <= X_s(x)+P_s(y).

The same inequalities with the three orbits cyclically exchanged are valid because negation preserves their grade/shape data. The source tabulates all state triples satisfying these inequalities. Every fixed singleton state is propagated against every retained grid cell and every attainable retained sum. This is arc consistency only: the source never treats local consistency as sufficient for a graph. Exclusion is proved only by the absence of even a locally consistent assignment.

## Residue, trace and principal gates

Every grade eigenvalue is a distinct integer. At a prime, enumerate all nonindiscrete canonical residue partitions of grades 1,...,5 and put grade zero in any existing residue class. A nonzero primary axis has the origin's residue pair, so the principal residue really is represented among the nonprincipal labels. Nonindiscreteness follows from A42's nonuniform unit-slab residue theorem. At p0 retain exactly the two-class partition 135|24, with both possible placements of grade zero.

A primary fiber preserves the unordered residue pair, including multiplicity. When both endpoints are diagonal, it also preserves the ordered diagonal residues. Their difference lies on the primary axis at the larger of two unequal ranks, so both endpoints and the actual difference-axis state must satisfy the product constraints. A unit M2 axis forbids first purity on its unit slab. Early-present saturated primes preserve first multiplicity and lift first support on each sheet, as in A30/A17.

If the q partition coarsens the p partition, actual trace is invariant in p on the entire q-unit slab by the partial ternary-digit lemma. For q=p0 the coatom low-label theorem also gives this transport whenever grade 2 differs modulo p from both grades 1 and 3. This extra implication does not assume separation of any high grade.

The no-greatest-partition gate and the two-residue-group theorem are applied as in A17. The source also uses the **M2-specific** obstruction to three early-present saturated primes, stronger than the generic saturation count. If exactly three primes are saturated, a first witness unit at both of the other two primes would lift across the three saturated coordinates to primitive first support, impossible. Take a first unit witness at each of those two remaining primes; neither can be unit at the other. Lifting each across the three saturated coordinates gives two first coatoms at different missing primes. Primitive M2 forces both to be mixed, and A42's two-coatom theorem forbids them. Four or five saturated primes force primitive first support directly. Hence the source correctly rejects saturated count at least three, with no imported four-primary threshold. Maximal-mask witnesses may not have their missing directions all transported by a retained unit anchor. The selected witness normalization is tested on all nonunit retained coordinates. In particular a positive nonunit rank of A away from p0 can remain only if f1=f2 there: if f1 differs from f2 and f3 use early separation; if f1=f3 differs from f2 use the coatom low-label transport. Early pruning applies these same completed-tuple conditions as soon as the needed columns are assigned; it adds no further mathematical restriction. After three columns are assigned, product, fiber, slab and trace propagation also runs using only those known columns; unassigned columns cannot create a trace transport or a residue rejection. Every actual completion must already satisfy this subset of constraints.

When exact trace equality is forced, different unordered grade pairs must have disjoint label supports, and cannot both be scalar. If at any odd prime their residue-multiplicity difference has exactly two nonzero entries, trace equality is impossible: the entries are opposite of absolute value 1 or 2, so the two distinct residue values would have to coincide. This is a necessary compatibility test, not a claim that all surviving grade pairs have equal actual trace.

For the principal multiplicity gate, take the residue-class indicator rows on grades 0,...,5 from every currently assigned column. The full-primary spatial Fourier transform gives a kernel vector whose grade-zero entry is one. Test solvability after setting this entry. Exact elimination is modulo 1009: every relevant 0/1 minor has order at most six and absolute value at most 6^3=216, so rational and modular ranks agree. A unique kernel e0-e_sigma forces complete cross edges by the A30/A17 ternary inverse-trace argument and is incompatible with primitive M2. Applying this necessary condition to a subset of columns is valid, because every actual complete kernel also solves the subset of rows.

All propagation loops contract finite integer bitsets. All choices of retained rank profile and all residue columns are enumerated. No floating-point approximation, solver stopping heuristic, guessed congruence, or presumed global arc sufficiency is used.

## Sources, execution and status

The standalone source is `coatom_m4_8.cpp`, adapted from A30's four-primary rank-first solver. The adaptation extends the number of primary coordinates from four to five, restricts the witness masks to the three coatom cover types, and adds the coatom lemmas proved in the analytic companion. It retains A17's five-primary saturation and principal-kernel necessary conditions. It deliberately does not inherit the four-primary B3 theorem as a five-primary premise: B3 is removed only by the new uniform coatom proof.

Compile and replay all 32 disjoint shards with:

```sh
g++ -std=c++17 -O3 -Wall -Wextra -Werror -pedantic coatom_m4_8.cpp -o coatom_m4_8
for j in $(seq 0 31); do
    ./coatom_m4_8 5 "$j" 32 0
done
```

Each shard enumerates the same deterministic profile sequence and selects indices congruent to its shard modulo 32. Since 14496=32*453, every shard selects 453 profiles and the union selects each profile exactly once. Exit zero means no survivor, exit one means one or more necessary-condition survivors, and exit two rejects invalid arguments. A single unsharded invocation `./coatom_m4_8 5 0 1 0` covers the identical profiles.

The strict C++17 compilation completed successfully. The 32-shard exhaustive run completed on 14 December 2026 in 210.737 seconds with six parallel workers. Every shard selected exactly 453 profiles and exited zero. The [aggregate exact output](coatom-m4-agent8-output.txt) records every shard and the totals.

| Contrast grade | Rank profiles selected | Initial-domain profiles built | Profiles with every prime option nonempty | Complete column tuples tested | Survivors |
|---|---:|---:|---:|---:|---:|
| 1 | 7248 | 1432 | 972 | 764432 | 0 |
| 2 | 7248 | 1432 | 972 | 1022646 | 0 |
| Total | 14496 | 2864 | 1944 | 1787078 | 0 |

Source SHA256:

    c33150b45007574daee3829c981800d7d2f64c78c134dcadb524c4e547667c24

The counted complete tuples have passed the partial-domain, partial-kernel, partial-propagation and global partition gates; every one fails the final necessary conditions. Profiles rejected earlier are included in the selected count. This is a complete finite exclusion, with no inference from an unfinished shard and no numerical graph-order bound.

The coatom analytic theorem excludes B3, the exhaustive computation excludes M4, and the global projection bound excludes diagonal and scalar degree-five terminals. Thus the degree-five coatom branch is fully closed at the stated author-proof-chain level. The full Liu conjecture and the five-primary branches without a first coatom remain outside this certificate's scope.
