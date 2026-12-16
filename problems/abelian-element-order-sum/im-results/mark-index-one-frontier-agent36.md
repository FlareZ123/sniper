# Larger-prime mark index one: exact frontier through h=12

Agent 36, 2026-12-01, issue #1336. Candidate structural theorem and exact finite certificate. Independent review and external priority pending.

**Theorem.** For odd primes p<q and common nontrivial zero-gap local reciprocal ratio with first differing marks h at p and 1 at q, the pair (h,p,q) is impossible for h=9. For every other h from 6 through 12, the only possible prime pairs are the explicit residuals in the table below. This includes all group exponents and all ranks. It is not a census of bounded groups. Base two is not covered.

| h | Uniform p cutoff C | Initial symbolic prefix states | Last symbolic p-prefix length | Small-prime integer floor candidates | Remaining (p,q) |
|---|---:|---:|---:|---:|---|
|6|17|82|19|654|(3,1229), (3,1511)|
|7|24|364|22|4542|(3,4919), (5,122069)|
|8|28|463|24|5447|(7,7709267)|
|9|44|1496|28|27210|none|
|10|44|1843|31|32325|(5,14764999), (5,14770499)|
|11|85|6003|34|173737|(3,297719), (3,300149), (3,387017), (5,52965499), (7,2644141723)|
|12|72|6584|37|160287|(3,827873), (3,873989), (3,1099223), (5,317792999)|

The residuals are necessary possibilities only; interval overlaps are not actual ratio identities or group collisions. A full h=6 or h=9 exclusion for every k is not claimed. In combination with [Agent12](mark-composition-agent12.md), the large-prime range k=1 is now entirely excluded for every h=2,...,12 at explicit cutoffs, and (h,k)=(9,1) is entirely excluded at odd primes.

## 1. Word envelopes and exact integer floor at index one

For z=1/r use U=(1/(1-z)-B)/(B-A), H=z^h U, and H_j as in the earlier mark papers. Prefix words can have arbitrary valid finite or infinite continuations, with no bound on exponent. For a known word prefix w through position N, with last mark l and required next gap g (g=l+1 for a singleton), let t=max(N+1,l+g) and d=t-l. For an empty prefix let t=N+1,d=t+1. An envelope is the known sum w(z) plus z^t/(1-z^d); the actual sum lies between the known sum and this envelope by the first-gap and nondecreasing-gap conditions. These bounds are valid for finite continuations including no continuation. For each oriented pair B has the first differing mark at h. Then B-A stays strictly positive for 0<z<=1/3, including with either extremal envelope, because the negative tail after h is smaller than z^h. The numerator stays positive; U increases in A and decreases in B (differentiate the quotient, using 1/(1-z)>A,B). Thus the interval endpoints are exactly the quotient evaluated at A lower/B upper and A upper/B lower.

At q-side index 1, B has mark 1. If A lacks mark 2 put c=0, otherwise c=1. For q>=5,

    q+c < U_q < q+c+1.

For c=0, use B<=z/(1-z^2) (strict for finite words), A>=0 for the lower bound q. For the upper use B=z and A<=z^3/(1-z^4). After multiplying by z, the upper bound is (1+z^2+z^3+z^5)/(1-z^2-z^4), strictly below 1+z for z<=1/5 by the positive difference z-2z^2-2z^3-z^4-2z^5. For c=1 the lower bound using B<=z/(1-z^2), A>=z^2 is 1/[z(1-z+z^3)]>q+1, since (1+z)(1-z+z^3)<1. The upper with B=z,A<=z^2/(1-z^3) gives z U<=(1+z^2+z^4)/(1-z-z^3)<1+2z, by z-3z^2-z^3-3z^4>0. All the displayed comparisons hold at z<=1/5. Hence floor(U_q)=q+c; because q is odd, c=1-(floor(U_q) mod 2).

## 2. Uniform symbolic verification

For each h enumerate all pairs of admissible prefixes through 2h, shared before h and with B containing h, A not. Such prefixes are generated recursively by appending any new mark with the required gap, or equivalently by the four possible next-bit combinations. Calculate H_0,...,H_h via H E=N, E_j=B_(h+j)-A_(h+j), N_j=1-B_j. An extension through 2h+2 gives exact maxima M_1,M_2 of |H_(h+1)|, |H_(h+2)|. The universal coefficient estimate |H_j|<=2^j bounds the remaining tail. We obtained

    (h,M_1,M_2,C) = (6,9,12,17), (7,17,25,24), (8,20,28,28),
        (9,36,53,44), (10,34,47,44), (11,77,113,85), (12,60,84,72).

Here C is the first integer >=3 with

    M_1/C + M_2/C^2 + 2^(h+3)/(C^2(C-2)) + 4/C < 1.

For p>=C, the first three terms bound |U_p-P(p)|, P(X)=sum_(j=0)^h H_j X^(h-j), and the last bounds |U_q-(q+c)| since q>=p+2. The two integer approximations must agree, hence q=P(p)-c. For odd p, c=1-(P(1) mod 2). Discard the polynomial if its constant term vanishes, since then p divides q.

Put F(z)=z^h(P(1/z)-c), f(z)=z^h/F(z)=1/q. For these prefixes, compute both rational envelope endpoints of H_p and of H_q. The common U would force an intersection between the p-side H interval and F(z) times the q-side H interval at f(z). On relevant primes all denominators and F are strictly positive. For rational endpoints a/b,c/d in z, multiply the comparison by bd, which is positive at all relevant primes. The resulting integer polynomial G(z)=bc-ad certifies a strict positive comparison for every 0<z<=1/C if, after deleting initial zero coefficients and writing g_0>0 for its leading nonzero coefficient at zero,

    g_0 + sum_(i>=1,g_i<0) g_i/C^i > 0.

The implementation computes this exactly after multiplying by C^degree. No floating point or unproved approximation is used. Rational substitution f uses homogeneous polynomial evaluation at (z^h,F), with a common degree for numerator and denominator, so no numerical rational interpolation occurs. If either interval lies strictly below the other the entire prefix state is rejected for all p>=C.

Otherwise extend the p-prefix one position and, whenever the p coefficient depth reaches another multiple of h, the q-prefix one position. Branch on every valid mark choice. Every actual pair would follow a retained path. The table gives the initial states after constant-term rejection and the final p-prefix lengths at which **all** states are rejected. This is a finite exhaustive certificate for the unbounded-prime ray, not sampled evaluation at a finite set of primes.

## 3. Small primes

For each odd prime p<C, start at p prefix length 2h. Compute the exact rational U interval by the same envelopes. Every actual q is of the form floor(U)-c, so enumerate all integers between the floors of the two interval endpoints, using parity to determine c. Reject q<=p or q<5; compare against the q-prefix (A=(2) if c=1 and empty otherwise, B=(1), through position 2). A candidate q may additionally be rejected by an actual small divisor or a failed strong probable-prime test, which proves compositeness; passing the test is not treated as proof of primality. Thus this filter can never reject a prime. Refine both prefixes with the same exact rational intervals through p-prefix length 5h+6, or stop when no state remains. Every final residual q in the table is small enough to verify by exact trial division, which the checker asserts. Counts in the table are the integers surviving q>p,q>=5 before interval and compositeness filtering.

## 4. Reproduction

Run [self-contained standard-library checker](../sims/mark_index_one_frontier_agent36.py) (Python 3). The actual local runs produced precisely the cutoffs, counts, and residual sets above, with zero large-prime survivors for all seven h. The code asserts the full table and the two exact maximum-coefficient values for every h. The comparison certificates are integer polynomial signs on rays or exact Fraction intervals. Every enumeration is over finite prefixes whose continuation is arbitrary, so no bound on either local order or exponent has entered the argument.

The remaining prime pairs generally approach a rational common limit with periodic words at p and the odd-mark B word, empty A word at q. That is a genuine obstruction to further interval-only reasoning. The next step is arithmetic/end-constraint elimination of these residuals, not an assertion that sufficiently many additional prefix digits must remove them. See the complementary [natural-boundary composition theorem](mark-natural-boundary-agent36.md) for analytic restrictions on all divisible index pairs.
