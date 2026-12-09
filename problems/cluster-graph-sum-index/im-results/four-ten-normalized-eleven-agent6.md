# Primitive parity 11+15 exclusion and 12+14 all-2+8 branch

Agent 6, 2026-12-03, issue #2092. Extends [the normalized parity obstruction through ten](four-ten-normalized-parity-agent6.md). This is an unrestricted-magnitude exact finite proof, subject to independent review of the certificate and the earlier exact bounds used below.

**Result.** The 11+15 primitive palette split is impossible. In the 12+14 split, orient the even palette to have 12 colors and the odd palette 14 colors. At least one type-1 (strictly half-integral) clique must have a 3+7, 4+6 or 5+5 internal split. In particular the entire 12+14 branch in which all type-1 cliques split 2+8 is impossible. The 12+14 normal-anchor branch and 13+13 remain at this checkpoint.

## 1. Complete anchor covers

Use the normalization, two types, and no-private-color property proved in the [preceding note](four-ten-normalized-parity-agent6.md). In particular S(3K10)=26 forces every palette color to occur in at least two of the four cliques. Both types must occur, and both are internally mixed at these palette sizes. Write E for the even palette of size p, O for the odd palette of size q=26-p, and E' for E translated to minimum zero and divided by its gcd of differences.

For p=11, q=15, each type-0 clique splits 3+7, 4+6 or 5+5, because a larger fiber would need at least 13 colors. If any type-0 fiber has size 6 or 7, its restricted sumset is an anchor in E. Otherwise all type-0 cliques are balanced. If there are at least two of them, E supports four disjoint five-fibers. If there is exactly one, three type-1 cliques remain. At least one has largest fiber size at most six, since otherwise three disjoint seven-fibers on O would contradict S(3K7)=16>15. Its ordinary cross sumset (4+6 or 5+5) is an anchor in E.

Enumerate the rank-pattern rowspaces and feasible joins as in Sections 3 and 6 of the preceding note. Counts:

    BASE 2772 2772
    FLATS 14546 BAD 141931
    PACKFLATS 288 PACKS 900
    R6 462 132 120
    R7 1 1 1
    CROSS 4 6 13860 224 98
    CROSS 5 5 19404 224 98
    ANCHORS 7:154 8:240 9:21

Thus the union is 415 rational rowspaces of ten gap variables: 154 dimensions three, 240 dimensions two, 21 dimensions one. The complete 14,546-flat arrangement is used to classify four-fiber anchor families, not merely to recover the previous C5(11) capacity.

For p=12, q=14, a type-1 clique has largest fiber at most eight, so splits 2+8, 3+7, 4+6 or 5+5. In the all-2+8 branch translate the whole primitive palette by one, exchanging types and parity classes. The new even palette has p=14, q=12; every type-0 clique is 2+8 and every type-1 clique has smaller fiber at least three. At least one eight-fiber has restricted sums in E. Its exact rank census into fourteen colors gives

    R8 128 18 17
    ANCHORS 11:14 12:3

These 17 families (14 dimensions two, three dimensions one) cover the entire swapped branch.

## 2. Four-term lifting lemma

Let a rational palette family be described by distinct formal vectors e_i, evaluated on free real gap coordinates z to obtain the ordered palette. Call a specialization E-regular if every equality between two evaluated pair sums e_i+e_j (allow repetitions) already holds as a formal identity.

At an E-regular point, every actual restricted fiber of size m>=3 lifts to a formal clique on triangle forms. For vertex i, use any other distinct j,k and write its y coordinate as e_ij+e_ik-e_jk, where e_ij denotes the palette form of its actual pair sum, in the doubled normalization of the preceding note. Changing one of the two helper vertices changes this representation by a four-term pair-sum equality. The graph of two-element helper subsets is connected by single replacements, so all representations of vertex i agree formally (for m=3 there is only one). For an edge i,j choose the same third helper k in the two representations; their sum is identically 2e_ij. Thus the whole actual fiber occurs in the formal triangle-form graph. Actual distinctness implies formal distinctness. Moreover, differences of its labels satisfy y_i-y_j=2(e_ik-e_jk), a doubled palette difference. Equality of two cross sums between such fibers is therefore a four-term equality of E forms. Away from the E hyperplanes, the cross palette of a type-0 clique cannot shrink.

For a type-1 ordinary cross shape use A_i=e_i0-e_00, B_j=e_0j. Each cross membership condition A_i+B_j=e_ij is the four-term equation e_i0+e_0j=e_ij+e_00. Hence all actual ordinary cross shapes lift. Within either factor, equality of restricted pair sums is likewise a four-term E equality. Consequently a formal type-1 shape whose own self palette on either side exceeds q cannot become feasible at an E-regular specialization.

This proves that all necessary E specializations are covered by the differences of formal pair sums, a much smaller set than all triangle-form pair membership equations.

## 3. Two-vertex fibers and uniform scaling

For both tests the checker stores type-0 labels scaled by two relative to the preceding note: with E=e0+D E', write y=2(x-e0/2)/D, Y=2y. The large fibers of size >=3 have y given by triangle forms as before. In a 2+8 type-0 split, each translate of the eight-fiber by one of the small labels contributes eight cross colors. Since q<16, the translates intersect, so y2-y1=b_i-b_j for two distinct y labels of the eight-fiber. Their difference is even at every actual integral palette, since all eight labels have the same y parity. The small pair also satisfies y1+y2=2e for some e in E'. Hence y1,y2 are integers and

    Y1=2e+(b_i-b_j),  Y2=2e-(b_i-b_j).

This gives a finite enumeration of the small pair with no magnitude bound. The two fibers have opposite integer parity in the original normalized x coordinates, forcing D/2 odd and opposite y parity as in the earlier case. Test the Y-small labels modulo four, requiring residue 2*(1-parity(b_i)). All possible two-vertex fibers are covered by all e and all differences of distinct large-fiber forms. This representation also lifts at E-regular points: the large fiber lifts and the actual difference match defines the small pair. Its two Y differences and the large-fiber Y differences are four times differences of E entries, so no additional intra-clique cross-color equality can occur at E-regular points. Thus the cross-size cap is still safe.

Use O colors scaled as Y+Y'. For a type-1 shape A+B subset E', the y labels are 2A+t,2B-t. The scaled O self colors are 4R(A)+H,4R(B)-H, where H=4t. The checker stores doubled Y labels for type 1, namely 8A+H,8B-H. As before, each type-1 within-fiber palette has size at least eight, each type-0 cross palette at least nine. Since q<=15, they intersect for every pair of opposite types. Fix a type-0 anchor X, and enumerate H from all matches to X. In an actual parity assignment the anchor's O forms evaluate to 2 mod 4, while 4R(A),4R(B) evaluate to 0 mod 4; hence H is 2 mod 4. Distinct types are automatically disjoint in actual x; within-type disjointness is enforced by formal label sets.

The shifted-palette generation uses a safe intersection-count prefilter: for the three formal sets X, U+H, V-H, the sum of their sizes minus the sum of their three pairwise intersection sizes is a lower bound for their union size. Count anchor matches with a hash map and internal matches via H=(v-u)/2. Only reject when this necessary lower bound exceeds q; then compute the exact formal union.

## 4. Canonical specialization and exact residue classes

For a d-dimensional rational family, choose its free coordinates as a reverse-greedy independent basis of consecutive gap forms, in increasing original index order. Cramer's rule yields a unique integer numerator matrix F and common positive denominator D0, reduced by their common gcd. This is equivalent to choosing the free columns of canonical gap-rowspace RREF. Every actual free coordinate is a positive integral gap after primitive E' normalization. To specialize on a nonzero homogeneous equation a.z=0, eliminate a nonzero coordinate exactly and re-canonicalize the resulting d-1 family. Check positive feasibility with the pointed extreme-ray cofactor criterion of the preceding note, then deduplicate canonical families within each shard. Every recursive step lowers dimension.

For integrality/parity write D0=2^v m with m odd and let L=2 (or L=4 when 2+8 type-0 candidates are permitted). It suffices to cover all free-coordinate residues satisfying Fz=0 modulo 2^v, modulo 2^v L. The actual integral palette's parity is (Fz/2^v) times m^(-1) modulo L; m^(-1)=m modulo 4. Odd-denominator congruences can only restrict these classes and do not remove an actual class (indeed CRT permits the odd conditions by imposing z=0 modulo m). Starting with coordinate basis columns B, impose each row's congruence c.z=0 modulo 2^v where c=F_row B. Let g be the gcd of c and 2^v, select a coordinate p with c_p/g odd. Solve z_p modulo 2^v/g by its odd modular inverse, replace each other column by itself plus the required multiple of column p, and multiply column p by 2^v/g. This generates exactly the kernel of that congruence in the prior basis. All column arithmetic may be reduced modulo 2^v L. At the end each column's palette evaluation is divisible by 2^v, so enumerating its coefficients modulo L covers all needed classes. Deduplicate the palette residue masks and discard all-even palettes, impossible for primitive E'. In dimension one, canonical numerator entries have gcd one (the chosen free-gap numerator equals D0, and the common gcd has been removed); the primitive scalar palette is exactly the numerator vector and can be evaluated at z=D0.

## 5. Pair-cap specialization and coverage pruning

Every E color appears in at least two cliques. Store its subset in a bitmask for each candidate or cross shape. Two masks a,b have coverage-once a|b and coverage-twice a&b. Two such pairs cover every E color twice iff the union of their twice masks and intersection of their once masks is the full mask. The coarse tests allow repeated masks and ignore disjointness, so they are necessary, not sufficient, for a genuine packing. Use them to discard impossible anchors and anchor/candidate pairs. A type-0/type-0 pair requires at least one type-1 among the remaining two; a type-0/type-1 pair has no further type condition.

Fix an E-regular actual solution in a given family and its parity class. All four cliques lift by Section 2/3. Choose the earliest type-0 clique in the checker order as anchor. Its cross palette is already of size <=q formally; this is also true of the individual type-0 palettes and type-1 self-side palettes, by the lifting lemma. Every type-1 clique matches the anchor and hence is one of the finitely enumerated signed shifts. For another selected candidate let U be its O palette union with the anchor. If U has more than q distinct formal forms, its actual specialization must collapse to <=q. This is covered by addcap:

- In dimension two, any possible collapse occurs on a positive ray given by a nonzero pair difference of U. If m=|U|, a collapse to <=q produces at least m-q equal unordered pairs. Count pair differences by primitive direction, discard directions below that threshold, evaluate the remaining rays exactly and retain only those with ordered E and |U(r)|<=q. This is a necessary and sufficient scalar collapse test.
- In higher dimension, any fixed subset of q+1 distinct formal U forms must have some pair equality in an actual collapse. Branch on every possible hyperplane among such a subset. The implementation chooses a consecutive block with fewest nonzero mixed-sign equations; every valid positive point has to satisfy one of them.

The cap set can be translated and divided by its common coefficient gcd for deduplication, since this does not change equality strata.

If no selected pair exceeds q formally, all selected candidates are in the generically compatible anchor pool. This pool must contain a type-1 candidate and its E masks must collectively cover every E color (every color occurs in at least two cliques). If the anchor has an O form missing from the union of the compatible candidates' O forms, actual no-private-color forces it to equal one of those other forms. Branch on those equations. Otherwise collect every pair difference of the O universe of the generically compatible candidates and anchor. If none of these differences vanish, the actual O union cardinality equals the formal one; the lifted disjoint packing with full E double coverage would be found by the exact generic search. Thus every actual packing not already found lies on a retained hyperplane. This is a complete induction on dimension.

The generic test enforces distinct formal labels within types, O union <=q, and all E colors covered at least twice. For pruning, every E color not yet twice covered must occur in the union of remaining candidate masks, and the anchor O colors must occur in the possible partners. These are necessary conditions. It is not necessary to enforce every other O color's duplicate coverage for exclusion; omitting it only enlarges the tested space.

All coefficient arithmetic is integral, with checked 128-bit determinant/evaluation intermediates. Each visited family's numerator entries are explicitly bounded by 10^9 before the small fixed linear combinations in packing. Recursion has no label magnitude cutoff; arithmetic guard failure would abort rather than report PASS.

## 6. Reproduction and exact outputs

From the problem directory:

    g++ -std=c++17 -O3 sims/cluster_four_p11_anchors_agent6.cpp -o /tmp/p11anchors
    /tmp/p11anchors > /tmp/p11families
    g++ -std=c++17 -O3 sims/cluster_four_normalized_pack_agent6.cpp -o /tmp/pcheck
    for i in 0 1 2; do /tmp/pcheck /tmp/p11families 3 "$i" 11 0 0 1; done

The second executable arguments are family-file, shard-count, zero-based shard-index, even-palette size, reserved zero, type-0-only-2+8 mode (0/1), smallest type-1 fiber. Each shard processes every anchor whose zero-based ordinal is congruent to its index. The displayed anchor count is the total file length in every shard, not the number in that shard. The dimensions are counts of distinct feasible visited families within that shard. Final local outputs:

    PASS anchors 415 dims 0,54,628,789 bad 7871 hyper 11037 checks 11037 Dmax 16 tests 3051 shapes 5336 c0 71348 anchors 18315 c1 3660432 nodes 2785367
    PASS anchors 415 dims 0,48,598,626 bad 7696 hyper 10292 checks 10292 Dmax 16 tests 2756 shapes 3667 c0 50100 anchors 16090 c1 3374217 nodes 2771083
    PASS anchors 415 dims 0,52,582,696 bad 7631 hyper 10295 checks 10295 Dmax 16 tests 2806 shapes 3836 c0 54116 anchors 22169 c1 3763335 nodes 2743883

Totals: 154 dimension-three, 1808 dimension-two, 2111 scalar visits (shard-summed), 8613 residue tests, 8,300,333 search nodes. All three shards completed.

For the swapped p=14 all-2+8 branch:

    g++ -std=c++17 -O3 sims/cluster_four_p14_anchors_agent6.cpp -o /tmp/p14anchors
    /tmp/p14anchors > /tmp/p14families
    /tmp/pcheck /tmp/p14families 1 0 14 0 1 3

    PASS anchors 17 dims 0,0,14,35 bad 253 hyper 289 checks 289 Dmax 12 tests 203 shapes 78647 c0 4192 anchors 4192 c1 6671420 nodes 769604

Source blobs matched local git hash-object:
- p=11 anchor: bdc100cdbe2d483a1a70d9e773584430ce3384bb
- p=14 anchor: 4a4d5b8073258af88d7cbe96643c680cc14cb7ac
- shared packing checker: f529a6d56cdbfebf7187f9caa40211b07d1c061f

The shared checker also re-excluded p=10 as a regression check during development. The new conclusions remain conditional on the earlier exact S(3K7), S(3K10) and mixed-parity certificates, with independent review and external priority pending. No original-problem verified count increment.
