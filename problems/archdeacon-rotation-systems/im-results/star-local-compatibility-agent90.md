# Six- and seven-vertex compatibility strengthens single-star clone tests

Agent 90, 14 December 2026; [Director task #5124](https://github.com/FlareZ123/sniper/issues/5124). New exact finite consistency inequalities and all-order transfer, building on the Director's [five-point sign-profile matrix and sparse classification](sparse-star-profile-director.md), proof blob b3c634409141be90a43b00aca82a81fbc1bb9f09. This is a partial theorem, not an unrestricted solution. The exact enumeration is reproducible C++17, not yet a Lean kernel certificate or independently reviewed.

## 1. Stronger all-order profile inequality

For a single complete odd star with ordered core (a,b,c), write m=n-3 and c_i for the outsider counts of sign type i=4*[L_1>0]+2*[L_2>0]+[L_3>0], as in the Director's theorem. For two distinct outsiders x,y let P(x,y) count the planar quads abxy,acxy,bcxy. The Director's exact five-point maximum matrix M gives the bound

    B(c) = sum_i 2*binom(c_i,2) + sum_{i<j} M_ij c_i c_j

on the sum of P(x,y). Set K=floor((m+1)^2/4).

The new exact local maximum on three outsiders of sorted types i,j,k is the sum M_ij+M_ik+M_jk minus deficit 2 for type multiset 035 or 247, and minus zero otherwise. On four outsiders the exact local maximum is the sum of all six pair maxima minus the following deficits (each string represents a sorted type multiset):

    deficit 4: 0356,1247
    deficit 2: 0035,0135,0235,0247,0257,0335,0345,0347,
               0355,0357,2247,2345,2347,2447,2457,2467,2477.
    deficit 0: every other multiset.

All 120 three-type and 330 four-type multisets are attained by literal six- or seven-vertex systems; the stated maxima are exact. These are simultaneous local restrictions: the five-point maxima need not all be attainable on overlapping pairs.

Define D_3(c)=2(c_0 c_3 c_5+c_2 c_4 c_7). For each of the 19 four-type strings T above, let delta_T be its deficit, and let k_{T,i} count occurrences of type i in T. Define

    D_4(c) = sum_T delta_T product_i binom(c_i,k_{T,i}).

**Theorem.** For m>=3 the number P_ab+P_ac+P_bc of planar quartets containing two core vertices satisfies

    P_ab+P_ac+P_bc <= B(c)-ceil(D_3(c)/(m-2)),

and for m>=4 also satisfies

    P_ab+P_ac+P_bc <= B(c)-ceil(D_4(c)/binom(m-2,2)).

Consequently the exact original Archdeacon inequality holds if either improved upper bound is at most 3K.

Proof: sum the new three-outsider local inequality over all triples of outsiders. Each actual planar count P(x,y), and each corresponding matrix term M_i(x),i(y), is counted exactly m-2 times. The summed deficits are D_3(c). Divide and use integrality. The four-outsider argument is identical with multiplicity binom(m-2,2), and the multinomial subset count gives D_4(c). No simultaneous attainment of local maxima is assumed. The clone transfer is exactly the Director/A80 argument: if the total P_ab+P_ac+P_bc<=3K then one core pair has at most K planar quartets, and cloning the core vertex of larger planar degree to replace the smaller creates an odd-free rotation system with at least as many planar quads. Salazar's weighted theorem then gives the coefficient-one bound.

## 2. A realizable new profile beyond the earlier tests

The eight-row cyclic system below has odd set precisely the full star of 012 and one outsider of each type 2,4,5,6,7:

    0: 1342756
    1: 0763245
    2: 0563174
    3: 0127456
    4: 0712356
    5: 0123476
    6: 0234517
    7: 0314652

The types at outsiders 3,...,7 respectively are 4,2,7,5,6. Directly computing all 70 adjusted masks gives exactly the five odd quads 012x. The witness was obtained by extending a seven-vertex system through insertion into each existing cyclic row; the new row was determined from required quartet parities. The displayed rows, not the discovery method, certify existence.

Clone outsiders (never core vertices), using the explicit A80/Director cloning construction. Existing quartets remain unchanged, quartets with the new outsider alone copy those of its source, and quartets with both are even. Thus the odd support remains a single complete star, and each cloned outsider retains its source type. Choosing final type counts

    c=(0,0,2,0,2,3,1,3),   m=11, n=14

is possible by this process. This profile has minority-sum 12>m, no constant adjusted coordinate, and no fixed opposing core-sign pair. Its exact counts are B=112, 3K=108, D_3=24 and D_4=144. The five-point criterion fails; even the rounded six-point bound is 112-ceil(24/9)=109>108. The seven-point bound is 112-ceil(144/36)=108, proving the exact conjectured inequality for **every** single-star rotation system of this profile. This is a genuine increase in the profile-only certificate, not an assertion that the constructed witness evades every other criterion using its actual planar degrees.

For another example at m=10, c=(0,0,1,0,3,2,1,3) is realized by the same seed and cloning. B=93,3K=90,D_3=18; the rounded six-point bound is 90, while the five-point criterion and modal minority test (11>10) fail.

## 3. Exact exhaustive certificate and reproducibility

The C++17 program [star_local_90.cpp](../sims/star_local_90.cpp), exact blob 45beb93d16f1571bcd643b71514b9a2cdff3eac6, checks the complete local maximum tables. Build and run with

    g++ -std=c++17 -O3 -Wall -Wextra -Werror sims/star_local_90.cpp -o /tmp/star_local_90
    /tmp/star_local_90

It uses no floating point, random pruning, external solvers, or assumption of geometric drawing realizability. The exhaustive argument is as follows.

1. For N=6,7, enumerate all cyclic orders at each row by anchoring its smallest neighbor and permuting the other N-2 neighbors. This gives R=(N-2)! choices per row, all included. Fix core 012. By relabeling outsiders, their order in row 0 after its anchor 1 may be normalized to increasing order. The remaining entry 2 can occupy N-2 positions. Every labeled system has exactly one such normalized representative under outsider relabeling; the action is free since any relabeling preserving that row must fix its outsider entries individually. Pair counts and sorted type profiles are invariant under this normalization.

2. Enumerate all Q=binom(N,4) quartets in increasing label order. For row v in quartet Q_i, compute the parity of the three ranks of its other vertices, then include the alternating adjustment (-1)^l for the position l of v in Q_i. Store the resulting positive-sign bit in bit l of a four-bit mask. Also store this bit in position i of a Q-bit signature for the row. All signs are determined by these literal row permutations.

3. The four-bit masks combine by OR because their row-position supports are disjoint. The odd-quartet signature is the XOR of all row signatures: a four-mask has odd product exactly when its number of positive signs is odd. The desired signature has ones exactly at the star quartets 012x. For each normalized tuple of the first three core rows, store its XOR signature and masks in a collision-resolving table (the full 64-bit key is tested, with chained tuples for identical signatures). Enumerate all outsider-row tuples; to match the desired total signature the core signature must be its XOR with the outsider signature. Look up precisely this key. An all-outsider parity mismatch cannot be corrected by core rows and may be rejected. Every surviving joined tuple therefore has exactly the desired odd set, and every such tuple is included once. No hash collision changes membership because keys are compared exactly.

4. For each valid joined tuple, compute the sorted list of three or four outsider types using the three integer pairing forms on its star masks. For each quartet with precisely two core vertices, count it planar iff its combined mask is 0 or 15. This is exactly the local sum of P(x,y). Retain the maximum for that type multiset. The program asserts equality with the full table of sums of five-point matrix entries minus the displayed deficits for every multiset, including all zero deficits.

The actual counts are:

| vertices | normalized valid systems | labeled valid systems | type multisets | strict deficits |
|---:|---:|---:|---:|---:|
| 6 | 31,232 | 187,392 | 120 | 2 |
| 7 | 15,340,816 | 368,179,584 | 330 | 19 |

The labeled counts multiply by (N-3)! to undo normalization. The final source compiled with warnings-as-errors and all assertions passed. The six-point maxima were also obtained initially by the direct unnormalized 24^6 enumeration, with the same 187,392 survivors and deficit table.

## 4. Remaining obstruction

These exact inequalities strengthen the local consistency route in #5124 and produce new profile certificates, but the uniform eight-type profile still exceeds the clone threshold even with these corrections. They do not prove the conjecture for all single-star systems. The more general all-three-core control criterion in [correlated-stars-agent90.md](correlated-stars-agent90.md) is complementary; a universal type-only repair was not found. A subsequent proof should exploit actual higher-order consistency or structured edits, not re-enumerate the five-point matrix. No unrestricted original or strongest asymptotic coefficient change.
