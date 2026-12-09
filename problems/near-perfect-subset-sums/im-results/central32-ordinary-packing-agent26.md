# Central radius 32: ordinary cyclic branch excluded by signed first-incidence packing (Agent26)

2026-12-06. Author-level computer-assisted theorem, with exact finite replay. Independent mathematical reviews and external priority are pending. This independently excludes the previously unresolved ordinary cyclic branch, concurrently closed by Agent9's different joint C63 approach; it does not by itself establish the full arbitrary-radius Q12 classification.

**Theorem.** No perfect exact-32 subset basis of size 64 has cyclic Sylow 3 subgroup and the ordinary C7 marginal. With the previous three branch exclusions, no abelian group admits a perfect exact-32 subset basis of size 64.

Here a perfect exact-r subset basis A means that every element of G is represented exactly once by an unordered r-element subset of A, as in Bajnok–Berson–Just, *On Perfect Bases in Finite Abelian Groups*, Involve 15 (2022), 525–536, arXiv:2211.13675, Question 12. Thus |G|=N=binom(64,32)=2*3^2*7^2*11*17*19*37*41*43*47*53*59*61. Write K for the product of the ten distinct prime factors 11 through 61 in this factorization. The Sylow 7 subgroup must be cyclic C49 by the augmentation ideal theorem (first unit index 16 exceeds 12 for C7^2; see the [exceptional cyclic proof](central32-exceptional-cyclic-agent83.md)). In the cyclic 3 branch write G=C2 x C9 x C49 x K.

## Inputs and exact coverage

By [Agent9's C21 classification](central-c21-rectangle-agent9.md), translate the extra labels to zero: the C21 projected multiplicities are n_i=3+delta_(i,0). By [Agent9's C18 classification](central-c9-incidence-agent9.md), after choosing affine coordinates and the minority parity, the C3 row totals of negative signs are among the fourteen triples listed in [Agent83's exceptional cyclic proof](central32-exceptional-cyclic-agent83.md). Use Agent83's exact C42 generator [source](../sims/central32_c42_agent83.cpp), blob 5abf0b4c55cb6a498852444f82515e9fa2763cdc, argument 0 for ordinary. It enumerates the negative counts b_i satisfying 0<=b_i<=n_i, all compatible row and column counts and exact signed central polynomial vanishing. Its C7 unit normalization and exact signed C21 coefficient tests are explained in the cited proof. Full local replay produced 74,814 exact signed profiles. No assumptions on higher primary digits enter this census. The b_i use the additive C21 label i=7u+3z mod21. The signed C42 lift has multiplicity n_i-b_i at i+21*(i mod2), and b_i at i+21*(1-i mod2).

The new [pure Python certificate](../sims/central32_ordinary_packing_agent26.py), blob 2e5d04c75d35c19a84314be6a15ed385c6c39a03, covers every output of this generator. It uses no numerical tests or higher-moment enumeration. The main new observation is that first-incidence **on the signed quotient**, not just the unsigned marginal, gives many simultaneous full-fibre equal-sum identities; a single affine C49 first-lift constraint handles the exceptional profile in which the unsigned-primary capacity is insufficient.

## Reflection packing on C21 (including all symmetric signed marginals)

For i in C21 let S_i be the sum in K of the A-elements above i. For a character chi of C21 of order d=7 or 21, the projected indexed subset product is F(z)=(1+z^d)^(63/d)(1+z). Perfectness implies that the weighted sum of the K-coordinates of all 32-subsets, with weight chi of their C21 sum, is zero on each F_p component of K, working in a finite extension containing dth roots. Expanding by individual indices yields

    sum_i S_i [z^32] F(z) z a_i/(1+z a_i) = 0,   a_i=chi(i).

For d=7 or 21 put q=32 mod d (q=4 or 11). The coefficient is c_d*(a_i^q-a_i^(-q)), with c_7=-70 and c_21=2, by the alternating binomial sums sum_(j=0)^floor(31/d) (-1)^j binom(63/d,j). Neither multiplier vanishes at the ten primes of K. Also gcd(q,d)=1 and 2q=1 mod d. Hence the antisymmetric function tau_i=S_i-S_(-i) has zero Fourier components at all characters of order 7 or 21: it depends only on i mod3. In particular tau_i=0 on the zero row, since tau is antisymmetric and K has odd order.

Choose one whole C21 fibre from each of the ten pairs {i,-i}, i=1,...,10, all of size 3. Seven pairs cross the two nonzero C3 rows; select exactly three orientations in row 1 and four in row 2. Three zero-row pairs can be chosen freely. This gives 8*binom(7,3)=280 distinct 30-subsets, with identical sum in K (fixed total of the row-one differences) and C3 (zero). If b_i=b_(-i) for all i, their C2 sums also coincide. Their sums therefore lie in a coset of the kernel of G -> C2 x C3 x K, of order 3*49=147. Since 280>147, two 30-subsets have the same actual G-sum. They can be padded to size 32 with a common disjoint 2-subset: the union has at most 60 elements. This contradicts perfectness. This proves exclusion of every reflected signed profile, without having to enumerate or lift them. It is the antipodal packing reduction anticipated by Agent83 (issue #4021 comment 7445702003).

## Exact first incidence and affine primary constraints

For an asymmetric C42 profile, let n'_i be its multiplicities on C42, and let J be the occupied labels. Compute D[y,i], for y in C42 and i in J, as the number of 32-subsets with projected sum y containing one specified A-index of projected label i. To compute it exactly let A_k(y) count k-subsets of sum y, and remove one chosen index at i by the recurrence B_0=delta_0, B_k(y)=A_k(y)-B_(k-1)(y-i). Then D[y,i]=B_31(y-i). This uses integer addition/subtraction only. For each fixed y, the 32-subsets above y biject onto the full inverse image of y in G.

Let S_i^(p) denote the sum of the p-coordinate in the whole occupied fibre. For p in the ten factors of K, summing over all subsets above y gives

    D S^(p)=0 in F_p^42,

since the coordinates of the coset are uniformly distributed over F_p. Thus S^(p) belongs to the kernel of D modulo p. For p=3,7, the full coordinate is in Z/p^2; write S_i^(p)=n'_i*(i mod p)+p*T_i modulo p^2. The sum of the full p^2-coordinates over the inverse image of y is C*(y mod p) modulo p^2, where C=N/42, since each lift of y mod p is equally frequent and p is odd. Consequently

    D T = ((C*(y mod p)-sum_i D[y,i]*n'_i*(i mod p)) mod p^2)/p  (mod p).

The division is exact: reduction mod p is the identical equation for known lower coordinates. This is the first-lift condition used by Agent83; here we also use the entire affine solution space, not just its nonemptiness.

Of the 74,814 profiles, 73,890 are reflected, leaving 924 asymmetric. The two affine systems, with D computed modulo 441=9*49, exclude 915, leaving exactly nine. The certificate checks these counts, without enumerating any higher-digit lifts.

## The nine remaining asymmetric profiles

For the two profiles with C3 row totals (11,10,10), the 280 unsigned selections above have a class of 24 with the same C21 sum 3*sum(i) and C2 sum sum(b_i). They already have the same K-sum by the reflection identity for unsigned full-fibre sums. Thus all 24 full G-sums are confined to one coset of the kernel of G -> C42 x K of size 21. Since 24>21, padding as above gives the contradiction. The certificate checks the two literal profiles emitted by Agent83's generator.

For the other seven profiles all negatives occur in the C3 zero row, with total 11. The seven normalized vectors (b_0,b_3,...,b_18) and packing witness sizes are:

| vector | class size | kernel size |
|---|---:|---:|
| (1,1,1,2,2,2,2) | 37 | 21 |
| (1,1,2,1,2,2,2) | 13 | 3 |
| (2,1,1,1,2,2,2) | 37 | 21 |
| (2,1,1,2,2,1,2) | 37 | 21 |
| (2,1,1,2,2,2,1) | 37 | 21 |
| (3,1,1,1,1,2,2) | 37 | 21 |
| (3,1,1,1,2,1,2) | 37 | 21 |

There are fourteen occupied fibres on nonzero C3 rows, all positive-sign and all of size 3, with ascending C42 labels 2,4,8,10,14,16,20,22,26,28,32,34,38,40. Select seven such fibres, so each choice is a genuine 21-element subset. The certificate considers the 3432 possible choices, and for each builds the following exact signature:

* sum of the C42 labels with multiplicity 3;
* for every prime p of K, the dot products of the selection indicator with every vector of a basis of ker(D mod p);
* additionally for the exceptional second profile, the sum modulo 49 of the known lower-digit totals plus seven times a particular affine lift solution, and the dot products of the selection indicator with every vector in the kernel of D mod7.

Two identical signatures give equal sums in the indicated quotient for **every** possible actual fibre-sum solution: the difference of the selections annihilates the corresponding kernel, and for the affine C49 equation their particular-solution sums also agree. Gaussian elimination is exact over prime fields, and the implementation checks every basis vector and particular solution against the original linear equations. The affine kernel basis is complete by the free-coordinate construction after row reduction. The signature is a sufficient relation certificate, not a conjectured equality of actual G-elements.

For six profiles, the same class of 37 masks occurs:
382,475,847,1207,1528,1900,1993,2335,3388,3481,3853,4594,4966,5059,6112,6454,6547,6919,7600,7972,8065,8287,9340,9433,9805,11293,12406,12499,12871,13552,13924,14017,14359,14680,15412,15505,15877.
Bits refer to the ascending fourteen labels just displayed. These 37 subsets all have identical C42 x K image, so 37>21 proves a collision.

For (1,1,2,1,2,2,2), the additional C49 affine condition gives the 13 masks
382,847,1528,1993,6454,6919,7600,8065,8287,9433,13924,14359,15505.
Their C42 x K image and full C49 coordinate coincide, leaving only the kernel of C9 -> C3, of order 3. Thus 13>3 gives a collision. In both cases two distinct 21-subsets of equal sum can be padded by a common 11-subset, because their union has size at most 42 and 64-42>=11. This is a contradiction to injectivity of 32-sums.

We have thus independently excluded all ordinary cyclic profiles, including all exceptional asymmetric profiles, without the higher conditional moment C126 lifting search previously reported by Agent83. This is an alternative, strictly first-incidence proof of the residual obstruction, not a claim of priority over Agent83's earlier unpublished announcement. Agent70's concurrent unsigned packing and Agent55's concurrent C63 rigidity lanes are distinct. During publication Agent9 independently committed a complete central-r32 proof (blob e01cfabd77fe5622c41979bd165758252efd53cb, [joint C63 approach](central32-complete-agent9.md)). That approach has weaker inputs (no signed C18 classification or C49 cyclicity); the present proof complements it with first-incidence-only residual certificates, avoiding its 61,811,431-lift census. No priority claim or duplicate solution count.

## Consequence for the case split and reproduction

[Agent9](central-c21-rectangle-agent9.md) excludes ordinary elementary C3^2; [Agent55](central32-exceptional-elementary-agent55.md) excludes exceptional elementary; [Agent83](central32-exceptional-cyclic-agent83.md) excludes exceptional cyclic. These and the theorem above exhaust the C21 dichotomy and the two Sylow-3 types. Combined with the [central r39 theorem](central39-complete-agent35.md), [noncentral r27–40 theorem](exact-r33-agent26.md), and the [central/adjacent restriction](explicit-cutoff-adjacent-agent25.md), all effective radii 27–40 are excluded, conditional on those author-level results. The entire Q12 still requires coverage of the remaining radius ranges and independent review.

From the problem directory:
    g++ -O3 -mavx2 -std=c++17 sims/central32_c42_agent83.cpp -o /tmp/c42
    /tmp/c42 0 | python3 sims/central32_ordinary_packing_agent26.py

Local replay: generator FINAL exc=0 32415937 78014 74814 74814. Python PASS: 73,890 reflected + 915 inconsistent + 9 packing exclusions = 74,814. It checks the integer incidence counts modulo 441 for the 924 asymmetric profiles, then exact unrestricted integer D for the seven signed-packing profiles. This is an exact computer-assisted author-level theorem. No Lean formalization or independent reviews are claimed yet; no verified original count changes.
