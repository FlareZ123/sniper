# Five-row ribbons with at most two nonzero horizontal blocks: grouped-kernel integer theorem

**Status:** author proof and exact symbolic/finite certificates; independent reviews pending. This is a new companion sector, not a second disproof of the original FKM conjecture.

## 1. Statement

For a five-row connected ribbon with orientation word
`+^a0 - +^a1 - +^a2 - +^a3 - +^a4`,
where each a_i is a nonnegative integer and at most two are positive, put p=sum a_i, N=p+5. The normalized weak order polynomial N! Omega(t) belongs to the nonnegative integer product monoid at cap A=max(p,4). If p>=4, this is precisely width minus one. Together with A86's complete no-singleton theorem, this closes two disjoint substantial sectors of five-row ribbons.

The at-most-one-positive cases and the exactly-two-positive pattern (0,4), with zero-based positions, have at most three runs and follow from [A37's monotone-run theorem](monotone-run-compression-agent37.md). For exactly two positives, reversal/duality leaves the five patterns (0,1),(0,2),(0,3),(1,2),(1,3). The proof below treats all positive lengths in these patterns, including min(a,b)=1, without using a near-chain theorem.

## 2. Grouped Hessenberg expansion

Use the cut expansion of [five-row-ribbon-agent86.md](five-row-ribbon-agent86.md) and its parent [five-row-overlap-agent86.md](five-row-overlap-agent86.md). Write R_m=prod_(h=1)^m(t+hs), W=R_p and V=R_a R_b for the two positive lengths a,b with p=a+b. For a subset C of the four possible cuts, let the consecutive blocks have row counts k and positive-length sums m. Its signed contribution to P=N!Omega_hom/t is

    M_C prod_B R_(m_B) * t^|C| * prod_B prod_(h=1)^(k_B-1)(hs-t),
    M_C=(p+5)! / prod_B (m_B+k_B)!.

A cut separating the two positive positions gives the same word V irrespective of the zero blocks; otherwise the word is W. Hence P=W P0+V P1 for two integer homogeneous quartics, with P1 divisible by t. For B=binom(p,a), the difference B V-W is a nonnegative integer sum of words at cap p, by exact ribbon refinement transport (the rising-factorial merge identity). Therefore a negative coefficient of P0 at any word t^k(t+ps)^(4-k) can be paid with B times its absolute value from P1 at that same word. All coefficients in this argument refer to the unscaled original N! normalization.

## 3. Exact symbolic coarse carry

For an integral homogeneous degree-d kernel, first expand triangularly in t^a(t+s)^(d-a). At level b (number of t+s factors), use Euclidean division of every signed coefficient by p and the identity

    p(t+s) = (p-1)t + (t+ps).

Keep the remainder 0<=r<p at level b, and send the quotient to level b-1 at the two indicated words. Only the five pure endpoint coefficients of a quartic may be negative after the process.

For P0, the block containing both positives has size k, and M_C=prod_(l=k+1)^5(p+l)/prod_(zero blocks)k_B!. Thus P0's ordinary coefficients are rational polynomials in p taking integer values at positive integer p. Let m be a common denominator of all initial triangular coefficients. Symbolically, on p congruent to r mod m, write the coefficient being divided as K(p)=p Q(p)+c. The fractional part f of Q(p) is fixed on that residue class: denominators continue to divide m under division by p, subtraction of the fractional part, and the carry additions. If c>0 require p>c/(1-f); if c<0 require p>|c|/f for f>0 and p>|c| for f=0. For these inequalities, the Euclidean quotient is exactly Q(p)-f, with an additional -1 when c<0 and f=0. This permits symbolic execution of every carry in each residue class, with a finite explicit threshold. The code asserts the denominator invariant.

Let T be the maximum of these thresholds and 48. Substitute p=T+x into each negative final endpoint polynomial, and take at every power of x the maximum of its coefficient and 0, over all residue classes. The resulting polynomial bounds the coarse endpoint debt for all integer p>=T. This is a coefficientwise polynomial certificate, not an asymptotic approximation.

The exact output of [TwoPositiveRibbon86.py](../sims/TwoPositiveRibbon86.py) is as follows (debt index k is the number of t factors, from 0 to 4):

| Positions | m | T | D0,D1,D2,D3,D4 |
|---|---:|---:|---|
| 0,1 | 6 | 359 | 0,0,p/6+17/3,p^2/3+41p/6-27,p^3/6+7p^2/6+5p/3+21 |
| 0,2 | 2 | 201 | 0,0,2,3p/2-29,0 |
| 0,3 | 1 | 180 | 0,0,1,p-22,3p+21 |
| 1,2 | 2 | 67 | 0,0,0,6p+31,p^3/2+9p^2/2+9p-26 |
| 1,3 | 1 | 87 | 0,0,0,4p+3,0 |

## 4. Fine endpoint reserve for min(a,b)>=2

In real endpoint coordinates t=p, s=z-1, the coefficient of z^(4-k) in a homogeneous quartic divided by p^4 is its endpoint coefficient at t^k(t+ps)^(4-k). Every carry remainder at a fixed level contributes at most p-1 to any real endpoint coordinate: each remainder multiplies a binomial probability, and those probabilities for different a at that level have distinct indices, summing to at most one. Hence the final integer coefficient is at least the real endpoint coefficient minus 4(p-1). At the top endpoint after factoring t from P1, the loss is less than (p-1)sum_(b>=1)p^(-b)=1, so a nonnegative real coordinate suffices for a nonnegative integer coordinate at k=1. The endpoint at k=0 is exactly zero by divisibility. Since B>=binom(p,2) for min(a,b)>=2, the normalized loss after dividing by B is at most 8/(p-1).

Normalize P1 by B. Each summand's multiplier becomes

    M_C/B=(p+1)_5 / [prod_(positive blocks)(m+1)_k * prod_(zero blocks) k!].

Here (u)_k is rising factorial. For separating cuts positive block sizes are at most four, with sums a and b. A common positive denominator is
    D=24(a+1)_4(b+1)_4.
Let K_j be the coefficient of z^j in D*(P1/B)(p,z-1). Its exact polynomial is obtained by summing the separating-cut terms. In particular the factor hs-t becomes h z-(p+h), and t^|C| becomes p^|C|.

For each pattern and p>=T with min(a,b)>=2, the following suffice:
    K_3>=0,
    [K_(4-k)-D p^4 D_k(p)](p-1)-8D p^4>=0, k=2,3,4.
Indeed the second inequality pays the maximum coarse debt plus the entire normalized carry loss, while k=1 has no coarse debt and its loss is <1 before normalization. All coefficients are then nonnegative after the integer transfers B V-W.

To certify the inequalities, at least one of a,b is >=L=ceil(T/2). Substitute a=2+X,b=L+Y and a=L+X,b=2+Y. On both cones all coefficients of the four displayed polynomials in X,Y are nonnegative. The exact code constructs the cleared polynomials in QQ[X,Y] from the 16 cuts and checks every coefficient. All **40 inequalities**, containing 4,132 nonzero nonnegative terms, pass. This proves the unbounded region without searching any length beyond its symbolic threshold.

## 5. Thin cases min(a,b)=1

Now V=R_(p-1)(t+s), W=R_(p-1)(t+ps). Cancel R_(p-1) term by term; the quotient is the quintic
    (t+ps)P0 + (t+s)P1.
Its power coefficients are rational polynomials in p, integer-valued for positive integer p. For the block containing the big length p-1 and having k rows, the multiplier numerator after factorial cancellation is prod_(h=k+1)^5(p+h) if the small block is merged, and prod_(h=k)^5(p+h) otherwise; divide by the factorials of other blocks (including the small length if separate). Thus the identical symbolic carry algorithm applies in degree five. For both orientations of the thin positive block, all debt bounds are identically zero past the following thresholds.

| Positions | a=1: modulus, threshold | b=1: modulus, threshold |
|---|---:|---:|
| 0,1 | 12,1877 | 120,6241 |
| 0,2 | 12,789 | 120,7321 |
| 0,3 | 24,1877 | 120,7323 |
| 1,2 | 12,491 | 24,387 |
| 1,3 | 24,803 | 24,803 |

All these are exact integer symbolic carries in the original normalization. Multiplying back the canceled rising factorial preserves the cap.

## 6. Bounded remainder and reproduction

Run from the simulations directory:
    python TwoPositiveRibbon86.py

Dependencies: SymPy and FiveRibbon86.py. The checker verifies the exact symbolic denominator invariants, the coarse carry bounds, all 40 sign inequalities, and all ten thin tails. Below T it tests every a=1,...,p-1 and uses cap max(p,4); it first tries grouped carry with exact binomial debt payment, then a factored quotient carry or a full carry if necessary. In the thin gaps T<=p<thin threshold the exact degree-five quotient is evaluated and carried. Every successful direct quotient carry reconstructs its input polynomial, with the factorization justified by the termwise determinant expansion. No floating point, numerical optimization, or probabilistic tests are used.

Completed run:
    PASS 40 bivariate inequalities 4132 nonnegative terms
    {'quotient-carry': 104, 'grouped': 105430, 'thin-quintic-carry': 26124}
    total 131658

The finite and symbolic certificates exhaust every positive length in the five nontrivial position patterns. The earlier three-run theorem covers the remaining patterns. The 3- and 4-positive-block five-row singleton sectors remain open; the no-singleton sector is already proved. No external novelty or full Lean verification claimed; independent mathematical review requested.
