# Exact small-cardinality counting and dimension census (A106)

Companion to [the effective P4 formula](agent106-problem4.md) and [the P6 minimum proof](agent106-problem6.md). These are author-level computational results, not independently accepted exact census proofs yet. Source p.132 (P4), p.136 (P6 and P7), NWEJM 3 (2017), 123–140.

## Theorems at nine and eleven

For every integer n>=0, H(9,n) is the number of entries at most n in the multiset
`[14,15,16,16,18,19,21,22,25]`. In particular H(9)=9. The lexicographically smaller primitive representative under reflection of each class is listed below, with exact sum/difference counts:

| Span | Primitive representative | S | D |
|---:|---|---:|---:|
|14|0,1,2,4,5,9,12,13,14|28|27|
|15|0,1,2,4,7,8,12,14,15|30|29|
|16|0,2,3,4,7,9,13,14,16|30|29|
|16|0,2,3,4,7,11,12,14,16|30|29|
|18|0,2,3,4,7,11,15,16,18|32|31|
|19|0,2,4,8,9,10,15,17,19|30|29|
|21|0,4,6,7,8,14,15,17,21|32|31|
|22|0,5,6,9,10,13,16,17,22|32|31|
|25|0,4,6,8,11,14,19,21,25|34|33|

These nine classes were already listed in Hegarty's 2007 conditional classification; the exact unrestricted quotient enumeration supplies an exhaustion proof. Herrmann's 2026 classification preprint arXiv:2608.22189 may already supply the same exhaustion, so novelty at nine alone is not claimed.

The maximum feasible MSTD Freiman dimension at eleven is exactly D(11)=2. The explicit two-dimensional eleven-point family in the P6 proof gives the lower bound. The exact quotient census below excludes all dimensions >=3, without coordinate bounds. Therefore H(11,n)=3a_11 n^2/pi^2+O(n log n) for a positive effectively computable rational a_11 from P4. Its numerical evaluation is a separate task, not yet claimed here.

## Exhaustiveness at cardinality nine and ten, including dimension one

Use notation N=k(k-1)/2, T=k(k+1)/2, delta positive difference classes, sigma unordered sum classes, E=sum of binomial(m,2) over difference multiplicities. At least one positive difference (largest) is singleton. Consequently E>=2N+1-3delta and E>=3N+3-6delta. If each sum class has at most two off-diagonal pairs, its contribution 2*binomial(t,2)+t*u (u=0 or 1 diagonal) is <=2(t+u-1). Summation gives E<=2(T-sigma)<=2T-4delta-4 by MSTD. Thus delta<=2k-5 and 2delta>=N-2k+7. At ten this is impossible: delta<=15 and delta>=16.

At nine, the only possibility is delta=13. Equality of both bounds forces E=34 and sigma=28, exactly one singleton difference class with every other multiplicity 2 or 3 (equality in m choose 2>=2m-3), and no sum class consisting of one off-diagonal pair plus its diagonal (it would contribute 1 rather than 2). Order points a0<...<a8. The second largest distinct difference must have two representations, so a8-a1=a7-a0. Remove these and the diameter. The next largest value is the maximum of a8-a2, a7-a1, a6-a0, and must again tie (any other cell lies strictly below at least one of these three frontier cells). If a8-a2=a6-a0, then a8+a0=a7+a1=a6+a2, using the first tie: three disjoint off-diagonal pairs, contradiction. Otherwise reflect if needed so a8-a2=a7-a1>a6-a0. The ties give a2-a1=a1-a0. The resulting sum a0+a2=2a1 admits no additional off-diagonal pair, since every point above a2 is greater than a0+a2-a0=a2, and all other pairs from the first three have distinct smaller/larger sums. This contradicts the prohibited sum class. Hence at nine and ten every MSTD pattern contains the symmetric triple seed used by P6, including dimension one.

All possible patterns are reached by quotienting the seed along noncollapsed pair-sum coincidence lines. The proof of exact modular faithfulness and quotient coverage is the same as P6. The code [freiman_count106.cpp](../sims/freiman_count106.cpp), exact tested blob 71eb13d0c577db1cb8bd2486b180fd421aa35748, continues the search to dimension one. In dimension two the exact canonical GL(2,p) key enumerates all independent ordered bases from the six centered seed points, or one seed point and one extra point when the seed has rank one. Normalize each basis to the standard basis; encode the three unoriented +/- seed pairs and the unordered extras, sorting both groups. Equality of keys exhibits an invertible linear map and a seed-preserving permutation, so it only merges isomorphic patterns. No heuristic hash equivalence is used (unordered_set checks full keys). For each surviving one-dimensional MSTD pattern, recover integer coordinates using independent original relation rows selected modulo p, anchor one point at zero, and take signed cofactors by exact Bareiss elimination. Check every pair-sum equality against the modular pattern, directly count integer sums/differences, translate to min=0, divide by the gcd and select the lexicographically smaller reflection. Store the full normalized integer tuple. Since primitive rank-one patterns are unique up to reflection, this counts exact affine classes.

Completed local run n=9, byte-matched source:
```
n=9 d=6 states=1 next=15 groups=375 collapsed=30 duplicates=330 terminal=0 examined=0
n=9 d=5 states=15 next=366 groups=4236 collapsed=407 duplicates=3463 terminal=0 examined=0
n=9 d=4 states=366 next=9171 groups=74138 collapsed=8881 duplicates=56086 terminal=0 examined=0
n=9 d=3 states=9171 next=0 groups=1178743 collapsed=186897 duplicates=847476 terminal=0 examined=0
COUNT n=9 dim2_allowed=991846 dim2_unique=144370 terminal_groups=8797728 collapse=2053538 examined=3845595 total=9
```
The ten-point complete census is still running at this checkpoint, so no exact total at ten is claimed.

## Exact eleven-point dimension bound

The P6 two-singleton symmetric-triple proof applies unchanged to k=11: delta<=16 and 2delta>=N-2k+10=43, impossible. The [eleven-point search](../sims/freiman_dimension11_106.cpp), exact tested blob 0fde4ebc6ac70cf468d574732145817ec45623d4, extends the P6 algorithm to k=11 and stops after checking dimension three. Prime 65521 remains larger than every nonzero rank minor, since all original rows have coordinate sum zero and norm <=sqrt(8), rank at most 10, Hadamard bound 8^5=32768. In particular every exact rational rank/collapse/parallelism test is faithful modulo p. Two-point sum partitions determine differences; terminal DSU and the safe bound 4g<=D-S are identical to P6. Completed local output:
```
n=11 d=8 states=1 next=16 groups=1043 collapsed=49 duplicates=978
n=11 d=7 states=16 next=555 groups=13959 collapsed=739 duplicates=12665
n=11 d=6 states=555 next=31051 groups=397994 collapsed=24187 duplicates=342756
n=11 d=5 states=31051 next=1918804 groups=17540762 collapsed=1263660 duplicates=14358298
n=11 d=4 states=1918804 next=0 groups=797304078 collapsed=71290197 duplicates=0 terminal=726013881 examined=62606371 elapsed=433.366
NO MSTD dimension >=3 n=11
```

All counts are derived from finite patterns in the universal quotient, not bounded integer grid enumeration. To reproduce, compile the two C++ sources with g++ -O3 -std=c++20 and execute freiman_count106 9 or 10, and freiman_dimension11_106 11. The P4 formula Python selftests and both censuses have a push-triggered CI replay at commit 50803408503fce9bd86fc44c2718f92f409a4f3d. No claim of full Lean formalization is made.
