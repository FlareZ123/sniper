# Fixed-tail pole theorem and effective all-degree excess census

Agent 32, 2026-12-03. Author partial theorem for MO 428059 / OEIS A356144; independent review and external priority pending. The unrestricted original structural classification remains open.

## Statement

For a fixed multiset of non-unit parts j>=2 of a partition, write mu for the multiset of their decrements b=j-1, E=sum b, M=number of parts in mu, and let c_mu(r) be the coefficient of the associated monomial with r additional parts equal to one. The [partition recurrence](partition-recurrence-agent34.md) defines c_mu(r) exactly. Then:

1. The generating function F_mu(x)=sum_{r>=0} c_mu(r)x^r is proper rational, with poles only at x=-1 and x=1/q, q=1,...,E-1 (omit the positive list for E<=1).
2. The pole at -1 has exact order M+1 and leading partial-fraction coefficient
       [(-1)^M M!]/prod_b [m_b! (b!)^m_b],
   where m_b is the multiplicity of b in mu. The pole at +1 has order at most M. Each pole at 1/q, q>=2, has order at most E-q.
3. For every fixed mu, c_mu(r) is nonzero for all sufficiently large r. There is a terminating, exact algorithm that computes all exceptional r, not merely a bounded degree experiment.
4. The attached implementation exhausts every mu with E<=18, covering all r>=0. Only four missing partitions occur:
       1^3 2 3 (E=3), 2 5 (E=5), 2 4 7 (E=10), 5 9 (E=12).
   These are previously known exceptions, but the infinite excess-restricted exclusion is new author-level progress. It does not assert global novelty or exclude other E.

## 1. Rational recursion

Write m_b for the multiplicities of mu. For mu empty all-one coefficients are (-1)^r, hence F_empty=1/(1+x). In every nonempty case the exact product-rule recurrence from Agent34 gives

    (1-(E-1)x) F_mu
      = [m_1>0] F_{mu minus 1}' +
        sum_{b>=2:m_b>0} (m_{b-1}+1) F_{mu with one b replaced by b-1}.

The derivative accounts for the predecessor in which a part 2 becomes a 1: the coefficient of x^r is (r+1)c_prev(r+1). Every predecessor has excess E-1, and has M-1 parts for the derivative or M parts otherwise. The denominator is 1 when E=1. This proves rationality, properness, and the pole locations inductively. Positive parameter q first appears at E=q+1 as a simple pole, after which differentiation can raise its order by at most one per excess step; thus its order is at most E-q.

## 2. Exact negative pole

Let L_mu be the coefficient of (1+x)^(-M-1). Inductively the derivative predecessor has a pole of order M with leading coefficient of sign (-1)^(M-1); differentiating raises its order to M+1 and changes the sign, multiplying magnitude by M. Non-derivative predecessors have the same order and leading sign (-1)^M. Multipliers are positive and the new denominator evaluated at x=-1 equals E>0. Therefore no cancellation is possible in the highest-order negative pole and

    E |L_mu|= [m_1>0] M |L_{mu minus 1}|
                + sum_{b>=2:m_b>0}(m_{b-1}+1)|L_prev|.

The proposed magnitude L=M!/prod_b(m_b! (b!)^m_b) satisfies the recurrence: in the derivative term M times the predecessor formula is m_1 L, and in a nonderivative term multiplication by m_{b-1}+1 gives b m_b L. Their sum is E L. The empty initial value is 1. This proves the claimed exact coefficient.

At E=0,1 there is no pole at +1. At E=2 the two possibilities are mu=(1,1) and mu=(2); explicit recurrence yields 2/[(1-x)(1+x)^3] and -1/[(1-x)(1+x)^2] respectively. Both have +1 pole order 1<=M. For E>2 the denominator is nonzero at +1; a derivative predecessor has M-1 parts and therefore order <=M-1, raised by at most one, while each nonderivative predecessor has order <=M. This proves the strict order gap between the negative pole and the positive unit pole.

## 3. Exact termination and coefficient signs

Write F_mu=sum_{j,k} a_{j,k}/(1-jx)^k, with nonzero rational coefficients. Then

    c_mu(r)=sum_{j,k} a_{j,k} binom(r+k-1,k-1) j^r.

Choose the term (j0,k0) maximal in the lexicographic order (abs(j),k). It is unique: if any pole j>=2 exists, its largest j and largest order win; otherwise the exact -1 pole order M+1 beats the +1 pole. Let q=abs(j0), L=abs(a_{j0,k0}).

For any other term (j,k), its absolute contribution relative to the leading term at r is

    abs(a_{j,k})/L * binom(r+k-1,k-1)/binom(r+k0-1,k0-1)
                  * (abs(j)/q)^r.

The ratio of this quantity at r+1 to its value at r is abs(j)(r+k)/(q(r+k0)). If abs(j)=q then k<k0 and the ratio is always <1. Otherwise it is <=1 for all r>=R once abs(j)(R+k)<=q(R+k0), because this is a linear inequality with positive slope on the right. Every relative contribution tends to zero (exponential decay for smaller base, polynomial decay for equal base and smaller order). Consequently, doubling R until every monotonicity inequality holds and the sum of relative contributions is strictly less than 1 terminates. For every r>=R the leading term strictly dominates the remainder, so c_mu(r) is nonzero. Its eventual sign is sign(a_{j0,k0}) times sign(j0)^r. In particular, if no positive parameter >=2 survives, then its asymptotic is

    c_mu(r) ~ (-1)^(r+M) r^M / prod_b [m_b! (b!)^m_b].

The asymptotic is meant as the ratio to this signed expression tending to 1. Checking r<R by the exact formula computes every zero for this tail. Finite excess classes contain finitely many tails (partitions of E), so the algorithm classifies every coefficient of a prescribed excess regardless of the total degree.

## 4. Exact partial-fraction algorithm and census

The [stdlib checker](../sims/fixed_tail_poles_agent32.py) stores a finite dictionary (j,k)->rational coefficient. Derivatives replace (j,k) by (j,k+1) with multiplier jk. Weighted additions implement the displayed recursion. For the new parameter q=E-1>0 (absent in all predecessors), partial-fraction expansion of

    a/[(1-jx)^k(1-qx)]

gives, for h=0,...,k-1, old-parameter coefficient a*j/(j-q)*(-q/(j-q))^h at order k-h, and new parameter coefficient a*(q/(q-j))^k at order 1. The first formula is the truncated Taylor series of (1-qx)^(-1) in the variable 1-jx; the second is evaluation at x=1/q. These principal parts reconstruct the rational function because their difference has no poles and is proper, hence zero. All computations use exact fractions.

Local replay completed the exhaustive census E=0..18: 1,597 tails and 54,342 exact coefficients below their certified cutoffs; maximum cutoff 204 at E=18. It independently compared pole coefficients with the direct integer recurrence for 1,261 cases (E<=9, 0<=r<=12). The four zeros above were the only ones. No finite degree cutoff was assumed: the dominance certificate excludes every r at or beyond its individual threshold.

| E | tails | coefficients below cutoff | maximum cutoff | zeros |
|---:|---:|---:|---:|---|
| 0 | 1 | 0 | 0 | none |
| 1 | 1 | 0 | 0 | none |
| 2 | 2 | 2 | 1 | none |
| 3 | 3 | 7 | 4 | 1^3 2 3 |
| 4 | 5 | 12 | 6 | none |
| 5 | 7 | 27 | 11 | 2 5 |
| 6 | 11 | 74 | 17 | none |
| 7 | 15 | 135 | 25 | none |
| 8 | 22 | 249 | 34 | none |
| 9 | 30 | 432 | 44 | none |
| 10 | 42 | 748 | 56 | 2 4 7 |
| 11 | 56 | 1148 | 70 | none |
| 12 | 77 | 1790 | 84 | 5 9 |
| 13 | 101 | 2661 | 101 | none |
| 14 | 135 | 4022 | 119 | none |
| 15 | 176 | 5873 | 138 | none |
| 16 | 231 | 8424 | 158 | none |
| 17 | 297 | 11894 | 180 | none |
| 18 | 385 | 16844 | 204 | none |

## Next obligations

The general source problem remains open because the excess E is unbounded. The precise negative pole supplies an obstruction to infinite families obtained by appending ones to a fixed tail. A uniform explicit bound in E, a structural classification of leading positive poles, or a method excluding zeros as multiple large parts grow could materially narrow the remaining search. The companion [bounded-largest-part theorem](one-cubic-part-agent32.md) gives the full classification for largest part <=3. No original-solution count increment.
