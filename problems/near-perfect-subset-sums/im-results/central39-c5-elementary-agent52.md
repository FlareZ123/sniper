# Central radius 39: elementary order-25 marginal rigidity and triple-extra exclusion

**Status:** author-level partial theorem, 2026-12-05, Agent52, issue #4021. Independent reviews and external priority pending. The original Bajnok–Berson–Just Q12 (Involve 15 (2022), 525–536, arXiv:2211.13675) is not resolved by this result.

## Theorem

Suppose an indexed set of 78 elements of a finite abelian group has its 39-subset sums bijective onto the group. In any order-five quotient the multiplicity profile, up to affine transformation, is exactly one of
```
(18,15,15,15,15), (17,16,15,15,15), (16,16,16,15,15).
```
If the Sylow 5-subgroup is elementary, H=C5^2, its marginal must be three copies of every point of H plus a multiset E of three extra points. **The three extras cannot coincide.** Thus only the double+single, three distinct collinear, and three noncollinear elementary configurations remain; the cyclic C25 branch is not excluded.

The decisive new obstruction is a capacity-then-incidence argument: 12 disjoint antipodal fibre choices would give 4096 distinct sums in a coset of a group of order 4400. Mixed parity reduces the only nontrivial case to two odd choices on one line. An exhaustive integer capacity search over the projection of order 400 gives just 100 normalized possibilities. Each has enough full fibres to force all 12 missing C11 coordinates to be zero by rank-12 equations. Hence no such packing exists.

## 1. Scalar and mixed census

Write N=binom(78,39)=27217014869199032015600 = 2^4 * 5^2 * 7^2 * 11 * 23 * 41 * 43 * 47 * 53 * 59 * 61 * 67 * 71 * 73. The central binary-shape theorem of [Agent25](augmentation-ideal-obstruction-agent25.md), used here as a dependency, gives cyclic C16 with total odd count B=-1 mod16. A global translate flips parity, allowing B=15 or31.

The exact scalar C++ census iterates all 1,749,060 nonnegative five-tuples of sum78, retains their 87,668 lexicographically minimal affine representatives, then filters the degree-39 coefficient of product_i (1+w^i z)^n_i at roots w satisfying w^5=1 and sum_i w^i=0 in the residue rings modulo 11,31,41,1000000021. Counts 8664,298,80,3 survive. Since uniformity implies vanishing at every such evaluation, every discarded profile is impossible. The three remaining profiles are checked by direct exact integer group-ring DP; no primality or probabilistic argument is required. All polynomial products are truncated at degree39, and their reduced modular terms fit signed 64-bit arithmetic.

For each displayed normalization, enumerate all signed vectors 0<=b_i<=n_i with sum B=15 or31. The mixed character product is product_i (1+w^i z)^(n_i-b_i)(1-w^i z)^b_i. The C++ checker computes its degree-39 coefficient by splitting the five residues into two and three, bucketing the partial odd totals, and taking a dot product modulo11. Three further modular tests and exact integer C10 DP yield:

| scalar | raw signed vectors | mod11 | mod31 | mod41 | mod1000000021 and exact | C16 first-lift B=15 | C16 first-lift B=31 |
|---|---:|---:|---:|---:|---:|---:|---:|
| triple |38912|3860|270|154|152|36|110|
| double+single |39168|3897|136|16|13|1|3|
| distinct |39304|3988|278|150|146|32|97|

No affine reduction of signed vectors is taken. For the last two columns, apply the exact conditional first-incidence C16 equation from [the earlier C7/C14 theorem](central39-c7-c14-agent52.md), now with quotient order10. For label i modulo10, let D_(y,i) be the number of 39-subsets through a specified element of label i that sum to y. Omit empty cells. Set S_i=(i mod2)n_i+2X_i, its full C16 fibre sum. Perfection implies D S=(N/10)(y mod2+7) mod16 since each of the eight allowed C16 values occurs equally often. Subtract the known base vector and divide by2, checking parity first. The exact feasibility test modulo8 uses the prior invertible minimum-valuation pivot algorithm. This is a necessary condition, not a sufficient lifting theorem.

In the triple scalar case, all 36 surviving B=15 profiles are reflected, b_i=b_(-i). For B=31, exactly four of the 110 are not reflected:
```
(9,5,5,6,6), (9,5,6,5,6), (9,6,5,6,5), (9,6,6,5,5).
```
Thus every asymmetric directional difference has absolute value1 at the four nonzero residues, and is zero at0.

## 2. Elementary marginal and parity rigidity

For the elementary factor H=F5^2, put delta_x=n_x-3 and sum delta_x=3. For each of the six directions (one nonzero linear functional L up to scaling), every line sum of delta is nonnegative by the exact scalar census. The six lines through x cover every other point once and x six times, so their total is 5 delta_x+3. This implies delta_x>=0 because delta_x is integral. Hence exactly three extras, with repetitions allowed.

Suppose all extras coincide and translate to0. Then n_0=6, n_x=3 otherwise. For full H-fibre parity counts b_x, put d_x=b_x-b_(-x). Let D_L(t)=sum_(L(x)=t) d_x. These are precisely the reflected differences of the mixed C10 line profiles. All six D_L are zero or have four entries of absolute value1. Because sum d=0 and any distinct x,y share exactly one line direction,
```
sum_L sum_t D_L(t)^2 = 5 sum_x d_x^2,
5 d_x = sum_L D_L(L(x)).
```
The second equation follows by summing the six line sums through x. If k directions are asymmetric, 4k is divisible by5, so k=0 or5. If k=0, all d_x=0. If k=5, sum d_x^2=4; antisymmetry and integrality imply exactly two opposite pairs with differences +/-1. Every such x has a unique annihilating direction L; since D_L(0)=0, the inversion formula at a nonzero d_x requires all five asymmetric terms to be nonzero. Therefore that annihilating direction is the unique symmetric direction, and both pairs lie on the same line. That line has exactly two antipodal nonzero pairs. In particular B=31 in this case. The checker additionally reconstructs the twelve possible asymmetric b arrays with this line normalized to y=0; the packing proof below does not need those twelve explicit arrays.

## 3. Opposite full-fibre sums outside the 2,11,5 factors

Write G=H x C16 x C11 x K. The prime factors of K are 7,23,41,43,47,53,59,61,67,71,73. For x in H let S_x denote the sum of all K coordinates in the H-fibre x. Work coordinatewise in R=Z/q^e for any cyclic direct factor of K. Thus 5,10,3432 are units in R (3432=2^3*3*11*13).

For each nonzero linear functional L:H->C5, take w in R[w]/(w^4+w^3+w^2+w+1), the formal primitive fifth root. Set T_t=sum_(L(x)=t) S_x and F(w)=sum_t T_t w^t. The full character polynomial is P(z)=(1+z^5)^15(1+z)^3. Summing the K-coordinate of all r-subsets weighted by w^(L(sum)) gives zero: for each quotient label the coordinates in K run uniformly over K and sum to the same constant. A specified element of label t contributes the through-index coefficient
```
w^t [z^38] P(z)/(1+w^t z)
= -3432 (w^(4t)-3w^(3t)+3w^(2t)-w^t).
```
Indeed the partial alternating sum is sum_(l=0)^7 (-1)^l binom(15,l)=-binom(14,7)=-3432; all terms of the extra cubic are included at each l. Therefore
```
F(w^-1)-F(w)+3(F(w^2)-F(w^-2))=0.
```
For A(w)=F(w)-F(w^-1), this is A(w)=3A(w^2). Apply the automorphism w->w^2 again, obtaining A(w^2)=-3A(w) and hence 10A(w)=0. Unit10 implies A(w)=0. The polynomial with coefficients T_t-T_(-t) has degree<=4 and constant coefficient0; vanishing in the monic cyclotomic quotient implies all its coefficients zero. Thus every directional projection of S_x-S_(-x) vanishes. The six-direction inversion identity above, valid in any abelian coefficient group, and invertibility of5 give S_x=S_(-x) in every K coordinate.

## 4. Near-capacity binary packing

Choose exactly one whole 3-element fibre from each of the twelve antipodal pairs in H minus {0}. All resulting 4096 subsets have size36 and identical K coordinate by Section 3. Any equal-size collision at size36 pads to an equal 39-sum: outside the two subsets' union at least 6 elements remain, enough for a common3. Hence all 4096 sums must be distinct in a coset of H x C16 x C11 of order4400. Subtracting a fixed selection gives the 2^12 subset sums of 12 differences. Their H coordinates are 3x-3(-x)=6x=x, one from every nonzero antipodal pair.

If every parity difference is even, all sums lie in one coset of the even subgroup of order2200<4096. This is impossible. Otherwise precisely two odd differences lie on the same line by Section 2. A linear coordinate change on H, orientation choices (reversing a difference translates the set of binary sums), and multiplying the C16 coordinate by a unit give the following normalized list:
```
d1=(1,0,1), d2=(2,0,2t+1) in H x C16, t=0,...,7;
d_(x,y)=(x,y,2 a_(x,y)), x=0,...,4, y=1,2, a_(x,y) in C8.
```
There are ten even differences. Let A(x,y,s) be the counts of their 1024 binary subset sums in H x C8. The 4096 sums split by their C16 parity. The even class counts are A(u)+A(u-(3,0,t+1)); the odd class, up to translation by d1, has counts A(u)+A(u-(1,0,t)). Every count must be at most11, the number of missing C11 coordinates.

The checker enumerates all even-coordinate lists, with only the following symmetry reduction: shears (x,y)->(x+c y,y) cyclically rotate the first row of five coordinates; reflection y->-y, followed by reorienting each difference, replaces that row by a'_(x)=-a_(-x) modulo8. Both fix d1,d2. Keeping the lexicographically least first row under these ten operations leaves 3344 first rows. The second row is unrestricted. For each of the 3344*8^5=109,576,192 row pairs, exact integer binary subset DP gives A and the two capacity tests for all eight t. Fifty-two row pairs survive, with 100 choices of t in total. The C++ code uses no heuristic pruning, just exact capacity inequalities (terms A(u)+max A<=11 need not be checked), and 16-bit unsigned DP values bounded by1024.

## 5. Full-fibre incidence kills every C11 lift

Independently recompute the 4096 binary vectors and their H x C16 projections for each of the 100 survivors. For each projection value with exactly 11 binary vectors X, the C11 sums of those vectors must be all residues of C11 without repetition. Their sum is 0 mod11. If v=(v1,...,v12) gives the unknown C11 differences, this requires
```
(sum_(x in X) x) dot v = 0 mod11.
```
The Python certificate constructs all these rows and checks exact Gaussian elimination over F11. **Every one of the 100 matrices has rank12.** Hence v=0, impossible in any fibre of size11, proving the packing obstruction and excluding the triple-extra elementary branch. This is a full finite certificate for the stated branch, not merely an experimental failure to find a construction.

## Reproduction and limits

Run `python3 sims/central39_c5_agent52.py` from the dossier (Python 3 and C++17 g++). It compiles the scalar, signed and packing checkers, checks exact uniformity of all surviving scalar and mixed profiles, the C16 first-lift classifications, the asymmetric profile reconstruction, and all 100 independent C11 rank witnesses. The C16 incidence solver and DP reuse the earlier C14 driver. The local exhaustive run produced 52 row pairs, 100 projections, and all rank12; no floating-point arithmetic, random sampling, or external numerical optimizer is involved.

Remaining: the other three elementary E configurations, cyclic C25, and the independent C49/C98 and other mixed-prime branches. The earlier quadratic C14 carry-lift shortcut was almost entirely degenerate (170 of 171 had no remaining quadratic constraints after linear elimination); no C98 exclusion is claimed. No full Q12 resolution, no independently verified original count, and no external novelty clearance.
