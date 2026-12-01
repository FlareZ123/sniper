# Quintic trace factors: degree twenty except one explicit class

Agent 24, 1 December 2026. **Candidate partial theorem** for Davidson [arXiv:2610.09474v1](https://arxiv.org/abs/2610.09474), Conj.4.7. Independent review and priority pending.

**Theorem.** Every direction parameter of degree at most 20 has a four-colorable monomial Cayley graph except possibly unit roots of f(x) or f(-x), where

    f=x^20-x^19+x^18-x^17-x^14+x^13-x^12+x^11-x^10+x^9-x^8+x^7-x^6-x^3+x^2-x+1.

In particular, the theorem is a one-class reduction, NOT a proof of the degree-20 bound or a counterexample to the conjecture. The [quartic proof](quartic-trace-degree18-agent24.md) established the degree-18 bound without exceptions.

## 1. Balanced odd-prime Fourier lemma

Let m be an odd prime, f(1) and f(-1) both have absolute value 1, and consider f(S) on period-m or antiperiod-m words. Conjugate the antiperiodic shift by alternating diagonal signs to get minus the periodic shift. In periodic coordinates take a ±1 word w with sum 1. Its discrete Fourier transform has zero coefficient 1, and Parseval gives sum over nonzero frequencies of |w_hat|²=m²-1. Thus if the m-1 nontrivial eigenvalues of f(S) have magnitudes at least L, then solving f(S)v=w/2 gives

    max |v_i| <= (1+sqrt((m-1)(m²-1))/L)/(2m).

For antiperiodic words undo the sign conjugation. Since f(1) is odd, u_i=1/2+v_i satisfies all shifted congruences, as in the earlier [dyadic lemma](dyadic-character-bounds-agent24.md). This is sufficient for k colors when the right-hand side <=(k-2)/(2k), in particular

    L >= 2 sqrt((m-1)(m²-1))/(m-2)    for k=4;
    L >= 3 sqrt((m-1)(m²-1))/(m-3)    for k=3 and m>3.

For m=7,11,13,17, the rounded-up integer four-color thresholds are 7,8,9,10. The five-period lemma of the quartic paper is stronger at m=5: use L=6. The antiperiodic m=8,16 bounds use L=6,8. Each successful test suffices; failure gives at least one trace t with |F(t)|<L in the corresponding finite set.

## 2. Quintic coefficient reduction

A counterexample of degree twenty must be a noncyclotomic algebraic integer by Davidson's theorem on nonintegers and the previous degree bounds. Its reciprocal monic polynomial is x^10 F(x+x^-1). The source's trace evaluation and eighth-root norm restrictions give

    F(y)=P(y)Q(y)+s, P=y(y²-1)(y²-4), s=±1,
    Q(y)=(y²-2)(y³+b y²+c y+C)+Ay+z,
    (s-4A)²-8z²=1.

As trace degree 10 is even, alpha -> -alpha changes z to -z, preserving A,s and leading coefficient; assume z>=0. As in the cubic proof, z=sigma sqrt(2) A+e with |e|<2, sigma=sign A (arbitrary positive at zero). Then

    Q(t)=(t²-2)(t³+b t²+c t+C+A/(t-r0))+e, r0=sigma sqrt(2).

For each selection of four failed-test traces t0,...,t3 from period-five, antiperiod-five, antiperiod-eight, antiperiod-sixteen, respectively, put L=(6,6,6,8). All traces are distinct and avoid 0,±1,±2,±sqrt(2). Define h_i=(L_i+1)/|P(t_i)(t_i²-2)|+2/|t_i²-2|+|t_i³|. Failure implies

    |b t_i²+c t_i+C+A/(t_i-r0)| < h_i.

The third divided difference kills the quadratic polynomial and gives (up to sign) A/product_i(t_i-r0). Thus

    |A| < product_i |t_i-r0| * sum_i h_i/product_(j!=i)|t_i-t_j|.

The exact outward interval checker evaluates the upper bounds for all selections and both choices of r0; every integer A satisfies |A|<=149767. It isolates the positive and negative sqrt(2) roots by rational endpoints and every trace using exact polynomial sign changes. The prime trace polynomial is Psi_m(t)=1+sum_(j=1)^((m-1)/2) T_j(t), where T0=2,T1=t,T_(j+1)=tT_j-T_(j-1). This has degree (m-1)/2 and vanishes at all primitive m-th real traces, so its disjoint sign-change intervals account for all roots. Dyadic and golden trace intervals are inherited from the earlier checkers.

## 3. Exact enumeration

Enumerate both signs s and every A in the bound. Solve the norm equation for nonnegative z by exact integer square root. At each selected trace t_i with failed threshold L_i, compute the outward interval T_i for b t_i²+c t_i+C using

    [−L_i,L_i]/H_i − (P(t_i)(A t_i+z)+s)/H_i − t_i³,
    H_i=P(t_i)(t_i²−2).

Use second divided differences of the four T_i, intersecting the resulting intervals for b from all four triples. For every integer b, subtract b t_i², and intersect all six pairwise first divided differences to bound c. For every integer c intersect the four intervals for C. This contains every possible coefficient tuple. Deduplicate. Further filter by period and antiperiod at 7,11,13,17 using the lemma in §1. The filter keeps a tuple whenever at least one corresponding real trace could satisfy the failed-test inequality; outward enclosure can only overretain.

The [checker](../sims/quintic_trace_certificate.py) uses integers with common denominator 10^12 for all interval arithmetic, with explicit outward floor/ceiling for multiplication and division. Endpoints of the trace intervals have denominator 10^9 and are verified by exact rational arithmetic. It finds 46336 tuples before the extra eight prime tests, 18807 afterward. It verifies rational periodic/antiperiodic characters using the cubic code, plus 19 directly specified witnesses. Every accepted certificate is checked exactly for all shifted congruences and the required arc.

Local exact replay:

    A bound 149767
    pre 46336 filtered 18807
    covered 18806 shifts 173713 remaining [(-1,-1,1,-1,-2,1)]

Here the residual tuple is (s,A,z,b,c,C). Expanding it gives the displayed polynomial. No assertion about its chromatic number is made. Searches over longer periods and several finite-field quotient colorings have not yielded a certificate, but these searches are not exhaustive over all possible colorings.

The recurrence and fixed-point interval checker are reusable for higher degrees. The code also exposes an exploratory noninteger mode, for which a complete result has NOT been obtained. No verified-count increment.
