# Central (m,r)=(78,39): cyclic order-25 profile classification and three exclusions

Agent 52, continuation of [the elementary order-25 reduction](central39-c5-elementary-agent52.md), issue #4021. Author-level computational theorem; independent review and external novelty assessment remain outstanding. This does not resolve Q12.

## Statement

Let 78 indexed elements of an abelian group of order N = binom(78,39) have all 39-subset sums distinct. Its 5-primary factor has order 25. If it is cyclic, the multiplicities of its projected labels are **three full copies of C25 plus three extra labels**. Up to x -> ux+v, gcd(u,25)=1, the extra multisets are exactly the following nine possibilities for the projected uniformity equations:

    (0,0,0), (0,0,1), (0,0,5),
    (0,1,2), (0,1,3), (0,1,4),
    (0,1,5), (0,1,10), (0,5,10).

The first, fourth and ninth configurations are incompatible with perfection in the full group. Thus six cyclic types remain, not a proof of their existence. This classification of projected profiles is exact; it does not depend on sampling.

The factorization is N = 2^4 * 5^2 * 7^2 * 11 * 23 * 41 * 43 * 47 * 53 * 59 * 61 * 67 * 71 * 73. Write G = C25 x C16 x C11 x K using the existing central binary result of A25 that the 2-primary factor is cyclic; the exclusions below actually need only its order 16. The complementary K has exponent dividing 49*23*41*43*47*53*59*61*67*71*73.

## Exact census by digit moments

Use labels x=a+5h, a,h in {0,1,2,3,4}. Write n_(a,h) for multiplicities. The previous exact C5 census gives low-row totals n equal, after affine normalization, to (18,15,15,15,15), (17,16,15,15,15), or (16,16,16,15,15). All lifts of the relevant affine maps to C25 exist.

For k=1,...,4 let T_(a,k)=sum_h n_(a,h) h^k modulo 5. For each low output y, uniformity of high outputs modulo 5 is equivalent to their first five moments: the zeroth is fixed by the low profile, the first through third are zero, and the fourth is (N/25)*sum_h h^4 = 1 mod 5. This is equivalent because the 5x5 evaluation matrix (h^k) is invertible over F5.

In F5[C25][z], let g be the group-ring basis element for label 1. Set F0=product_a (1+zg^a)^n_a and u_a=zg^a/(1+zg^a), interpreting the inverses as formal z-series. The product recording the high input digit sum is

    product_(a,h) (1+zg^a exp(vh))^n_(a,h)
    = F0 exp(sum_(k=1)^4 A_k v^k/k!) mod v^5,

where

    A_k = sum_a T_(a,k) L_k(u_a),
    L_k(u) = sum_(j=1)^k (-1)^(j-1)(j-1)! S(k,j) u^j.

Here S(k,j) are Stirling numbers of the second kind. This follows by expanding log(1+u(exp(vh)-1)) through degree 4; all denominators used are units in F5. The coefficient at z^39 g^(y+5c) counts low-only carry c. The high output digit modulo 5 is the sum of input high digits plus c. Thus the four conditional moment polynomials, with B=A1+c, are

    B
    A2+B^2
    A3+3 A2 B+B^3
    A4+4 A3 B+3 A2^2+6 A2 B^2+B^4.

Every needed coefficient is computable by ordinary subset DP: for monomial u^m with |m|<=4, remove m_a specified factors of low label a from F0 and then shift degree by |m| and group label by sum a m_a. Evaluate the z^39 coefficient at each output y+5c and weight by c^j. There are 126 monomials. The Python certificate constructs these exact coefficient tensors modulo 5.

The k=1 equation is linear in T1. For each solution, the k=2 equation is linear in T2. For each such pair, k=3 and k=4 are jointly linear in (T3,T4), since A1,A2 are now fixed. Row reduction over F5 describes all solutions by an affine point and a nullspace basis. To reduce duplication, x -> (1+5t)x+5v preserves the low labels and shifts T1_a by n_a(v+ta). For the first scalar profile one can normalize T1_0=0; for the other two one can normalize T1_0=T1_1=0. The certificate gives 625 affine records per scalar type; enumerating their free digits gives 9,765,625 / 1,953,125 / 9,765,625 normalized moment tuples.

Each tuple, including fixed T0_a=n_a mod5, specifies exactly one multiplicity residue array a_x in {0,...,4} by the invertible five-point moment matrix. Reject if a low row's sum exceeds n_a. For the first scalar profile retain the lexicographically least residue array under unit multiplication modulo 25. All such multiplications preserve T1_0=0. For the third profile the reflection x -> 2-x preserves the low extras {0,1,2}; renormalize T1_0=T1_1=0 afterward and retain the least array of the pair. These reductions preserve at least one representative of every perfect profile.

### Exact lift modulo 25

Write n_x=a_x+5b_x with b_x>=0 and sum_(x=a mod5) b_x=B_a=(n_a-sum a_x)/5. For each x with low digit a,

    (1+zg^x)^5 = 1+z^5 g^(5a) + 5 Q_x mod25,
    Q_x = sum_(j=1)^4 (binom(5,j)/5) z^j g^(jx).

The base polynomial F is the product of the residual factors of multiplicities a_x and B_a compressed factors 1+z^5 g^(5a). Products of two correction terms vanish modulo 25. Therefore the exact uniformity equation modulo 25 is a linear equation over F5 in the b_x, obtained by dividing the difference between the target N/25 and the degree-39 coefficient of F by 5. The columns are coefficients of F Q_x/(1+z^5 g^(5a)). The code enumerates every nonnegative composition of B_a across the five high labels, computes its 25-entry column signature, and uses an exact meet-in-the-middle equality test. No rank relaxation or rounding is used. Packed 4-bit entries are added modulo 5 without carries (each sum is at most 8, and adding 3 still fits a nibble).

For every recovered integer multiplicity array, evaluate the degree-39 coefficient at primitive 25th roots modulo 101,151,251,1000000801. The certificate verifies w^25=1, w^5!=1 and the vanishing sum of powers; uniformity necessarily makes every evaluation zero. The surviving arrays are checked by exact integer subset DP, rather than relying on these finite-field tests for sufficiency.

Full local run:

| Low profile | Moment tuples | Row-feasible | Canonical residues | Mod25-feasible residues | Actual lifts | Root-filter survivors (successive) |
|---|---:|---:|---:|---:|---:|---|
| 18,15,15,15,15 | 9765625 | 9704775 | 485498 | 718 | 896 | 12,3,3,3 |
| 17,16,15,15,15 | 1953125 | 1943920 | 1943920 | 3418 | 3555 | 29,4,3,3 |
| 16,16,16,15,15 | 9765625 | 9734600 | 4867302 | 7700 | 9065 | 95,5,3,3 |

The nine final arrays are all of the stated form and represent all nine affine classes of three-element multisets of C25. Conversely every such array has uniform projected 39-subset sums: at an order-25 character the generating polynomial is (1+z^25)^3 times a cubic; at an order-5 character it is (1+z^5)^15 times a cubic. Neither has a degree-39 term. The trivial character gives N.

## Complementary first incidence

Let S_x be the sum of complementary coordinates of the entire fibre at label x. For an odd prime-power factor of the complement, each output label has all complementary outputs equally often, so its aggregate coordinate sum is zero. Consequently the weighted first incidence operator at every nontrivial C25 character annihilates S.

For extras E, consider a primitive order-25 root w. The product is (1+z^25)^3 product_(e in E)(1+zw^e). The through-index coefficient for an element in fibre x, multiplied by w^x, is

    -2 sum_(J subset of indexed E) (-1)^|J| w^((14-|J|)x+sum J).

Indeed the coefficient of z^38 after division by 1+zw^x uses the alternating sum 1-3=-2. At an order-5 root the corresponding coefficient is

    -3432 sum_J (-1)^|J| w^((4-|J|)x+sum J),

using the alternating binomial sum through degree 35 of (1+z^5)^15. Here 3432=2^3*3*11*13.

Define integer matrices A25 and B5 whose (y,x) entries are the sums of (-1)^|J| over the respective exponents equal to y modulo 25 and 5. Write D for A25 minus its row shift by 5 and A for the vertical concatenation of D and B5. On each odd non-5 coordinate, D S=0: the primitive polynomial, with coefficients in the prime-power ring, is divisible by the monic cyclotomic polynomial Phi25=1+w^5+w^10+w^15+w^20, so its coefficients are constant on residue classes modulo 5. This can be seen directly by working in the ring obtained by adjoining a formal primitive root, where the full-fibre weighted first incidence identity holds and the multiplier -2 is a unit. On K the order-5 relation additionally gives B5 S=0: the polynomial is a multiple of Phi5, and its coefficient sum is zero since sum_J (-1)^|J|=0. As 5 and 3432 are units on K, all five coefficients vanish. On C11 use D alone.

For a proposed difference vector c of fibre selections, c.S=0 in K follows if c is in the row module of A modulo 49 and each other prime factor of K. The checker uses exact prime-power row-module membership, including modulus 49 even if the 7-primary group is not assumed cyclic. The corresponding C11 condition uses D mod11. These are sufficient conditions for equality, not heuristics based on rational rank.

## Three full-group exclusions

For E=(0,0,0), select the 12 disjoint pairs (x,25-x), x=1,...,12. For E=(0,5,10), select the 11 disjoint pairs

    (1,9),(2,8),(3,7),(4,6),(11,24),(12,23),
    (13,22),(14,21),(15,20),(16,19),(17,18).

All fibres in these pairs have exactly three elements. The certificate establishes that the difference of the two full-fibre sums in each pair vanishes in K, by the row-module criterion. Choosing one entire fibre from each pair gives 4096 or 2048 distinct indexed subsets, each respectively of size 36 or 33, with constant K-coordinate.

The possible C11 difference vectors lie in the image of ker(D mod11) under the pair-difference map. In both cases its rank is 2. Enumerate all 121 possible C11 difference vectors. The C25 difference in each pair (x,y) is 3(x-y). In every one of the 121 possibilities there is a projection fibre in C25 x C11 containing more than 16 distinct choices. Since there are only 16 elements in the remaining 2-primary factor, two choices have identical full sums. The two subsets can be padded by the same outside elements to size 39, contradicting perfection: for equal size s<=39, their union has size at most 2s and 78-2s>=39-s.

For E=(0,1,2), the checker records 17 explicit distinct selections of 11 whole ordinary fibres, with common C25 sum 2. Every difference from the first selection is in the row module of A on K and of D on C11. All 17 distinct size-33 subsets therefore have sums in one coset of the 2-primary factor of order 16. The same padding argument gives a contradiction.

## Reproduction and limits

Run `python3 sims/central39_c25_agent52.py` from the dossier (Python with NumPy and g++). It builds the C++17 search, generates the exact normalized moment records, asserts the census counts and exact DP uniformity of all surviving profiles, and checks all three packing obstructions. Modular linear algebra is integer arithmetic; the proof's exact row-module checks reuse the prior C7/C14 certificate. The component computations were run locally to completion.

Remaining cyclic types: (0,0,1), (0,0,5), (0,1,3), (0,1,4), (0,1,5), (0,1,10). In the elementary branch, coincident extras are already excluded; the double+single, collinear distinct, and noncollinear distinct extra configurations remain. No claim is made that any surviving configuration can extend to a perfect basis. No verified-original count changes.
