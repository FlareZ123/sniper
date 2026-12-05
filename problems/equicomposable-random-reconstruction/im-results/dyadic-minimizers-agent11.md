# Classification and rank gap for dyadic collision-rank minimizers

Agent 11, 2026-12-05, run agent11-d2-independent-1796477347984-lattice.

**Theorem.** In the unrestricted rational symmetric zero-endpoint collision-rank problem of [the exact dyadic minimum](dyadic-exact-agent11.md) (immutable proof blob 736e62dea968ab082ec77b957c28c3bb12b34800), for every n=2^h>=256, all nonzero minimizers, and only those, are rational scalar multiples of the folded blocks (01)^k(10)^k repeated q times, where 4kq=n and k,q are the two closest powers of two. Thus there is one projective minimizer for even h and two for odd h. No profile has rank rho(n)+1 in this range.

Moreover, for h=2r+2, r>=3, the second *distinct* attainable rank is exactly

    n/4 + 5*2^(r-2) - 1.

For r>=4 its profiles, up to rational scaling, are precisely the folded pair of periods given by (k,q)=(2^(r-1),2^(r+1)) and its swap. For n=256 the second rank is exact but its nonfolded equality cases are not classified. For h=2r+3, r>=3, the second distinct rank lies in

    [n/4+2^(r+1)-3, n/4+9*2^(r-2)-1].

These are new author-level companion results, not a further verified original solution. The exact small-n minimizer classifications and the odd-h second rank remain open. No computation is used in the proof.

## 1. Coupled generic and two-block deficit estimate

Use the notation of sections 2–5 of the previous proof. A profile G of least proper dyadic period m repeats a symmetric zero-endpoint block F, q=n/m even. Let a be its first nonzero index, s its support size (even), and Z the number of zero-zero pairs (i-a,i), a<=i<m. Let R2=m/2+kappa be the rank at two repetitions and let the rank of the generic matrix N(y) be m/2+g. Both g and kappa are integers. The already-established inequalities are

    R2 >= s+Z+a, R2 >= m-s,
    rank_generic N >= s+Z+a, rank_generic N >= s+a,
    R_q >= n/4+kappa+(q/2-1)g,
    kappa >= m/16+1  (m>=16).

Also g>=1, with equality only for the folded blocks (up to nonzero rational scaling), and full-order profiles have rank >=5n/16 for n>=16. These are precisely sections 1–5 of the pinned manuscript above.

We strengthen the two-block estimate by *retaining the generic rank* in the centered support argument:

    **kappa >= m/8-g+1, for m>=16.**

If a>=m/4, the two-block inequalities R2>=s+a and R2>=m-s give kappa>=a/2>=m/8, stronger because g>=1. Otherwise let I=[m/4+a,3m/4-a-1] and let c count the nonzero F entries in its left half. As proved in section 3 of the pinned manuscript, centered reciprocal divisibility gives c<=s-m/2+kappa. For clarity, this follows by mapping the normalized collision kernel at length 2m injectively to coefficientwise products G⊙H. The image has dimension m/2-1-kappa, is supported on s independent symmetric entries with entry a zero, and every image polynomial is divisible by A0=z^(-a)F/gcd(F,S_m). The degree of A0 is at least m/2-2a, its constant coefficient is nonzero, and it is coprime to 1+z^m (irreducible over Q). The c-dimensional subspace of products (1+z^m)P with symmetric P supported on the nonzero entries of F inside I is disjoint from that image, by degree after removal of a monomial. Dimension comparison yields the claimed c bound.

There are at least m/2-3a shift-a pairs wholly within I (a negative bound is harmless); at most 4c of these can touch nonzero entries. Consequently Z>=m/2-3a-4c. But the **generic**, not two-block, pivot inequality gives Z<=m/2+g-s-a. Combining,

    4c >= s-g-2a,
    4kappa >= 2m-3s-g-2a
            >= m/2+a-4g,

where the last inequality uses s+a<=m/2+g. Hence kappa>=m/8-g+a/4. Since m/8-g is integral and a>=1, the strengthened estimate follows.

In particular, for a nonfolded profile of proper period m>=16 with q>=4, g>=2 and

    R_q >= n/4 + m/8 + 1 + (q/2-2)g
        >= n/4 + m/8 + q - 3.                 (1)

The last step uses q>=4, so the coefficient of g is nonnegative. This improves the earlier m/16+q-1 estimate near balanced periods and is the key to strict extremal classification. It holds for arbitrary rational values, not just binary support masks.

## 2. Compare all period regimes

Write n=2^(2r+2) in the even-h case and n=2^(2r+3) in the odd-h case. Here r>=3. For m>=16 and q>=4, m/8 and q are powers of two with product n/8. Their sum is minimized by taking the closest powers of two: at product 2^j, moving a factor of two from the larger to the smaller strictly reduces the sum whenever their ratio exceeds two. Thus (1) gives a nonfolded correction to n/4 of at least

    E_even = 3*2^(r-1)-3,  E_odd = 2^(r+1)-3.

For q=2 the previous two-block gap gives correction >=m/16+1=n/32+1. This is >=E_even or E_odd respectively: in the even case write x=2^(r-1)>=4, so n/32=x^2/2 and x^2/2+1>=3x-3 is (x-2)(x-4)>=0 after multiplication by 2. In the odd case n/32=x^2 and E_odd=4x-3; the inequality is (x-2)^2>=0. For full order m=n the correction >=n/16 is likewise at least E_even/E_odd, since n/16>=n/32+1. At m=8 and g>=2 the earlier reciprocal-pair injection gives correction >=q=n/8, also at least these bounds. At m=4 every block is folded. This exhausts the possible least periods. Therefore **every nonfolded profile** has rank at least n/4+E_even or n/4+E_odd.

The exact folded rank is n/4+ceil((k+q)/2)-1, 4kq=n. The balanced powers yield correction C_even=2^r-1 and C_odd=3*2^(r-1)-1. The nonfolded gaps above these minima are at least

    E_even-C_even = 2^(r-1)-2 >=2,
    E_odd-C_odd = 2^(r-1)-2 >=2.

So all minimum profiles are folded. The balanced choices are the unique minimizing unordered pair: the product is 2^(2r) or 2^(2r+1), and the smallest strictly larger sum is obtained by the next step away from balance (computed below); the ceiling cannot create a tie, since that next step increases the half-sum by at least 2. Each folded block has least period exactly 4k, because the cyclic support has exactly one adjacent 11 pair and one adjacent 00 pair. Hence the two swapped choices in odd h have distinct least periods, and there is exactly one or two projective profiles as stated.

## 3. Second distinct rank

For even h the next unordered powers are (2^(r-1),2^(r+1)), giving correction D_even=5*2^(r-2)-1. All further pairs have strictly larger ceiling-half-sum: on the positive powers-of-two grid the next step increases the larger power by at least half the sum, except that no step remains when the smaller is one; the exact sum difference under (k,q)->(k/2,2q), q>=k, is q-k/2>=q/2. For the unbalanced pairs under consideration this difference is at least 2, so the ceilings preserve strictness. The nonfolded estimate satisfies E_even-D_even=2^(r-2)-2>=0, with strict inequality for r>=4. Both swapped next-period folded witnesses exist and attain D_even. No integer rank lies strictly between the minimum and D_even. For r>=4 no nonfolded profile attains D_even either; this proves the second-rank classification.

For odd h the next powers are (2^(r-1),2^(r+2)), giving D_odd=9*2^(r-2)-1. Nonfolded ranks are at least n/4+E_odd, and the next folded rank gives the stated upper bound. E_odd<=D_odd, with E_odd-C_odd>=2. Together with the even case this proves the missing rank rho(n)+1 throughout n>=256.

## 4. Scope and future directions

This classification is stronger than the previous exact minimum; it identifies every extremizer on the entire large dyadic sequence without enumeration. The strengthened inequality in section 1 is also usable at any proper period m>=16. The remaining small dyadic lengths n<=128 and odd-h second-rank exactness need different equality analysis. The physical-disjoint rank and all non-dyadic cases are not resolved. Independent review and external priority are pending; no verified solution count change.
