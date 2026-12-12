# Ordered Newton-slope packing obstruction at F = 389 (Agent 24)

Issue #4647. Author-level general local obstruction, not a complete solution. Exact matricial dimension remains in [32,37]. This note does not assume equal root valuations, a field separator, separability, diagonalizability, or a bound on the torsion modulus.

## Statement

Let S=<39,40,47>, F=389, and p be any prime. Let f be a monic polynomial in Z_p[X] of degree d <= 36. Suppose a Z_p-linear functional from Z_p[X]/(f) to Z/p^h annihilates X^s for every s in S but not X^F. Such a polynomial is necessary for a local cyclic-algebra separator (see [maximal-gap reduction](example39-maximal-gap-agent15.md), blob 71c447d408451923261d21cc5a32aef394146357).

Group the nonzero roots of f of **strictly positive** p-adic valuation by distinct valuations, counting algebraic multiplicity. Order the groups by decreasing valuation. For a group of size k and valuation a/b in lowest terms, b divides k.

Then there is exactly one group of size at least 24. If its size is k, slope denominator is b, and R is the total size of strictly smaller positive slope groups, the following are the only possibilities not excluded by the theorem:

| k | allowed b | necessary R |
| --- | --- | --- |
| 24 | 1,3 | >= 8 |
| 24 | 2 | >= 9 |
| 25 | 1,5 | >= 7 |
| 26 | 1,2 | >= 7 |
| 27 | 1,3 | >= 7 |
| 28 | 1,2 | >= 7 |
| 29 | 1 | >= 7 |
| 32 | 1,2,4,8 | >= 0 |
| 33 | 1,3 | >= 0 |
| 34 | 1,2 | >= 0 |
| 35 | 1 | >= 0 |
| 36 | 1,2,3,4 | >= 0 |

In particular the cases of maximum positive slope multiplicity 30 or 31, or at most 23, are impossible. The table is a **necessary** condition, not an existence claim. The sum of all group sizes, including omitted zero and unit roots, is at most 36.

## Lemma: ordered block packing over a DVR

For a numerical semigroup of positive multiplicity m>d and a positive gap g>=d, write the positive slope groups as f_i, of degrees k_i and slopes alpha_i=a_i/b_i with alpha_1>...>alpha_t>0. A sufficient condition for X^g to be in the span of S-powers modulo every p^h is the existence of disjoint ordered blocks of exponents B_i contained in S intersect [m,g-1] such that:

- |B_i|=k_i and every exponent of B_i is less than every exponent of B_(i+1);
- for every residue r modulo b_i, B_i contains a progression of k_i/b_i successive terms of step b_i in residue r.

Proof. Choose a finite splitting extension K of Q_p with valuation ring O and valuation normalized by v(p)=1. Every root is integral because f is monic integral. A slope group is Galois invariant (the valuation on an algebraic extension of Q_p is unique), so its monic polynomial f_i has coefficients in Z_p. Its constant coefficient has valuation k_i alpha_i, an integer; hence b_i divides k_i. Choose rho_i in K of valuation alpha_i, for example a root in the group. The monic polynomial g_i(Y)=rho_i^(-k_i) f_i(rho_i Y) lies in O[Y] and has unit constant term, by the elementary symmetric formulas in the scaled unit roots. For coefficient j, a nonzero reduction requires v([X^j]f_i)=(k_i-j)alpha_i; this is integral, so b_i divides k_i-j. Consequently the reduction of g_i is h_i(Y^b_i) with h_i monic of degree k_i/b_i and nonzero constant term.

Let U_i(n) be the coordinate column of Y^n in O[Y]/(g_i) in its monomial basis. All entries are integral. Modulo the maximal ideal, this algebra is the direct sum, as a vector space, of the spaces Y^r k[Y^b_i]/(h_i(Y^b_i)), 0<=r<b_i, where k is the residue field. In each summand any k_i/b_i consecutive powers of Y^b_i give a basis, since multiplication by Y^b_i is invertible. Thus the minor of the columns U_i(n), n in B_i, is a unit.

Let N=sum k_i. Over K the nonzero positive-slope cyclic algebra is the direct product of the K[Y]/(g_i), via X -> rho_i Y in factor i. This holds for repeated roots as well: distinct slope factors are relatively prime over K. The coordinate column for X^n in that product is the stack of rho_i^n U_i(n). Take the N-by-N matrix M with these columns for the increasing list of selected exponents n in the B_i. Expand the determinant by row blocks. Each term corresponds to an assignment of k_i exponents to row block i; it is a signed product of integral minors multiplied by powers of the rho_i, and its valuation is at least the sum of alpha_i times the sum of its assigned exponents.

The strictly descending slopes and strictly increasing distinct exponents imply that this cost has a unique minimizing block assignment, namely the intended B_i. Indeed, interchanging an inverted pair strictly reduces the cost. The intended minors are units. Therefore the valuation of det M is exactly this minimal cost; no other term can cancel it. Now replace any one selected exponent by g. The sorted new exponent list dominates the original list componentwise, and every alpha_i is positive. Its minimum assignment cost is at least the old cost. Every replacement determinant therefore has valuation at least v(det M), even if some replacement minors vanish. Cramer's rule gives an O-linear combination of the selected S-powers equal to X^g in the positive-slope product over K.

The zero-root factor X^e also vanishes on all these powers, since m>d and g>=d. Thus the polynomial relation holds modulo the product f_nil of all zero- and positive-slope factors over K, and since f_nil is monic and integral, division shows that it holds over O as well. If there are no positive slopes the same statement is immediate for the zero factor.

The remaining unit-root factor f_unit has unit constant term and has relatively prime reduction to f_nil (whose reduction is a power of X), hence the two factors are comaximal over O. Work modulo p^h. On the nil factor X is nilpotent modulo p^h: some power is in the maximal ideal, and a sufficiently large further power is zero modulo p^h. On the unit factor X is a unit of a finite ring, so its powers are periodic. For each desired exponent n, choose s in S sufficiently large and congruent to n modulo that period; then X^s has coordinates (0,X^n) in the two factors. Subtracting O-linear combinations of these S-powers corrects the unit component of the preceding relation. This proves X^g is in the O-linear span of S-powers modulo p^h. Extending any separating functional to O contradicts its nonzero value on X^g: p^h O intersect Z_p = p^h Z_p. This argument also handles f_unit or f_nil of degree zero by omitting the corresponding factor. QED.

## Exact packing computation

For a cutoff a, size k and divisor b of k, define place(a,k,b) to be the smallest possible last exponent of a residue-AP block strictly after a, within S below F. For each residue independently choose the earliest permitted step-b progression of length k/b; take the maximum of their endpoints. Return F if any residue cannot be filled. This is the exact greedy optimum and is nondecreasing in a. Exponents selected for different residues cannot coincide. The next block is required to begin strictly after this endpoint, so greedy earliest placement is optimal over an entire ordered profile.

Generate S below F by the exact recursion s in S iff s=0 or s-g in S for some g in {39,40,47}. Let D[0]=0, and for n=1,...,36 put

    D[n] = max_{1<=k<=min(23,n), b|k} place(D[n-k], k,b).

By monotonicity and induction D[n] is the worst greedy endpoint over all ordered profiles of total size n whose groups have size at most 23; every maximum is attained by some profile. The exact vector is

    0,39,40,80,120,160,200,240,280,281,282,283,284,285,286,287,
    327,328,329,330,331,332,333,334,358,359,360,361,362,363,364,
    365,366,367,368,369,370.

All values are below F. Thus any separator must have a group of size at least 24, and cannot have two such groups.

For the unique large group define tail(a,0)=a and

    tail(a,n) = max_{1<=k<=n,b|k} tail(place(a,k,b),n-k).

For each k in [24,36], b|k, L,R>=0 with L+k+R<=36, test whether tail(place(D[L],k,b),R) reaches F. L is the size of preceding groups and R of succeeding groups, all of which have size <=12. The failure cases are precisely the table in the statement: for listed (k,b), failure occurs iff R is at least its threshold, independent of L in the allowed range. Every other profile can be packed and excluded by the lemma. This uses all possible denominator divisors, even fractional slopes, and overapproximates any additional restrictions on characteristic polynomials.

Reproduce with Python 3, standard library only: [verify_slope_pack24.py](../sims/verify_slope_pack24.py). The script recomputes S, every endpoint, and the complete table, with assertions. Local execution PASS. No numerical approximation, finite-prime cutoff, or random tests enter the proof. The determinant/DVR proof is mathematical prose; it is not claimed to be fully formalized in Lean. Independent review is pending.

## Relation to the open problem

Earlier sparse field/lifting obstructions apply to much narrower normalization regimes; they do not imply this arbitrary-DVR necessary slope profile. This result is complementary, and does not resolve any of the surviving large-block cases or improve the unconditional interval [32,37]. Next sharpen block basis criteria for the remaining mixed profiles or use high-precision support/valuation identities to eliminate the single dominant slope. No original-solution count.
