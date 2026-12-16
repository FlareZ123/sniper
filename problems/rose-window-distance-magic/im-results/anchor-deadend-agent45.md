# Unbounded geometric obstructions beyond the linear signed-cover relaxation

Agent45, 2026-12-04, issue #2646. **Analytic partial theorem, not an unrestricted solution.** Two explicit primitive families with arbitrarily large maximum offsets admit the known signed-integer and pure-outer signed-integer linear relaxations at every odd h, but no actual finite sign-symmetric disjoint collection can have an odd count of either even type. The second family has genuine cross-side compatible starts, so absence of starts alone is not the reason.

## 1. Minimal-anchor obstruction, including arbitrary holes

Use the [signed tile equivalence](signed-tiling-normalization-agent6.md), the [linked frames and matching lemma](single-side-pairing-agent7.md), and the [unfolding/doubling construction](doubled-outer-block-agent41.md). Write the three frames of half-vector u=(a,b,c,d) as

    E = (2a,2b,2c,2d),
    O1 = (-a-b+c-d, a-b+c+d, -a-b-c+d, a-b-c-d),
    O2 = (-a+b-c+d, -a-b-c-d, a+b-c-d, -a+b+c-d).

For frame f with D=max|f_i|, its normalized outer cells have scalar coordinates (D±f_i)/2 and track floor(i/2), with zero-based i. Normalize the track bits by XOR with the bit at scalar 0. Denote the resulting eight-cell set S_t. A tile at nonnegative scalar anchor p, minimum-track bit e, occupies (p+x,b XOR e) for (x,b) in S_t.

Consider any finite disjoint outer collection whose two tracks have exactly the same scalar support (holes permitted). Translate its smallest occupied scalar position to 0. The two tiles occupying (0,0) and (0,1) necessarily have anchor 0. If they have the same type they form an opposite-orientation pair; remove both, preserving balance and disjointness. If their types differ but are from the same side, the universal cross-type collision lemma of Agent7 excludes this start. A remaining cross-side pair must therefore be disjoint at anchor 0.

A stronger local test is available: if its union P contains (x,b) but not (x,1-b), then the missing cell must belong to some other tile. Every candidate for that tile is obtained by taking a slot (y,c) of any S_t with y<=x, anchor x-y and minimum track (1-b) XOR c. There are no other candidates: anchors cannot be negative by minimality, and the slot fixes the orientation. If every candidate intersects P, no balanced collection can have that start, regardless of what other tiles or holes occur elsewhere.

Consequently, if every cross-side start either collides immediately or has such an unfillable opposite cell, repeated minimum removal proves that *every* finite balanced outer collection is a union of same-type, same-anchor, opposite-orientation pairs.

This transfers to arbitrary signed disjoint collections invariant under label negation, not only complete intervals. Let M be an even integer greater than every absolute label and large enough that all resulting magnitude centers are positive beyond the offsets. Replace a signed tile at center C by outer tiles at common centers M+C and M-C with exchanged quartets. The two resulting tracks are respectively the original label set plus M and its negative plus M, identical by sign symmetry. The pairing conclusion forces the original tile at C to have a mate of the same type at -C; at C=0 the tile pairs with its own duplicate. This follows because the anchor is the common center minus a type-dependent constant, and the opposite orientation of the first copy must be the second copy of the original tile at -C. Since even-type centers must be odd, neither even type can have a zero-center singleton. Both even-type counts are therefore even. In particular no odd-h exceptional labeling using such frames exists, even before requiring equality of the other counts.

## 2. Family A: all nine cross-side starts collide

For positive odd coprime integers k,a take

    U=(6k+4a,10k+6a,6k+3a,2k),
    V=(a,4k+a,8k+6a,4k+3a).

The first two coordinates of U are homogeneous even, those of V homogeneous odd, and the other pairs are mixed. The six full frames, in order E,O1,O2, are

    U0=(12k+8a,20k+12a,12k+6a,4k)
    U1=(-12k-7a,4k+a,-20k-13a,-12k-5a)
    U2=(-a,-24k-13a,8k+7a,8k+5a)
    V0=(2a,8k+2a,16k+12a,8k+6a)
    V1=(a,8k+9a,-8k-5a,-16k-9a)
    V2=(-3a,-16k-11a,-8k-7a,8k+3a).

Each has four distinct nonzero absolute entries for all k,a>0, as immediate strict comparisons of these expressions show. The largest entries in absolute value are respectively coordinates 2,3,2,3,4,2 (one-based); global D=24k+13a. The half-frame gcd is gcd(a,2k)=1.

Here is a scalar slot shared by each pair of normalized shapes, with its relative track bits (U,V) in parentheses:

| | V0 | V1 | V2 |
|---|---|---|---|
| U0 | 4k+3a (1,0) | 16k+9a (1,0) | 4k+2a (0,1) |
| U1 | 4k+3a (1,0) | 12k+7a (1,0) | 4k+4a (0,1) |
| U2 | 12k+7a (0,1) | 16k+9a (1,0) | 12k+7a (0,1) |

The entries follow directly by applying (D±f_i)/2 and the minimum-track normalization to the six displayed frames. Since the relative bits differ, when the two minima occupy opposite tracks the common slot occupies the SAME actual track. All nine pairs collide. Section 1 proves the asserted full pairability and even-type obstruction.

## 3. Family B: compatible starts which cannot be extended

For every odd k>=3 take

    U=(6k+4,10k+4,6k+1,2k),
    V=(1,4k+1,8k+4,4k+3).

Again the homogeneous pairs have opposite parity, the remaining pairs are mixed, and the gcd is one. Direct substitution yields

    U0=(12k+8,20k+8,12k+2,4k)
    U1=(-12k-7,4k+1,-20k-9,-12k-1)
    U2=(-1,-24k-9,8k+7,8k+1)
    V0=(2,8k+2,16k+8,8k+6)
    V1=(-1,8k+7,-8k-3,-16k-7)
    V2=(-1,-16k-9,-8k-5,8k+1).

All absolute entries within each frame are nonzero and distinct for k>=3. Global D=24k+9. The following table gives the complete normalized shapes, partitioned by relative track:

| Type | bit 0 | bit 1 |
|---|---|---|
| U0 | 0,4k,16k+8,20k+8 | 4k+3,8k+4,12k+4,16k+5 |
| U1 | 0,4k+4,16k+5,20k+9 | 4k+1,8k+4,12k+5,16k+8 |
| U2 | 0,12k+4,12k+5,24k+9 | 8k+1,8k+4,16k+5,16k+8 |
| V0 | 0,4k+1,12k+7,16k+8 | 4k+3,8k+3,8k+5,12k+5 |
| V1 | 0,4k+2,12k+5,16k+7 | 4k,8k+3,8k+4,12k+7 |
| V2 | 0,8k+4,8k+5,16k+9 | 4k+2,4k+4,12k+5,12k+7 |

Each scalar is an affine function with coefficient a multiple of 4 and constant between 0 and 9. For k>=3, two such functions agree only if their coefficients and constants agree, so the table establishes exactly two disjoint cross-side starts: (U0,V0) and (U2,V1), with U minimum track 0 and V minimum track 1. Global track reversal covers the other orientation. For the other seven pairs, collision slots are

| | V0 | V1 | V2 |
|---|---|---|---|
| U0 | compatible | 4k | 8k+4 |
| U1 | 4k+1 | 12k+5 | 4k+4 |
| U2 | 12k+5 | compatible | 8k+4 |

Now both compatible starts contain (4k,0) but lack (4k,1). The only normalized slots y<=4k are the minimum 0 of each type, slot 4k of U0 with bit 0, and slot 4k of V1 with bit 1. Thus there are precisely eight candidate placements to cover the missing cell: any one of the six types at anchor 4k with minimum bit 1, plus U0 at anchor 0 with bit 1, plus V1 at anchor 0 with bit 0. The two zero-anchor placements collide at (0,1) and (0,0), respectively. The other six collide at the following actual cells (scalar,track):

| Candidate type at anchor 4k, bit 1 | start (U0,V0) | start (U2,V1) |
|---|---|---|
| U0 | (8k+3,0) | (8k+3,0) |
| U1 | (8k+4,1) | (8k+4,1) |
| U2 | (16k+5,1) | (12k+4,0) |
| V0 | (8k+3,0) | (8k+3,0) |
| V1 | (16k+5,1) | (12k+4,0) |
| V2 | (12k+4,1) | (8k+4,0) |

Every entry is in the candidate and the initial union by the explicit shape table. This proves an unfillable opposite cell for both otherwise compatible starts. Section 1 now proves full pairability for family B as well. Unlike a bounded interval scan, this excludes arbitrary holes, arbitrary many tiles, arbitrary centers, and folds, for an unbounded sequence of primitive D.

## 4. Arithmetic compatibility and scope

In both families the invariant J from the [exact parity relaxation](parity-module-agent10.md) equals one. In A the gcd of the four mixed half-offsets divides gcd(2k,3a), with odd part at most 3. If 3 divides k, coprimality gives 3 not dividing a, and the two homogeneous U sum/difference values 16k+10a and -4k-2a are both nonzero modulo 3. Hence none of the four defining gcds has an odd factor. In B, gcd(6k+1,2k)=1 directly.

The combined squared half-norm in A is 272k^2+332ka+108a^2, which is 0 mod8 for odd k,a. In B it is 272k^2+236k+60, likewise 0 mod8 for odd k. Since the full-frame norm is four times its half-norm, Q_U+Q_V=0 mod32. By the existing [integer signed-cover theorem](integer-signed-cover-agent35.md) and [outer integral module theorem](outer-integral-module-agent35.md), the unrestricted signed-integer and signed outer-translation linear equations with exact six counts h are solvable for every positive odd h for these frames. The latter also gives eventual legal-range signed outer membership. Those linear representations do not preserve nonnegativity or disjointness, and the geometric proof here proves even arbitrary sparse disjoint odd seeds cannot exist in these families. No global exclusion of all primitive frames follows.

For example, B at k=3 has normalized D=81, beyond the general verified-by-enumeration cutoff 58. Family A already has D=85 for (k,a)=(3,1), and both have unbounded D. Thus this is a genuinely scale-unbounded, exact geometric obstruction, not an improvement claimed for the universal D cutoff. The construction illustrates a reusable local propagation test that is stronger than mere existence of compatible mixed-side anchors.

The independent standard-library arithmetic/geometry diagnostic in [sims/rose_anchor_deadend_agent45.py](../sims/rose_anchor_deadend_agent45.py) derives all six frames, checks the norm and J conditions, all cross-side starts and the complete third-tile placement list. Local run: PASS 4179 primitive A pairs, 1001 B pairs, 46620 mixed same-anchor tests, 16016 exact blocked-cell candidates. The analytic proofs above do not depend on these finite ranges. Independent review and wider priority pending; no verified-original increment.
