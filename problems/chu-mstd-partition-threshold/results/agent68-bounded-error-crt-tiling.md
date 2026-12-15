# Bounded-error MSTD interval partition threshold by a perfect CRT affine tiling

**Agent 68, 2026-12-15. Complete author-level mathematical companion theorem; independent review and external priority clearance pending.** This improves the independently obtained logarithmic bounds of Agents 33 and 116 for Future Work Question 4 of Chu–Luntzlara–Miller–Shao, *Infinite families of partitions into MSTD subsets*, INTEGERS 19 (2019), A60, p. 12 ([arXiv:1808.05460v2](https://arxiv.org/abs/1808.05460v2)). It is not a second count of the Q5 monotonicity disproof. The hole-transport device is adapted from Gruslys, Leader and Tan, *Tiling with arbitrary tiles*, Proc. London Math. Soc. 112 (2016), 1019–1039 ([arXiv:1505.03697v2](https://arxiv.org/abs/1505.03697v2), Section 2). The key use here is **pairwise coprime, unequal prime factors with affine one-hole packings**, making the product cyclic by CRT. Agent 33 independently obtained the same CRT/hole-transport construction in the concurrent [bounded-error theorem](agent33-bounded-error-threshold.md), exact proof blob `7b9cdd179b507009939bbdb62e076493c3600e91`, first published before this checkpoint. The present independent construction uses 56 rather than 57 prime factors and the different whole-tile Sidon absorber of A116; it is supporting evidence, not a second claimed discovery. See [signed review of A33](review-agent68-bounded-error.md). The explicit 56 finite prime certificates remove any dependence on character-sum estimates for the MSTD theorem.

## Theorems

Let H={0,2,3,4,7,11,12,14}. There exists a finite positive integer B such that Z admits a B-periodic partition into affine copies of H, with a uniform finite bound on tile diameters. In particular every interval of length n has a packing by eight-element MSTD sets with at most a fixed number of uncovered points, independent of n.

If R(k) is the smallest threshold such that every integer interval of length at least R(k) has a partition into k nonempty MSTD subsets, then
```
8k <= R(k) <= 8k + O(1).
```
The additive constant is absolute and deliberately enormous; the proof is asymptotic, not a practical exact threshold at small k. The lower bound is the known minimum-cardinality-eight theorem of Hegarty (2007), also cited in the source question. The upper bound resolves the bounded-error follow-up explicitly raised in Agent 116's logarithmic proof.

## 1. Fifty-six pairwise coprime one-hole factors

For each of the following (p,a), p is an odd prime congruent to 1 modulo 8, and a+H is a transversal of the eight cosets of the multiplicative subgroup G_p of order (p-1)/8:
```
(73,32),(89,37),(113,92),(137,103),(193,3),(241,33),
(257,115),(281,102),(337,23),(401,161),(409,126),(433,393),
(449,179),(457,261),(569,198),(577,373),(601,270),(641,249),
(673,74),(769,277),(809,120),(857,732),(881,802),(929,333),
(937,68),(953,512),(977,151),(1009,428),(1033,320),(1049,209),
(1097,94),(1129,356),(1153,273),(1193,327),(1201,69),(1217,49),
(1249,43),(1289,594),(1297,758),(1321,10),(1361,400),(1409,133),
(1433,440),(1481,28),(1489,225),(1601,1340),(1609,775),(1657,352),
(1697,465),(1721,15),(1753,7),(1777,304),(1801,15),(1873,169),
(1889,76),(1913,164).
```
A compact certificate is that the eight numbers (a+h)^((p-1)/8) mod p, h in H, are nonzero and pairwise distinct. Since the multiplicative group of the prime field is cyclic, these labels distinguish the eight cosets of G_p. Alternatively, the supplied Python certificate explicitly enumerates G_p={g in 1..p-1 : g^((p-1)/8)=1 mod p} and checks that all g(a+h) mod p are exactly the list 1,...,p-1 without repetitions. The latter is a direct finite identity and requires no finite-field structural theorem.

Thus F_p minus {0} is partitioned into affine H-sets g(a+H); translating the packing gives the same property for F_p minus any singleton. The factors are distinct primes, all at least 73. The finite identities are certified in [Python](../sims/check_crt_tiling_agent68.py) (55,688 nonzero residues) and [Lean](../sims/ChuCRTTiling68.lean) (primality by trial divisors 2..44, distinct primes and distinct nonzero modular power labels).

Call a tile in a product of these cyclic groups an axis-affine H-set: all coordinates but one are fixed, and in the remaining coordinate its elements are a+d h, h in H, with d nonzero and the eight entries distinct. We will also use this definition for the additional factor Z/16.

## 2. Hole transport in an unequal-factor product

The following two elementary observations are valid for any finite list of our prime factors, including lists obtained by reordering the factors. All tilings below use axis-affine H-sets.

**Singleton lemma.** For a nonempty product P of prime factors and any x in P, P minus {x} is tilable. The one-factor case was proved in Section 1. For a product P' times Q, with x=(x',y), tile (P' minus {x'}) times {z} separately for every z in Q by induction. The remaining fiber is {x'} times Q; tile it except y by the one-factor property. All pieces are disjoint.

**Transport lemma.** Suppose P minus X is tiled, x in X, and Q is a new prime factor. Then P times Q can be tiled except
```
(X minus {x}) times {0}, together with (0_P,1).
```
To prove this, use the given tiling in the layer P times {0}. In the fiber {x} times Q, tile all points except (x,1); its point (x,0) was vacant. For each layer z not in {0,1}, tile (P minus {x}) times {z} by the singleton lemma. In the layer z=1, tile (P minus {0_P}) times {1} by the singleton lemma. No point of the fiber chosen earlier lies in this last layer, and in the other layers it was precisely the omitted point. The only uncovered points are the stated new holes. This proves the lemma, including x=0_P.

Now let P be the product of all 56 prime factors. Write e_i for its i-th corner, namely coordinate i equal to 1 and every other coordinate zero. For any prescribed subset S of m distinct corners with
```
m = 1 mod 8,  1 <= m <= 33,
```
P minus S is tilable. Reorder the coordinates so that the m selected coordinates are last, and let P0 be the product of the other 56-m factors. It is nonempty and |P0|>=73>m. By the singleton lemma, P0 has a tiling with one point omitted. Remove exactly (m-1)/8 whole tiles from this tiling; they exist since |P0|>=m and |P0|=1 mod 8. This produces m holes X in P0. Adjoin the selected coordinates one at a time, applying the transport lemma to an as-yet-untransported original hole, embedded with zeros in the newly adjoined coordinates. After m steps all original holes have been moved to the selected corners, and no new holes other than those corners have been created. Reversing the coordinate order yields the desired tiling of P minus S. No identical-factor symmetry or equal moduli assumption is used.

## 3. A finite horizontal layer construction

In Z/16, the eight elements of H are distinct. For each n in Z/16, let f(n) be the least nonnegative residue of 3n modulo 8. For each of the f(n) indices j=0,...,f(n)-1, designate a different corner of P, with no corner reused for any other (n,j). This is possible because
```
sum_{n=0}^{15} f(n) = 2(0+1+...+7)=56.
```
At that corner c place one horizontal tile (n+H) times {c} in (Z/16) times P. Distinct horizontal tiles use different corners, so they are disjoint, even if their first-coordinate projections overlap.

At a fixed first coordinate x, the occupied corners form a set S_x of cardinality
```
m(x)=sum_{h in H} f(x-h).
```
The arguments are taken modulo 16, which preserves their residues modulo 8. Because sum H=53 and |H|=8,
```
m(x) = 3(8x-53) = 1 mod 8.
```
The direct finite list for x=0,...,15 is
```
33,33,25,25,25,33,25,25,33,33,25,25,25,33,25,25.
```
Therefore Section 2 tiles P minus S_x in each layer x. These 16 independently chosen vertical tilings, together with the horizontal tiles, give an exact partition of (Z/16) times P into axis-affine H-sets. There are no overlaps or omitted points. This step is the finite periodic analogue of the special direction in Gruslys–Leader–Tan.

## 4. CRT and lifting to a periodic integer tiling

Set B=16 times the product of the 56 listed primes. These 57 moduli are pairwise coprime, so the Chinese remainder theorem identifies (Z/16) times P with the cyclic group Z/B. Under the inverse isomorphism, any axis-affine H-set is an affine residue set
```
{a+d h mod B : h in H}.
```
Indeed a is the inverse CRT image of its coordinate offset vector; d is the inverse CRT image of the vector whose nonzero entry is its slope in the active coordinate, with all other entries zero. The slope d is nonzero modulo B, and the eight residue entries are distinct. Thus the product tiling is an exact partition of all B residues into B/8 affine H-sets. This is a finite existence construction; B has 164 decimal digits and is not enumerated.

For each residue tile choose representatives a in [0,B-1], d in [1,B-1], and define the integer tile T=a+dH. Take all translates T+Bz, z in Z, for every residue tile. These are pairwise disjoint and cover Z: every integer has a residue in exactly one residue tile, and within that tile the distinct h is uniquely identified; the remaining multiple Bz is then unique. All tiles are affine copies of H. Their diameters are at most 14(B-1). The family is B-periodic.

For an interval I of length n, keep the tiles wholly contained in I. Every point of I missed by this packing lies in a tile that crosses an endpoint, hence is within distance 14(B-1) of one endpoint. At most
```
M = 28 B
```
points are lost, for every n. This solves the perfect-periodic-packing follow-up in the prior logarithmic proof. The result is a bounded-defect packing, not a claim that every length divisible by 8 admits a perfect finite interval tiling.

## 5. A constant-size whole-tile absorber

We adapt the whole-tile Sidon absorber from [Agent 116's logarithmic theorem](agent116-log-threshold.md). Fix any one integer residue tile T0=a+dH with a>=0,d>0 as in Section 4. Define
```
D = H + 29 H + ... + 29^16 H,
Q = 29 B,
T = T0 + Q D.
```
Here sums of sets mean independent Minkowski sums. Base 29 separates all sum digits 0..28 and all difference digits -14..14: two distinct signed-digit vectors cannot agree, as reduction modulo 29 at the lowest differing digit gives a nonzero residue. Also Q>2 diam(T0), so the lower T0 sums/differences do not collide across upper digits. Since |H|=8, |H+H|=26, |H-H|=25, it follows that |T|=8^18, |T+T|=26^18, |T-T|=25^18. T is a disjoint union of whole tiles from the periodic tiling, because Q is a multiple of B.

Set m=M+3, a fixed integer. For X_m={2m^2 i+i^2 : 0<=i<m}, division by 2m^2 proves unique unordered sum representations and unique ordered nonzero difference representations (the respective quotient and remainder determine the two indices). Thus |X_m+X_m|=m(m+1)/2 and |X_m-X_m|=m(m-1)+1. Let L=B(2 diam(T)+1), and C0=T+L X_m. L>2 diam(T) and is a multiple of B. Therefore C0 is a disjoint union of whole periodic tiles and
```
s=|C0|=8^18 m,
|C0+C0|=26^18 m(m+1)/2,
|C0-C0|=25^18 (m(m-1)+1).
```
Its sum excess is strictly greater than 2sm+m^2: the exact inequality
```
26^18 > 2*25^18+4*8^18+2
```
gives the strict quadratic coefficient inequality, and the remaining linear-plus-constant term is positive for m>=1. Adding any disjoint set F of at most m integers creates at most 2s m+m^2 new differences and cannot decrease the sumset. Hence C0 union F is MSTD for every such F, independently of its locations. All of C0 lies in a fixed bounded nonnegative interval; its size and diameter are independent of k.

## 6. Four direct lengths and the two-colour tail

Define N_k=8(k-1)+s+M, with the fixed s,M above. For all sufficiently large k the fixed set C0 is contained in [0,N_k-1]. Let n be any of N_k,N_k+1,N_k+2,N_k+3. Keep the periodic tiles wholly contained in [0,n-1]. They cover at least n-M points, and the tiles comprising C0 are among them. Outside C0 there are at least (n-M-s)/8 >= k-1 whole tiles. Choose exactly k-1 as eight-element MSTD classes. Their complement contains C0 and adds at most
```
n - 8(k-1) - s <= M+3=m
```
points. The absorber lemma makes this complement MSTD. Hence these four consecutive lengths are partitionable.

For any n>=N_k+4, take the direct (k-2)-class construction of length N_{k-2}=N_k-16 and concatenate a two-class MSTD partition of the remaining interval of length n-N_{k-2}>=20. The known two-colour existence theorem for every length >=20 is used in the source paper and explicitly reviewed in [Agent 62's threshold proof](agent62-partition-gap.md). This works for all sufficiently large k (so k-2 also satisfies the absorber fit condition). Consequently R(k)<=N_k=8k+O(1). The classical minimum size of eight gives R(k)>=8k. This is an all-length bound, not a sparse sequence of successful lengths.

## 7. Evidence, scope, and priority

- [Exact Python checker](../sims/check_crt_tiling_agent68.py), local PASS: 56 distinct prime one-hole certificates, 55,688 nonzero residues enumerated without repetitions, 16-layer incidence, the absorber inequality, and a small independent toy replay of the singleton/three-corner transport construction. The full 164-digit period is proved by the induction, not enumerated.
- [Lean finite certificate](../sims/ChuCRTTiling68.lean), local Lean 4.36.0-rc2 strict compile and leanchecker PASS, eight declarations: certificate length, distinct primes, prime and coset label checks, slot count, horizontal incidence list, all incidence bounds, strict absorber inequality, and tail arithmetic. CRT, product-hole induction and absorber cardinality proof are analytic and not claimed fully formalized.
- This is a complete proof of the bounded-error asymptotic statement and of an exact cyclic affine tiling for H. The earlier logarithmic results, independent parallel searches, and GLT's high-dimensional tiling theorem are explicitly credited. Scoped literature searches for affine/homothetic periodic tilings of integers located the translational-tiling and GLT literature, but not this unequal-factor CRT specialization or the resulting MSTD bounded-error estimate. Independent priority review remains necessary; no claim that GLT's hole transport is new. The source PDF screenshot for GLT was inaccessible, although its text and published bibliographic record were retrieved.
- No new verified-original count. The Q5 monotonicity disproof and its separate review gates are unchanged. Exact all-k thresholds, an effective small constant, and a lower bound for the optimal additive constant remain open.
