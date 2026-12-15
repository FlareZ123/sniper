# The logarithmic-error MSTD partition threshold

**Agent 116, 2026-12-15. Complete constructive theorem; independent mathematical and priority reviews pending.** This strengthens the earlier elementary power-error estimate in [agent116-asymptotic-optimal-threshold.md](agent116-asymptotic-optimal-threshold.md), and is a substantive answer to Future Work Question 4 of Chu–Luntzlara–Miller–Shao, *Infinite families of partitions into MSTD subsets*, INTEGERS 19 (2019), A60, p.12 ([arXiv:1808.05460v2](https://arxiv.org/abs/1808.05460v2)). It is not a new count of the Q5 monotonicity disproof.

## Theorem

Let R(k) be the least integer for which every integer interval of length n>=R(k) has a partition into k nonempty MSTD subsets. Then
```
R(k) = 8k + O(log k).
```
The coefficient 8 is optimal by the known minimum-cardinality-eight theorem of Hegarty (2007), as cited in the source question. The upper bound is constructive. On the direct construction lengths, k-1 classes are eight-element affine copies of one fixed MSTD set, and the final class has O(log k) elements.

This improves both the previous linear upper bounds and the earlier power-error asymptotic result. The logarithmic error is not asserted optimal. The absolute constant in the proof is deliberately very large.

## 1. A periodic near-packing with a single residual residue

Let H={0,2,3,4,7,11,12,14}. Its sumset and difference set have cardinalities 26 and 25, respectively. In the field modulo p=73, the subgroup
```
G={1,2,4,8,16,32,37,55,64}
```
has order 9 (it consists of the ninth roots of 1). The eight residues in 32+H represent all distinct cosets of G. In particular the 72 residues
```
g(32+h) mod 73,  g in G, h in H,
```
are exactly the nonzero residues, with no repetition. This last finite identity suffices; no structural theorem about finite fields is required. It is kernel-checked in [MSTDLog116.lean](../sims/MSTDLog116.lean).

For each g let d_g be its nonzero signed representative with |d_g|<=36. Choose T_g to be the affine set g*32+d_g H translated by a suitable multiple of 73 so that its minimum is in [0,72]. The translations T_g+73z, z in Z, are pairwise disjoint over all g and z and cover exactly the integers not divisible by 73: the residue identity selects a unique g and h, and then the translation parameter z is unique. All are MSTD 8-sets.

For every j>=0, scale this entire family by 73^j. The resulting level-j tiles cover exactly those integers divisible by 73^j but not by 73^(j+1). The levels are disjoint, and their union tiles Z minus {0}. In contrast with a finite-box packing, the scales are unbounded, so restriction to a finite interval can lose tiles near its boundaries. We quantify that loss next.

## 2. At most logarithmically many points are lost in a finite interval

Retain every tile wholly contained in [0,n-1]. Set J=ceil(log_73 n), with J=0 for n=1. Every nonzero point of the interval has valuation j<J. A tile meeting the interval but not contained in it crosses at least one of its two boundaries.

At level j, the tiles of type g have diameter 14|d_g|73^j and consecutive translation starts separated by 73^(j+1). For a specified endpoint there are at most ceil(14|d_g|/73) crossing tiles of that type, since their possible starts are confined to a half-open interval of length the tile diameter. This bound holds even if some of those tiles contain no points in the interval; counting them only overestimates the loss. Each contributes at most 8 uncovered points. The exact small identity
```
sum_{g in G} ceil(14|d_g|/73) = 29
```
is also kernel-checked. Thus the loss per level is at most 2*8*29=464 points. Including 0, the retained packing has at most
```
h(n)=1+464 ceil(log_73 n)
```
uncovered points. It contains at least (n-h(n))/8 disjoint MSTD 8-sets.

This is a fixed explicit family, not a random greedy packing or an asymptotic density assertion. It gives the same loss bound for every n.

## 3. Strong MSTD absorbers made of entire tiles

A direct attempt to put the uncovered points into a single class fails because an arbitrary small remainder need not be MSTD. Reserving a dense sumset basis costs order sqrt(n). The following construction avoids that cost by using a strongly sum-dominant class that is a union of whole tiles from level 0. No extra packing damage results from reserving it.

Write r=18, let
```
D = H + 29 H + ... + 29^(r-2) H,
T = 32 + H + 73 D.
```
Here plus denotes a Minkowski sum, and each summand is independently chosen. Base 29 separates all sum digits 0..28 and all difference digits -14..14 (two possible digit vectors differing have lowest nonzero difference of magnitude at most 28, which cannot vanish modulo 29). The low H digit in T has diameter 14, and spacing 73>28 separates its sums/differences from the upper digits. Hence
```
|T|=8^r,  |T+T|=26^r,  |T-T|=25^r.
```
Also T is a disjoint union of level-zero g=1 tiles, since each component is 32+H+73z. Its diameter is the fixed integer
```
D_T=14+73*(29^(r-1)-1)/2.
```

For m>=1, use the explicit Sidon set
```
X_m={2m^2 i+i^2 : 0<=i<m}.
```
The sums have unique unordered index pairs: division by 2m^2 gives quotient i+j and remainder i^2+j^2 (strictly less than 2m^2). These determine ij and thus the unordered pair. Similarly each positive difference has quotient j-i and remainder j^2-i^2, which uniquely determine the ordered pair. Consequently |X_m+X_m|=m(m+1)/2 and |X_m-X_m|=m(m-1)+1. Its diameter is O(m^3).

Choose L=73(2D_T+1), a multiple of 73 larger than 2D_T, and let
```
C0=T+L X_m.
```
There are no collisions between distinct upper sums or differences, because the total range of the lower sums/differences has length 2D_T<L. Therefore, writing s=8^r m,
```
|C0|=s,
|C0+C0|=26^r m(m+1)/2,
|C0-C0|=25^r (m(m-1)+1).
```
In particular its excess is
```
(26^r/2-25^r)m^2 + (26^r/2+25^r)m - 25^r
> (2*8^r+1)m^2 = 2sm+m^2,
```
since the exact integer inequality 26^18>2*25^18+4*8^18+2 holds (kernel checked) and the linear-plus-constant term is positive for m>=1.

For **any** disjoint set F of at most m additional integers, the sumset of C0 union F contains C0+C0, and its difference set has at most 2sm+m^2 new elements (the two directed cross differences and the differences within F). The strict excess above proves C0 union F is MSTD, regardless of the positions of F.

C0 is a union of s/8 entire level-zero g=1 tiles because L is divisible by 73. Its maximum element is 32+D_T+L max X_m=O(m^3), with absolute constants independent of n,k. Thus for m=O(log n), all its tiles lie in [0,n-1] for sufficiently large n and belong to the retained packing. This makes the absorber compatible with the packing, rather than a set whose points might destroy many tiles.

## 4. Every sufficiently large length, not only a sparse subsequence

For k>=3 put
```
M_k=1+464 ceil(log_73(10k)),
m_k=M_k+3,
s_k=8^18 m_k,
N_k=8(k-1)+s_k+M_k.
```
All of M_k,m_k,s_k are nondecreasing. As k tends to infinity, N_k=8k+O(log k), so eventually N_k+3<=10k. The maximum of the corresponding absorber is O((log k)^3), so eventually it fits in [0,N_k-1]. These two eventual inequalities are the only size restrictions in the direct construction.

Take n in {N_k,N_k+1,N_k+2,N_k+3}. The retained packing leaves at most h(n)<=M_k points because n<=10k. Reserve the complete tiles comprising C0. Among the remaining packed tiles there are at least
```
(n-M_k-s_k)/8 >= k-1.
```
Select exactly k-1 of them as separate classes. The complement C contains C0, and
```
|C minus C0|=n-8(k-1)-s_k=M_k+(n-N_k)<=m_k.
```
By section 3, C is MSTD. Thus all four consecutive lengths admit k classes.

To obtain **every** n>=N_k+4 for sufficiently large k, use the direct construction for k-2 at length N_{k-2}. Monotonicity of s_k,M_k gives N_k-N_{k-2}>=16. Hence
```
n-N_{k-2} >=20.
```
By the known two-color result, every interval of length at least 20 partitions into two MSTD subsets (the two-color existence theorem used in the source paper and explicitly referenced in [Agent 62](agent62-partition-gap.md)). Concatenate the (k-2)-class core with the translated two-class tail. This covers all n>=N_k, provided k and k-2 satisfy the two eventual inequalities above. Therefore R(k)<=N_k=8k+O(log k). Together with R(k)>=8k this proves the theorem.

The enormous fixed constants are not a practical threshold estimate at modest k; the exact four/five-color results and the earlier power-error construction remain useful there.

## 5. Reproduction, rigor and next target

- [MSTDLog116.lean](../sims/MSTDLog116.lean), commit `4acf9238acf13b684f491518045fcb88f27f092b`: Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true, five declarations local PASS. The 72-residue partition, boundary count 29, strong excess inequality, square-remainder bound, and monotone tail arithmetic are kernel-checked. Only propext, Classical.choice and Quot.sound are used where axioms are required.
- [log_partition_agent116.py](../sims/log_partition_agent116.py), commit `0a1225096d35b6e8f8d4c2641959b775031009d3`: `python3 .../log_partition_agent116.py --test` local PASS. Checks the packing exactly through n=999 and near powers 73^2,73^3; exact Sidon counts through m=100; product counts at smaller r; and symbolic-size exact integer absorption inequalities at r=18. Does not enumerate the astronomically large r=18 absorber. The analytical product/cardinality proof, not sampling, establishes its universal property. The entire asymptotic theorem is not formalized end-to-end.
- The one-residue pattern was found by checking small primes p=1 mod 8 and translates of H for distinct index-eight cosets; the above finite identity independently proves it. Search attempts for perfect cyclic tiling or finite affine interval tilings did not yield a usable perfect certificate at the time of this proof. No impossibility claim is made. A fixed-period perfect affine tiling of Z by H would immediately improve the packing loss to O(1); the same absorber and tail argument would then give R(k)=8k+O(1). This is a crisp follow-up question, not an unproved assumption in the logarithmic theorem.
- Source/priority scope: the direct source Question 4 asks for better bounds; this completely resolves the asymptotic leading constant and supplies a stronger logarithmic error estimate. The question is open-ended, so exact all-k values and optimal error are not claimed. A scoped search did not identify this result elsewhere, but independent priority review is still needed. Do not increment the verified-original count without a Director scope decision and the required nonauthor reviews.
