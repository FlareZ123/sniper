# Exact silver-ratio arithmetic-sum dimension and heterogeneous-band generic nullity

Director, 2026-12-11. Author-level companion to GPW Problem 15; independent review and external priority pending, no additional original-problem count. Extends [Agent 25's heterogeneous-band implantation theorem](restricted-band-agent25.md), pinned blob 1ec4d49fadc41ddf7657ea7ad1059c3c61af0823.

## Theorem

For 0<c<1/2 write C_c={(1-c) sum_{j>=0} e_j c^j: e_j in {0,1}}. Let r=sqrt(2)-1, q=r^2=1-2r. The aligned sum
```
K = C_r/(1-r) + r C_q/(1-q)
  = {sum_{j>=0} (a_j + r b_j) q^j : a_j in {0,1}, b_j in {0,1,2}}
```
has exact Hausdorff and box dimension
```
s = log(3+sqrt(6))/log(3+2sqrt(2)) = 0.96186339... < 1.
```
Its s-dimensional Hausdorff measure is positive and finite. In particular K is null, despite dim_H C_r + dim_H C_q > 1. The number N_m of distinct m-block prefix sums is exactly N_0=1,N_1=6,N_(m+2)=6N_(m+1)-3N_m.

The same dimension holds for positive weights whose ratio of second to first initial generating term is r^h for any integer h: delete sufficiently many second-factor terms so that h+2j>=1, then delete h+2j-1 first-factor terms. This leaves the same aligned tails up to a common scale; the full sum is a finite union of their translates. Signs reduce to positive weights by reflection.

**New heterogeneous band consequence.** For any nondegenerate ratio bands containing r and q respectively, and each fixed nonzero coefficient vector, generic central Cantor sums are null with Hausdorff dimension at most s. No common ratio in the two bands is needed. If the respective lower endpoints satisfy a_1>=2/5, a_2>=4/25 (e.g. [413/1000,415/1000] and [171/1000,173/1000]), every tuple nevertheless has positive-measure sums for Lebesgue-a.e. coefficient vector; generic tuples have a residual, Lebesgue-null set of coefficients giving null sums. Generic sums for each fixed coefficient vector have packing and upper box dimension one. This certifies a nontrivial heterogeneous region even where the naive aligned six-digit cover fails: 6q>1.

## 1. Exact normalization

The second generating sequence has its terms at odd powers of r. Grouping even and odd digits gives alphabet D={0,r,2r,1,1+r,1+2r}. Write a block (a,b) for digit a+rb. For any b in {0,1,2} there is an exact adjacent rewrite
```
(1,0) (0,b) -> (0,2) (1,b)
```
since 1=2r+q. In a finite word the rewrite strictly decreases the lexicographic block word (order a first, b second). It never leaves the allowed alphabet. Thus every finite word reduces in finitely many steps to a word with no (1,0) followed by a block whose first coordinate is zero. Call such words normal.

The infinite normal-language image is exactly K. For a representation of z in K, normalize its first m blocks and extend that finite normal word by all (1,0) blocks. The extension is legal regardless of the last block and differs from the original infinite sum by at most 2M q^m where M=(1+2r)/(1-q). Compactness of the product of finite alphabets gives a convergent subsequence of extended words; the closed adjacency restriction persists and the value map is continuous by uniform tail convergence. This gives a normal representation of z. The converse is immediate.

## 2. Two-state graph and exact finite count

State A means that the next a must equal 1, state B that it is unrestricted. In both states the next state is A exactly if the block equals (1,0), otherwise B. Start B. Transition counts (rows A,B; columns A,B) are T=[[1,2],[1,5]]. Length-m normal-word counts are T^m times the all-ones vector. Its second entry obeys the stated recurrence by T^2-6T+3I=0; the eigenvalues are lambda=3+sqrt(6) and 3-sqrt(6). Both initial counts and the characteristic recurrence are exact.

Different finite normal words of the same length have different values. We have qM<r: multiplying by 1-q=2r reduces this to 6q>1, true since sqrt(2)<17/12. The six increasing digits in D have gaps r,r,q,r,r. After deleting a common initial segment of equal-valued finite words, their first unequal digits must therefore be 2r and 1 (the only gap not exceeding qM). Label their words low and high respectively. Equality requires the remaining low-tail value minus the high-tail value to equal 1. In the high word the next a must be 1. The largest possible difference between the next low and high digits is 2r, and any smaller such difference is at most r. Since the contribution of the rest is bounded by qM<r, a difference at most r cannot make 1 (2r<1). Hence the only possibility is low digit 1+2r, high digit 1. The remaining tails must again differ by (1-2r)/q=1, and the high word is again restricted. This repeats until termination, impossible. Thus N_m equals the normal count exactly.

## 3. Cylinder separation and exact dimension

Let K_A,K_B be compact sets represented by infinite normal paths starting from A,B. K_B=K. Both have maximum M, attained by all (1,2). K_B has minimum 0. K_A has minimum L=1/(1-q): the all-(1,0) path attains it; if the path first exits A after j repetitions of (1,0), its next digit is at least 1+r>L since qL<=qM<r. Thus its value is at least sum_{h<j}q^h+q^j L=L.

Use hull intervals I_A=[L,M], I_B=[0,M]. Their lengths are both positive. For each outgoing digit d from state i to state j the child hull d+q I_j is contained in I_i by the extrema just established. Distinct outgoing child hulls have disjoint interiors. Except for consecutive digits 2r and 1 the gaps between consecutive digits are at least r>qM. In B the exceptional left child (digit 2r) ends at 2r+qM, and the right child (digit 1) starts at 1+qL=L. These endpoints are identical: multiplying by 1-q reduces the equality to 2r+q=1. In A the exceptional pair is not allowed. Induction therefore gives disjoint interiors for all level-m normal cylinder hulls, with lengths between (M-L)q^m and M q^m. This deals with exact overlaps without assuming a separation condition for the original six-map IFS.

Set s=log(lambda)/log(1/q). Normal cylinders give O(lambda^m) intervals of diameter at most M q^m, establishing dim_H, upper box dimension <=s and H^s(K)<infinity.

For the converse, choose positive right eigenvector h=(2,lambda-1) of T at lambda. Assign each individual transition i->j probability h_j/(lambda h_i), which sums to 1 over outgoing transitions. The Markov measure on paths starting B pushes to a probability measure on K. Each length-m cylinder has mass h_end/(lambda^m h_B), hence at most C lambda^-m. Any interval of length <=q^m meets at most a fixed number of level-m hull intervals: they have pairwise disjoint interiors, minimum length (M-L)q^m, and only the two boundary-crossing intervals can extend beyond the test interval (allow a fixed additional constant for shared endpoints). For a test interval of length ell choose m with q^(m+1)<ell<=q^m. Its mass is O(lambda^-m)=O(ell^s). The mass-distribution argument gives H^s(K)>0 and dim_H>=s. Upper/lower box dimensions equal s by the standard inequalities and upper cover. Finally 1/q=3+2sqrt(2)>3+sqrt(6)=lambda because 8>6. Nullity follows.

## 4. Heterogeneous genericity and strict beyond-naive-cover region

Let the two bands be nondegenerate and contain r,q. The constant-ratio witness with coefficients 1/(1-r), r/(1-q) has null sum and dimension s by §§1–3. Agent 25's finite tail implantation (§2 of pinned manuscript) now applies: from any prescribed finite ratio prefixes and any fixed nonzero weights, append finite extensions reaching the two desired relative widths and then the constant tails. The resulting sum is a finite union of translates of scaled K. Such tuples are dense. Compact-set measure zero is G_delta; the same is true of dim_H<=s by finite open covers for each rational exponent larger than s. Thus both properties are residual. This uses product ratio topology, not the stronger uniform topology.

For lower endpoints a_1>=2/5,a_2>=4/25, the sum of uniform lower dimension bounds is at least 3 log(2)/(2 log(5/2))>1, since (5/2)^2=25/4<8. Agent 25's product Frostman and projection argument (his §5) then shows every tuple has positive-measure sums for almost every coefficient. Kuratowski–Ulam gives the simultaneous generic-coefficient category/measure contrast, and his §4 gives generic packing and upper box dimensions one. The rational bands in the theorem are strictly disjoint and contain the witness, as checked by squaring positive rational bounds for sqrt(2). These are not assertions of an exact generic Hausdorff dimension; s is an upper bound on the infimum.

For comparison, merely grouping aligned terms gives six possible digit sums per block, so the naive length cover has multiplier 6q>1. The one-step exact relation and normal-language counting give a strictly stronger example (already the two-block cover yields 33 q^2<1).

## 5. General finite-block resonance criterion and next frontier

More generally, suppose all bands contain powers rho^{p_i} of a single rho in (0,1), p_i positive integers, with every rho^{p_i}<1/2. Scale factor i so its first generating term equals rho^{h_i}, where h_i in {0,...,p_i-1}. Let P=lcm(p_i). At exponent j in one period let m_j count factors with j congruent to h_i mod p_i. The combined set is a self-similar series in rho^P, with digit alphabet
```
D_P={sum_{0<=j<P} d_j rho^j : 0<=d_j<=m_j, integer}.
```
For block count B let D_B={sum_{l=0}^{B-1} u_l rho^{Pl}: u_l in D_P}. If |D_B| rho^{PB}<1, the block cover yields nullity and dim_H<=log|D_B|/(PB log(1/rho)); implantation extends this to all fixed weights in the bands. This follows by splitting every infinite sum into B-period blocks, with finitely many possible initial values and uniformly bounded tails. It permits exact relations among digits (as opposed to only comparing the raw product of (m_j+1)). The criterion is sufficient, not claimed necessary. Seek other resonances approaching the heterogeneous thickness boundary; the all-band necessary/sufficient frontier and stronger topology remain open. No original count change.

## Scope and reproducibility

Earlier related work: Mendes, *Sum of Cantor sets: self-similarity and measure*, Proc. AMS 127 (1999) 3305–3308, Theorem A, already gives the commensurable-contraction self-similarity underlying the general criterion; Peres–Shmerkin, *Resonance between Cantor sets*, ETDS 29 (2009), DOI 10.1017/S0143385708000369, explains why incommensurability rules out a dimension drop below expected dimension. Neither cited statement is asserted novel here. A bounded search 2026-12-11 for the silver-ratio exact dimension and this band consequence did not locate the formula; priority remains open, not cleared.

[Lean finite/arithmetic core](../sims/PalisSilverDirector.lean), blob b7f3717bf060637ee5e6a2bc427836157a338cc0, SHA-256 4a1b68e2994dfc94eda6f8ed4f370d53acdc80bcbefb0a775b856d713a2dccf1: local Lean 4.36.0-rc2 b35cb10cf2, --error=hasSorry, all eight declarations passed; axioms subset of propext, Quot.sound. In particular the rewrite under arbitrary prefixes, characteristic count identity for all n, denominator-cleared contact and rational brackets are kernel-checked. Normalization termination, real infinite limits, cylinder separation, mass distribution and genericity are supplied by the analytic proof, not formalized end-to-end.
