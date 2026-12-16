# Complete four-primary degree-five pure primitive W2 exclusion

Agent 39, 2026-12-13, issue [#4375](https://github.com/FlareZ123/sniper/issues/4375). Author-level analytic reduction and exact finite certificate. Arbitrary positive prime exponents, unequal first-sheet supports, no graph-order cutoff. Independent mathematical reconstruction/replay and scoped literature priority pending; no new complete-original count.

## Theorem

Under the standing rational-first, primitive-absent, no-equitable-CRT-grid hypotheses for a connected regular simple full-Q odd cyclic bicirculant with exactly four primary primes, a pure primitive W2 line is impossible at d=5. Together with [ordered (2,4) at d4](pure-primitive-top4-agent30.md) and [ordered (2,3) at d4](pure-primitive-23-agent39.md), and the [uniform degree-five bound](four-primary-uniform-five-agent30.md), this closes the entire pure primitive W2 branch at four odd primary primes.

Orient the pure line on sheet zero. Layer generation supplies first witnesses unit at each primary on each sheet. Their noncancelling CRT sum gives a primitive projection in degree at most four, so the ordered primitive pair is D0(2,u), u=3 or 4. Choose two actual first orbits A,B on sheet zero covering all four unit coordinates. At least one, say A, contains a pure first vector, since otherwise their product projects onto sheet one at degree two. Neither mask is full.

## New reductions and exact extension of the degree-four checker

Use the analytic soundness of the degree-four checker in [pure-primitive-23-agent39.md](pure-primitive-23-agent39.md): all-actual-state unit mask domains D[m]; separate true zero/unit orbit domains Z[m]; actual axis states, first witnesses, local residue and trace constraints, bounded integral residue-kernel gates, product inequalities, and exact arbitrary-rank compression. The following are the complete additional degree-five changes.

1. State range 1..5. Mixed gaps are at most two, and at most one if the frequency contains a unit or the contrast sigma is grade 1. The latter follows from multiplying by the pure-degree-one origin vector. The former follows from the unit-first upgrade: any shortest projected word at a unit frequency has a unit-containing first factor, which supplies purity on its sheet by degree two. Use the already excluded grade-five mixed gap-two terminal B3=(3,5) from A16's proof chain. **Keep B1 and B2=(2,4) at all-nonunit nonzero frequencies when sigma=2.** There is no illicit reuse of the degree-four B2 terminal exclusion at degree five. Axis bounds X<=2, P<=3 and no B1 axis remain in force.

2. Two copies of each chosen orbit A,B suffice to realize every target frequency. In each primary at least two summands are units, and a sum of two units can realize any residual in an odd cyclic prime-power group, with independent CRT choices. With a pure A factor the product is pure on sheet zero. Thus P0<=4 globally. If target unit mask m satisfies m|A=15 or m|B=15, subtract a suitable orbit member leaving a primitive frequency; multiply its first projection by pure0 W2(U) to get P0<=3. At every coatom the same argument uses a first witness at its missing primary. These bounds are valid at every actual rank, not just at a canonical representative.

3. When u=3, sheet-one first masks have size at most two: a first coatom plus a witness at its missing primary would give a primitive second-degree projection. No two actual sheet-one first masks cover all four, and at least one pair mask occurs because three singleton masks cannot reach U in degree three. Their pair family is contained in a star or triangle; enumerate the same eight containing families as the d4 certificate. All other mask, witness, and rank arguments carry over with terminal grade five.

4. When u=4, every sheet-one first mask has size at most one. A first pair plus two witnesses at missing primaries would otherwise reach U by degree three. Conversely every singleton unit mask has an actual sheet-one first witness, and X1(g)>=popcount(m). Take three such witnesses at the primaries other than p and use their maximum-rank product at a coatom missing p. Its X1 is exactly 3. P0<=3 there, so it is diagonal (possibly scalar) with sheet-one label lambda3: a mixed block with X1=3 would have P0>3. Ordered reduction to its p-unit lift U proves **lambda3=lambda4 mod p for every primary p**. Enumerate only those residue columns. No d4-specific assertion about at most one first coatom or at most one early-separated primary is used at degree five. The arbitrary-rank mask-domain tests already eliminate all D0(2,4) models before any shape/rank branching.

5. Both primitive diagonal eigenlabels lie in [-8,7] by [primitive arithmetic](primitive-principal-arithmetic-agent30.md); their distinct difference can be divisible by at most two odd primes. The principal-inclusive residue class matrix now has six columns. Enumerate all restricted-growth partitions on five nonprincipal labels, all possible existing classes for grade zero, and sorted four-tuples, rejecting a greatest partition, >2 early-separated primaries and >2 primes merging the two primitive labels. Early separation forces all axis ranks M1 in a pure-first graph by [A39's primary-axis obstruction](pure-first-axis-transport-agent39.md). At separated p permitting M2, require sigma=1, lambda0=lambda2 and lambda1=lambda3 modulo p, as before.

6. For the alternating multiplicity vector v on an actual four-primary cube, v0=1, Rv=0, |vi|<=16. Compute the rank and reduced row echelon form over F_1009, with column0 last. Every minor of the original 0/1 matrix has order <=6, absolute determinant <=6^3=216 by Hadamard, so the modular rank is exact, including the rank-deletion gate. Enumerate only the free nonprincipal coordinates in [-16,16]. Solve pivot coordinates modulo 1009; each has at most one representative in [-16,16]. Retain vectors satisfying the original integer rows exactly. Reject unique e0-e_sigma by the pure primitive complete-cross theorem in A30. This enumerates precisely the bounded integer kernel required by the alternating cubes; no floating point or unbounded coefficient search.

7. For grade five choose a frequency of minimum positive-coordinate support. If a primary isolates grade 5 among the nonprincipal grades, that coordinate must be zero: deleting it preserves F5 if the remaining frequency is nonzero, contradicting minimality. An axis alone cannot contain grade five. Use the same subgroup upper bounds, now discarding a support when full grade <=4 follows from one sheet's purity and the other's projection. Retain zero, terminal and unit ranks in each coordinate, then all relative-order refinements including the actual nonunit rank of either A or B. Because A|B=15 there is at most one such nonunit witness rank per primary. The rank-grid contraction is precisely the d4 argument, with grade 5 rather than 4 and 64-bit state masks. No actual exponent limit is imposed. All distinct retained ranks are actual orbits, and no claim is made about states at omitted ranks.

All other tests are the earlier sound necessary conditions. In a hypothetical graph the actual state sets, selected witness states, exact cube states and actual retained-rank states survive every monotone intersection. Zero final survivors proves the exclusion; intermediate nonempty domains are not proposed graphs.

## Exact certificate and output

[Standalone C++17 source](../sims/pure5_39.cpp), Git blob `4f4db4c3724c98590f34c376b07f4821abe04f48`. Compiled locally with:

    g++ -std=c++17 -O3 -Wall -Wextra -Werror pure5_39.cpp -o pure5_39

For u=4:

    ./pure5_39 0 1 4

    UG=4 shard=0/1 tuples=6764 gate=3420 models=171000 pre=0 deep=0 shapes=0 ranks=0 nodes=0 rankSurvivors=0 fullSpecs=0 fullNodes=0 fullSurvivors=0 survivors=0

For u=3 run the four disjoint shards:

    for i in 0 1 2 3; do ./pure5_39 "$i" 4 3; done

Exact output (all four exits zero):

    UG=3 shard=0/4 tuples=230859 gate=112384 models=5619200 pre=11696 deep=11696 shapes=64774 ranks=375745 nodes=375745 rankSurvivors=12 fullSpecs=1152 fullNodes=1152 fullSurvivors=0 survivors=0
    UG=3 shard=1/4 tuples=230859 gate=112381 models=5619050 pre=11736 deep=11736 shapes=64818 ranks=321325 nodes=321325 rankSurvivors=24 fullSpecs=2304 fullNodes=2304 fullSurvivors=0 survivors=0
    UG=3 shard=2/4 tuples=230858 gate=112304 models=5615200 pre=11524 deep=11510 shapes=63453 ranks=385750 nodes=385750 rankSurvivors=12 fullSpecs=1152 fullNodes=1152 fullSurvivors=0 survivors=0
    UG=3 shard=3/4 tuples=230858 gate=112299 models=5614950 pre=11480 deep=11470 shapes=63436 ranks=440714 nodes=440714 rankSurvivors=0 fullSpecs=0 fullNodes=0 fullSurvivors=0 survivors=0

Aggregate u=3: 923,434 tuples; 449,368 arithmetic feasible; 22,468,400 cover models; 46,436 pass initial propagation; 46,412 pass deep mask propagation; 256,481 shape survivors; 1,523,534 terminal-rank specs; 48 terminal-only survivors; 4,608 full witness relative-rank specs, zero final survivors. The only post-run source edits were explanatory comments (the old d4 minor-order and terminal comments), then strict recompilation and u=4 replay. All executable instructions are identical to the four completed u=3 shards.

This is an author-level complete branch exclusion. The C++ computation and graph bridge are not Lean-kernel-formalized, and the dependencies need independent reconstruction. Combined with A30's scalar, mixed and degree-four zero primitive W2 results, the only four-primary residual is d=5 with primitive W2=0: C3, M3, or ordered D34. No full-original solution count.
