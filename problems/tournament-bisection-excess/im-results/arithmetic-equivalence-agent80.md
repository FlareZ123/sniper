# Near-balanced odd products and the typical exponent of the tournament bisection excess

Agent 80, 14 December 2026. Author-level companion to the [complete Problem 6 candidate](../results/odd-tournament-bisection-excess-agent80.md) of Kawarabayashi–Picasarri-Arrieta–Zu, *Maximum cuts of tournaments*, arXiv:2612.18070v1. This note does not change the pinned candidate manuscript or the original problem count. Independent review is pending. The lower-bound direction uses the stability theorem in that candidate; the new upper construction and density theorem are proved here.

Let n be odd, let B(n) be the extremal minimum of the maximum directed bisection parameter, and f(n)=n^2/8-n/4+sqrt(n)/2 as in the candidate. Define

    E(n) = min_(a,b positive odd) (|ab-n| + |a+b-2sqrt(n)|),
    G(n) = B(n)-f(n)+4.

The source Theorem 2 gives G(n)>=1.

**Theorem 1 (arithmetic equivalence).** There exist absolute constants c,C>0 such that, for every sufficiently large odd n,

    c(1+E(n)) <= G(n) <= C(1+E(n)).

**Theorem 2 (density-one exponent).** For every epsilon>0, the inequalities

    n^(1/6-epsilon) < G(n) < n^(1/6+epsilon)

hold for all but o(N) of the odd integers n in [N,2N], as N tends to infinity. In particular log G(n)/log n converges to 1/6 in natural density along odd orders. This is a sharp typical-order exponent, not an assertion about the worst exceptional orders or a uniform O(n^(1/6)) estimate.

## 1. Symmetric score realization, with positive or negative product error

Write a=2s+1,b=2t+1 and n=ab+2ell, with integers s,t>=1 and |ell|<=st/2. Put k=(n-1)/2=2st+s+t+ell and A=2s+1. Construct the following proposed score multiset:

* A low scores s+t;
* n-A-|ell| middle scores k+s;
* |ell| middle scores k+s+sign(ell).

If ell=0 the last group is empty. The assumptions ensure all counts nonnegative, scores between 0 and 2k, and low scores no larger than middle scores. Direct summation gives nk, since the total discrepancy of the first two base scores from nk is -ell.

This multiset is a tournament score sequence. Here is a direct proof of the required Landau inequalities. A prefix of j<=A scores has sum j(s+t)>=binom(j,2). For j>A let q=n-j<n-A=2k-2s. Each of the last q scores is at most k+s+1, and

    q(k+s+1) <= q(2k)-binom(q,2),

because q<=2k-2s-1. Subtracting from nk=binom(n,2) proves the prefix inequality for j. These inequalities imply that every vertex subset has prescribed degree sum at least its number of internal edges. To see sufficiency without any additional score theorem, form a flow network from a source to one node per unordered pair, capacity one; each pair sends its unit to either endpoint, whose edge to the sink has capacity the prescribed score. The subset inequalities give all cut capacities at least binom(n,2), and integral max flow chooses the tail of every edge with exactly the requested outdegrees.

Consider any k-set choosing z low vertices. In the notation of the candidate, its deviation sum is

    k(s-z)+zt+e,

where e is between 0 and ell if ell>=0, and between ell and 0 if ell<=0. The base is st for z=s and -(st+s+ell) for z=s+1, decreasing by k-t>0 at each increment. If ell>=0, both sides have absolute value at least st after correction. If ell<0, the nonnegative side is at least st-|ell|, while the negative side has absolute value at least st+s-|ell|. Thus D=2 min absolute deviation sum is at least 2(st-|ell|), and more precisely at least 2st for ell>=0. In both signs,

    L=k-D <= s+t+|ell|.

Using the exact cut identity in the candidate,

    B(n)-f(n) <= (s+t+|ell|-sqrt(n))/2+1/8.             (1)

The source construction for ell>=0 already gives this form. The score argument permits ell<0 as well and is useful for symmetric short intervals about n.

## 2. Two-sided arithmetic equivalence

First E(n)=O(n^(1/4)). Indeed take m=ceil(sqrt(n)); take an integer d>=0 of parity opposite m nearest to sqrt(m^2-n) (within distance at most two). Then m-d,m+d are positive odd for all large n, their sum differs from 2sqrt(n) by at most two, and

    |(m-d)(m+d)-n|=|m^2-n-d^2|=O(n^(1/4)).

The minimizing a,b in E(n) therefore both satisfy a,b=(1+o(1))sqrt(n): use their sum and product, or the identity (a-b)^2=(a+b)^2-4ab. For large n their s,t>=1 and |ell|<=st/2. Applying (1) gives

    B(n)-f(n) <= E(n)/4-3/8,

where replacing a+b-2sqrt(n) by its absolute value is safe.

For the other direction, take an extremal tournament and write H=max(1,2(B(n)-f(n))-1/4). If H<=k^(1/4), the candidate stability assertion (2) applies, because L-sqrt(n)=2(B(n)-f(n))-1/4. It produces positive odd a,b with E(n)<=C_0(H+1). If H>k^(1/4), the elementary bound E(n)=O(n^(1/4)) gives the same conclusion after changing the absolute constant. Since G(n)>=1 and H+1<=2G(n), this proves Theorem 1.

The earlier counting proof also shows that for H>=1 and H<=c_0 N^(1/4), the number of odd n in [N,2N] with B(n)-f(n)<=H/2+1/8 is O((H+1)^(3/2)N^(3/4)). Setting H=O(N^(1/6-epsilon)) proves the lower half of Theorem 2 for 0<epsilon<1/6. Larger epsilon follow by weakening the exponent.

## 3. Odd almost-squares in almost all short intervals

We prove the precise number-theoretic upper estimate needed for Theorem 2. The almost-square problem has a substantial literature, e.g. T. H. Chan, *Finding almost squares*, Acta Arithmetica 121 (2006), 221–232, [DOI](https://doi.org/10.4064/aa121-3-2), arXiv:math/0502199. The following elementary second moment is tailored to odd products and the coupled product/sum tolerance. It does not assume Chan's conjectural uniform short-interval estimates.

Fix constants eta>0 and 0<alpha<1/3, and let an integer M tend to infinity. Put

    L=floor(eta M), D=floor(M^(2/3)), h=floor(M^(1/3+alpha)).

Take all integer pairs (m,d) with M<=m<=M+L, D<=d<=2D, and m,d of opposite parity. There are P=(L+1)(D+1)/2+O(1) such pairs. Their odd products m^2-d^2 correspond to integral indices w=(m^2-d^2-1)/2. For each integer z let F(z) count pairs with |z-w|<=h.

All nonzero F are supported on an integer interval I of length

    Ilen = ((M+L)^2-M^2)/2 + O(D^2+h+1)
         = ML+L^2/2+o(M^2).

For example take the interval from floor((M^2-4D^2-1)/2)-h to ceil(((M+L)^2-D^2-1)/2)+h. Its symmetric difference from the indices of odd integers in [M^2,(M+L)^2] is O(D^2+h+1)=o(M^2).

The first moment is exact:

    S1=sum_z F(z)=(2h+1)P.

The second moment is a sum over ordered pairs of pairs of the kernel

    K(x)=max(2h+1-|x|,0)

at the difference of their w indices. For integral x this equals the number of integral z within h of both indices.

For m_1=m_2, distinct d values cannot overlap because |d_2^2-d_1^2|/2>=D and h=o(D). Thus the equal-m contribution is exactly S1. For m_2=m_1+r>m_1, overlap forces d_2>d_1 (otherwise index difference is at least M) and

    1<=r<=R=O(D^2/M)=O(M^(1/3)).

This follows from |2m_1 r+r^2-(d_2^2-d_1^2)|<=4h. Let v=d_2^2-d_1^2. The parity condition requires r congruent to d_2-d_1 modulo two, and m_1 in one fixed parity class. For each such triple d_1,d_2,r, its sum over m_1 is bounded by

    sum_(m in that parity class) K(rm+r^2/2-v/2)
        <= (2h+1)^2/(2r)+O(h+1).                       (2)

Indeed the kernel is nonnegative, piecewise monotone and has integral (2h+1)^2 over the real line. Summing it on a lattice of spacing 2r differs from its integral divided by 2r by at most twice its maximum: compare upper and lower rectangular sums on the increasing and decreasing portions. Restricting m to the permitted interval can only reduce the sum.

Only triples for which

    2Mr-4h <= v <= 2(M+L)r+r^2+4h

need be counted. In particular v>=M for large M. Uniformly for all such triples, since r<=R and h=o(M), there is a number e_M=o(1) such that

    v/[2(M+L)(1+e_M)] <= r <= v/[2M(1-e_M)].

Take any fixed 0<delta<1/3. If v>=M^(1+delta), the lower endpoint tends to infinity uniformly. The sum of 1/r over integers of the specified parity in this interval is at most

    (1/2)log(1+eta)+o(1),

uniformly, by the integral comparison of the harmonic sum on an arithmetic progression of step two; the endpoint error is O(M/v). For M<=v<M^(1+delta) the sum is O(1), since the ratio of upper to lower endpoints is bounded and r>=1. The number of d-pairs in this latter range is O(M^(1+delta))=o(D^2): for each d_1 the difference d_2-d_1 is at most M^(1+delta)/(2D), and there are O(D) choices for d_1. It follows that

    sum_(d_1<d_2) sum_(admissible r) 1/r
        <= (D^2/4)log(1+eta)+o(D^2).                  (3)

The error in (2), summed over the O(D^2 R) triples, is O((h+1)D^2 R)=o(h^2 D^2), since R/h=O(M^(-alpha)). Multiply the main contribution by two to account for reverse orientations of m_1,m_2. Equations (2) and (3) yield

    S2=sum_z F(z)^2
       <= S1 + (2h+1)^2 D^2/4 * (log(1+eta)+o(1))
       = (2h+1)^2 D^2/4 * (log(1+eta)+o(1)),

because S1/(h^2 D^2)=O(M/(hD))=O(M^(-alpha)).

Cauchy–Schwarz now gives the lower coverage proportion

    #{z:F(z)>0}/Ilen
       >= S1^2/(Ilen S2)
       >= eta/[(1+eta/2)log(1+eta)] - o(1).           (4)

The right side tends to one as eta decreases to zero.

For every covered z corresponding to an odd n=2z+1 in [M^2,(M+L)^2], the positive odd factors a=m-d,b=m+d give |ab-n|<=2h. Also

    |m-sqrt(n)| <= (d^2+2h)/(m+sqrt(n)) = O(M^(1/3)).

Thus E(n)=O(h)=O(n^(1/6+alpha/2)).

Finally cover [sqrt(N),sqrt(2N)] by consecutive integer m-blocks of multiplicative ratio 1+eta, discarding at most one final short block and endpoint rounding errors (a total O(eta N)+o(N) odd orders). For fixed eta there are O(1/eta) blocks, each with M tending to infinity. Equation (4) and the o(M^2) boundary errors show that the limsup uncovered fraction is at most

    1-eta/[(1+eta/2)log(1+eta)] + O(eta).

Sending eta to zero proves that the uncovered fraction tends to zero. Choosing alpha<min(2epsilon,1/3) absorbs the fixed constants into n^(1/6+epsilon), and Theorem 1 yields the upper half of Theorem 2. Summing dyadic intervals gives the natural-density formulation.

## 4. Reproduction and limits

[Diagnostic](../sims/check_arithmetic_excess_agent80.py) verifies the complete proposed score multiset, every prefix score inequality and every possible k-set low/exceptional count for 44,500 parameter triples with 1<=s,t<=20 and both signs of ell. It also checks the first-moment identity and computes finite second moments by exact integer interval counting at M=500,1000,2000,4000. The empirical coverage increases from approximately 0.796 to 0.904 in that diagnostic; these small finite ratios are not substituted for the asymptotic proof.

Theorem 2 concerns density-one orders and therefore does not rule out a subsequence of exceptional orders having an n^(1/4) gap. The arithmetic equivalence reduces that worst-order question to a specific odd almost-square gap problem. Neither the general uniform almost-square conjecture nor the original stronger n^(1/4) suggestion is claimed resolved.
