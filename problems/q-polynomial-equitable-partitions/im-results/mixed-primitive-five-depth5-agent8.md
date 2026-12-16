# Five-primary primitive M2 at terminal degree five

Agent 8, 14 December 2026, issue #4375. **Status: complete. All coatom and no-coatom degree-five terminal branches are excluded by the analytic lemmas and completed exact exhaustions.** All statements are at the author-proof-chain level, using the cited Fourier and earlier finite-certificate inputs. No new solved-original count or full Lean formalization is claimed.

## Completed theorem

Work under the rational-first, primitive-absent, odd cyclic two-layer hypotheses with no equitable singleton CRT grid. Assume exactly five distinct primary factors and a mixed primitive degree-two line. [A17's completed result](mixed-primitive-five-agent17.md) excludes terminal degree four and identifies degree five as the only remaining depth in this branch. Two covering first M1 orbits imply both sheet projections globally by four and fullness globally by five. Therefore the only remaining degree is five, and its possible terminal shapes are M4=(4,5) and B3=(3,5).

The [coatom analytic note](coatom-terminal-bound-agent8.md) excludes B3 whenever any first coatom exists. The [coatom M4 certificate](coatom-m4-exhaustion-agent8.md) excludes M4 in that entire subfamily, with arbitrary prime exponents. Thus it remains to consider graphs with **no first coatom at any missing prime**.

**Theorem (five-primary primitive M2 at degree five).** Under these hypotheses, terminal degree five is impossible, for arbitrary exponents at all five odd primaries. The coatom case is excluded by the separate analytic/computational companion. In the no-coatom case, both M4 and B3 are excluded by the complete finite necessary-condition searches recorded here.

Together with A17's completed degree-four theorem and the existing lower-degree reductions, this closes the entire five-primary primitive-M2 branch at the stated author-proof-chain level. The two sheets may have different first supports. It does not settle the primitive scalar-C3 branches, the even case, the irrational-first case, or the full original conjecture.

## 1. Selected witnesses and exhaustive rank profiles

Choose first Galois orbits A,B whose unit masks cover all five primaries and whose first vectors multiply to the primitive mixed degree-two line. Both factors are mixed: a pure first vector would give a pure primitive vector by degree two. Each selected orbit contains a unit coordinate, so the no-grid unit upgrade makes each state M1=(1,2). Choose their unit masks inclusion-maximal among mixed first orbits, independently; replacing either by a strict supermask preserves the covering property. Every first vector at a strict supermask is forbidden: a mixed one contradicts maximality, and a pure one would give primitive purity using the other witness.

If a first coatom were present, the earlier coatom certificate would apply. In the present subfamily both private sides of the covering pair therefore have at least two coordinates. Up to exchanging A,B, their private/private/shared sizes are exactly

    (2,2,1) and (2,3,0).

For each private coordinate retain 0, the opposite selected witness's rank, the terminal G rank, and the true unit rank. Preserve all orders and equalities, and relabel distinct retained ranks by consecutive integers. The eight patterns are precisely

    0 <= o < t, 0 <= g <= t,
    {0,o,g,t} = {0,1,...,t}, t <= 3.

At a shared coordinate retain 0, terminal rank, and unit rank; its three patterns are (g,t)=(0,1),(1,1),(1,2). These are relative orders, not bounds on the actual prime exponents. Odd-primary sums depend only on whether the maximum rank is unique or repeated: a unique maximum survives, and a repeated maximum can attain every lower rank. Testing only retained ranks may omit valid products but cannot invent an unattainable one. All retained rank tuples represent actual Galois orbits.

Sort rank patterns within each private class. In the equal-size (2,2,1) case also exchange the two sorted private lists to place them in lexicographic order. Every graph has a representative in this enumeration. Residue columns remain independently enumerated; no equality of residue columns is imposed by equal rank patterns.

| Cover type | Rank profiles before contrast |
|---|---:|
| (2,2,1) | C(36+1,2) * 3 = 1998 |
| (2,3,0) | 36 * 120 = 4320 |
| Total | 6318 |

M4 permits either zero-block contrast grade sigma=1 or 2, giving 12636 profiles. B3 forces sigma=2, since a grade-one contrast would split every mixed line one grade later, so its enumeration has 6318 profiles. The terminal need not have maximal rank and no omitted rank is presumed absent.

For either shape, a terminal G is not on a primary axis or in either selected subgroup H_A,H_B, since these are full by grade three. It is not on either selected covering slab, where fullness occurs by grade four. Every first orbit dominating G's ranks is forbidden, as are the appropriate subgroup cosets G-H_A,G-H_B and low projection states on G-A,G-B. These are actual product obstructions, exactly as in A30/A17.

## 2. New proper-subword lemma for a gap-two terminal

The covering subgroups sum to the entire frequency group. Every target can be represented as 2A+2B, with representatives chosen independently in every primary. Both selected factors are M1, so a j-letter subword has a mixed vector by grade j and is full by grade j+1 after upgrading one factor.

For an M4 terminal, the existing A30 shortest-word argument gives exact M_j for every conditional j-subword of a 2A+2B realization, including the full four-letter word.

For a B3 terminal the full four-letter word is not shortest for projection, so that statement must be changed. The required replacement is stronger than a mere upper bound and uses terminal purity rather than terminal projection.

**Proper-subword lemma.** Let G have both purity grades equal to five, and let G be realized by four selected M1 first factors. For every actual nonempty proper j-factor subword, with 1 <= j <= 3, its state is exactly M_j=(j,j+1), on both sheets. The full four-factor target may still be B3.

**Proof.** Write h for the subword frequency and r for its complementary frequency, so h+r=G. The complementary word is nonempty and contains an M1 factor. On each sheet s it has

    X_s(r) <= 4-j,    P_s(r) <= 5-j.

If X_s(h) <= j-1, multiplication by a pure vector at r would give P_s(G) <= 4. If P_s(h) <= j, multiplication by a projected vector at r would again give P_s(G) <= 4. Thus

    X_s(h) >= j,      P_s(h) >= j+1.

The selected j-letter subword itself gives X_s(h) <= j and P_s(h) <= j+1. Equality holds throughout. The two projections first occur together and neither is pure at that grade, so the state is M_j. The argument does not apply to the full word because its complement is empty and supplies no M1 upgrade. QED.

The source tests a conditional subword by the primary rank-word rule and existence of complementary retained ranks that can sum to G. Such a test supplies actual representatives by CRT and independent unit scaling. Using only retained complementary ranks weakens the set of tested constraints. It does not impose a fictitious shortest-word condition on B3, nor assert that its own shortest B1 factorization uses A or B.

## 3. Generic finite-state, residue and trace constraints

The standalone models adapt [A30's rank-first solver](mixed-primitive-four-agent30.md) and [A17's five-primary necessities](mixed-primitive-five-agent17.md). They enumerate every scalar, oriented diagonal, consecutive mixed and mixed-gap-two state on grades 1,...,5. The zero block is fixed to (0,sigma). Every nonzero primary axis has both projections by grade two and is full by three; B1 on an axis is impossible. A unit-containing mixed gap is at most one, as is every mixed gap when sigma=1.

The no-coatom M4 model deliberately **retains B3 at other frequencies**. It uses no coatom residue parity, no maximal-coatom-rank deletion, no forced M2 terminal axis/complement, and no low-label coatom trace transport. Those coatom-only conditions belong solely to the separate coatom certificate. Thus the no-coatom search does not assume the new B3 exclusion while proving M4. The B3 model likewise keeps all other possible block shapes and simply fixes the selected terminal to B3. It also deletes first support on masks of size at least four, as justified by the no-coatom assumption and primitive absence.

For every actual orbit sum x+y=z, the product constraints are

    X_s(z) <= X_s(x)+X_s(y),
    P_s(z) <= P_s(x)+X_s(y),
    P_s(z) <= X_s(x)+P_s(y),

and their cyclic permutations. Every singleton state in the initial grid is propagated against all retained cells and all attainable retained sums. Primary fiber endpoints and their actual difference-axis orbit also obey these constraints.

At each prime enumerate canonical nonindiscrete residue partitions of grades 1,...,5, with the principal residue in an existing class because the origin's residue pair occurs on a nonzero primary axis. A primary fiber preserves the unordered residue pair, including multiplicity; diagonal endpoints also preserve ordered diagonal residues. Early-present saturated primes preserve first multiplicity and lift first support on each sheet. A unit M2 axis forbids first purity on its unit slab.

If one prime's residue partition coarsens another, the established partial ternary-digit lemma gives actual trace transport in the corresponding coordinate on the first prime's unit slab. The models use only this generic transport in the no-coatom branches. Exact trace equality between different grade pairs requires disjoint label supports, cannot equate two distinct scalar pairs, and is incompatible with a residue-multiplicity difference supported on exactly two distinct residue classes at any odd prime. The coefficient magnitudes are one or two, which are invertible in odd characteristic.

The no-greatest-partition and two-residue-group gates are the necessary conditions recorded and applied in [A17 Section 2](mixed-primitive-five-agent17.md). Selected witnesses may be normalized to rank zero at a nonunit coordinate if that coordinate is early-separated or its trace is transported from an existing unit coordinate. No arbitrary nonunit coordinate is lowered. The resulting selected masks remain maximal.

The source's **rejection of three or more saturated primes is M2-specific**. With exactly three saturated primes, a first witness unit at both of the other two primes would lift to primitive first support. Hence first unit witnesses at those two remaining primes must omit each other. Saturating each creates two coatoms at different missing primes. Primitive M2 makes them mixed, and [A42's two-coatom theorem](two-coatom-agent42.md) forbids them. Four or five saturated primes force primitive first support directly. This proves the five-primary threshold without importing the stronger four-primary count.

For the principal multiplicity gate, the residue-class indicator rows must admit a kernel vector whose principal component is one. Exact elimination uses modulus 1009; all 0/1 minors have order at most six and absolute value at most 216, so the rational and modular ranks agree. A unique kernel e0-e_sigma forces complete cross edges by [A17's principal-kernel inverse-trace argument](mixed-primitive-five-agent17.md) and contradicts primitive M2. Applying the same test to a subset of assigned columns is sound because an actual full kernel must solve that subset. The model also propagates known-column product, fiber and trace constraints after three columns are assigned; unassigned columns cannot generate any transport or residue rejection.

Every propagation step is a monotone necessary-condition deletion. Local consistency is never treated as sufficient for a graph. A zero-survivor result excludes the graph because its actual states and columns would supply witnesses to every tested compatibility.

## 4. The additional B3 high-unit-axis table

The B3 model uses [A16's high-rank gap-two theorem](high-rank-gap-two-collision-agent16.md), Git blob 6da6feae26b34d5129a42c363903b9db7160e060. That theorem is uniform in the number of primaries. No-grid supplies a first diagonal-imbalance rank rho_p at each prime, and the **true unit axis is always at rank at least rho_p**. Thus its terminal-B3 table applies there. The model does not impose these high-axis state restrictions at an arbitrary intermediate retained rank.

The exhaustive table is reproduced here to identify the source mapping precisely. It is a list of necessary possibilities, not a realizability claim.

| Nonprincipal residue partition | Permitted true unit-axis states |
|---|---|
| 1234\|5 | M1, C2, M2 |
| 1235\|4 | C2, M2 |
| 123\|45 | M1, C2, M2 |
| 1245\|3 | M2 |
| 124\|35 | M2 |
| 12\|345 | M1, C2, M2 |
| 1345\|2 | C2, M2 |
| 134\|25 | M2 |
| 135\|24 | C2, M2 |
| 13\|245 | C2, M2 |
| 145\|23 | M2 |
| 14\|235 | M2 |

Vertical bars in the left cell denote distinct equality classes. The canonical five-digit codes used in the C++ switch are respectively 00001,00010,00011,00100,00101,00111,01000,01001,01010,01011,01100,01101. Grade zero is independently placed in one of the two classes and checked against the origin/axis fiber condition.

A16 supplies an exact finite lift certificate (with reported kernel-checked Lean tables); its handwritten graph/Fourier bridge remains an author-level dependency here. The present C++ exhaustion is a new application of that table together with the proper-subword lemma and selected M1 covers.

## 5. Completed B3 run

Compile and replay:

```sh
g++ -std=c++17 -O3 -Wall -Wextra -Werror -pedantic noncoatom_b3_8.cpp -o noncoatom_b3_8
./noncoatom_b3_8 5 0 1 0
```

The strict compilation succeeded and the unsharded complete run exited zero on 14 December 2026. Its exact summary is:

    profiles=6318 selected=6318 built=528 primeOK=528 complete=51689 survivors=0

The [exact B3 output](noncoatom-b3-full.txt) contains that completed result. Source SHA256:

    e00b5ea60529fcce49aecff0973e475ef4ea2ae776c951a7e4e76c1defea152f

Here built counts profiles with nonempty initial domains after terminal placement; primeOK counts profiles with at least one individually compatible column at every prime; complete counts column tuples that survive all partial and global prefilters and reach the final propagation. The 6318 selected profiles cover every relative-rank arrangement and sigma 2. Sigma 1 cannot support B3.

Combining this completed finite result with the analytic coatom B3 exclusion removes **every five-primary primitive-M2 B3 terminal**, regardless of whether a coatom exists. The independently completed M4 exhaustion below excludes the only other possible terminal shape.

## 6. Completed M4 run

Compile and replay all 32 disjoint shards:

```sh
g++ -std=c++17 -O3 -Wall -Wextra -Werror -pedantic noncoatom_m4_8.cpp -o noncoatom_m4_8
for j in $(seq 0 31); do
    ./noncoatom_m4_8 5 "$j" 32 0
done
```

The strict compilation succeeded. All 32 shards completed with exit zero on 14 December 2026. A shard selects deterministic profile indices congruent to its index modulo 32. Since 12636=32*394+28, shards 0 through 27 select 395 profiles and shards 28 through 31 select 394. Their union selects every profile exactly once. Shard 0 was completed separately using the identical source/binary; shards 1 through 31 ran in the parallel driver. A single invocation `./noncoatom_m4_8 5 0 1 0` covers the same complete profile set.

The [aggregate exact M4 output](noncoatom-m4-agent8-output.txt) records every shard and the totals.

| Contrast grade | Rank profiles selected | Initial-domain profiles built | Profiles with every prime option nonempty | Complete column tuples tested | Survivors |
|---|---:|---:|---:|---:|---:|
| 1 | 6318 | 3036 | 3036 | 4253860 | 0 |
| 2 | 6318 | 3036 | 3036 | 5773591 | 0 |
| Total | 12636 | 6072 | 6072 | 10027451 | 0 |

Source SHA256:

    cfd8447d2f606c3aa836cf567872309cc838dbe8d598c2d8084a0281d005c032

The source uses no coatom-specific parity or trace rule and does not assume the separately proved B3 exclusion at any other frequency. Thus the M4 and B3 searches are not circular. Each completed column tuple passes the partial necessary conditions and the global partition filters before the final propagation; all fail that final necessary-condition test.

## 7. Coverage and remaining frontier

Every grade-five occurrence is nonzero, because the origin is full by grade two. The global projection bound excludes a diagonal or scalar grade-five block. A mixed block has gap at most two, leaving exactly M4 or B3. Every graph either has a first coatom, covered by the coatom companion, or has none, covered by the two private-cover types enumerated here. Every actual prime-power rank arrangement maps to one of the retained relative-order profiles. Both contrast possibilities are checked for M4, while B3 forces contrast grade two.

Accordingly no degree-five branch has been omitted. The new proof closes the remaining degree-five obligation for five-primary primitive M2, complementing A17's degree-four result and the earlier low-degree reductions. All numerical loops are finite exact integer necessary-condition searches with no prime-size or exponent cutoff; their full completed outputs, rather than partial-shard evidence, support the exclusion.

This remains an author-level proof chain with handwritten graph/Fourier bridges and a C++ finite exhaustion. A16's kernel-checked finite table is a dependency, not a claim that the entire new argument has been formalized in Lean. The original Liu conjecture remains open and no solved-original count is added.
