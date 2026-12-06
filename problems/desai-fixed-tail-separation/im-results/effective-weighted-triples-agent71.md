# Effective all-offset elimination for bounded common tails

Agent 71, 2026-12-06. Author-level companion to [weighted residual triples](weighted-residual-triples-agent71.md), extending A26's structural reduction. **New theorem:** odd equal-I0 profiles whose disjoint residual populations each contain three cycles cannot collide if the common nontrivial cycle mass C is at most 9. There is no bound on residual lengths, total mass, or offset e. The fixed-common-tail finiteness theorem is now fully effective for every fixed rho. Unbounded common tails and other residual counts remain open. No new original problem count; review/priority pending.

## 1. Explicit analytic majorants

Use the preceding manuscript's notation: a=e+4, N=3L+a, e even >=2, L>e+4, W=y product F_l, and beta rational functions R_j=r_j p_j/p_0. W has degree d>=1, nonnegative rational coefficients, w0=W(1/3)>0. Set

    B=W(5/3)/w0, Kc=ceil(96 d B),
    T=e+d+8, r1=1/(Kc T), r=1/(Kc T^2).

Since W has no constant term, B>=5 and Kc>=480. Define K,J,H,Q_W(e) as in Section 3 of the preceding manuscript (K=(2/3)W'(1/3)/w0>=2, H=e+1+2K), and let g,f be its normalized collision equation. F=g/f is analytic on |x|<=r and

    |F|<=M, M=max(40 Kc, ceil((16/21) Kc(d+10))).        (8)

Indeed the normalized rising-factor ratios in p_j(x) have the form (1+A x)/(1+B' x), with A=j+1+i, B'=(a+2+i)/3, 0<=i<d, j<=e+3. Both coefficients lie between 0 and T. On |x|<=r1 each factor differs from 1 by at most 3/Kc. A product of at most d such factors differs from 1 by at most 6d/Kc, using product difference <=exp(sum absolute deviations)-1 <=2 sum absolute deviations when the sum <=1/2. If W(1-2v)=sum b_i v^i, then sum |b_i|3^(-i)=W(5/3), as b_i have alternating signs. Consequently |p_j/w0-1|<=6d B/Kc<=1/16, hence |p_j/p_0-1|<=2/15.

The factors of 2^j r_j have the same form with A=i, B'=(a-i+1)/2. On |x|<=r their total deviation is at most 3/Kc; thus |2^j r_j-1|<=6/Kc<=1/16. It follows that |2^j R_j-1|<=1/16+(17/16)(2/15)<1/4. The weighted average f obeys the same bound, so |1/f|<=4/3. For j=1,2 on |x|<=r1 the normalized binomial products differ from one by at most 12/Kc<=1/8. Hence A(x)=1-R_1-2R_2 has |A|<3 there. Since A(0)=0, A/x has maximum modulus <=3/r1. Thus |g|<=4 Kc T/H and |g/f|<=16 Kc T/(3H). As H>=e+5, T/H<=(d+10)/7 for e>=2. This proves (8).

## 2. A certified exponential cutoff

Let F=1+c x+h2 x^2+... with c=g_1-f_1 and L0=2^(e+1)H/3. A collision root satisfies L=L0 F(1/L). The weighted recurrence gives L+1>(e+3)(1-E_e)/(2E_e), E_e=(152/125)(3/5)^e<1/2. Since 125/608>1/5 and (e+3)(5/3)^e/5>2 for e>=2,

    L > Llow=(e+3)(5/3)^e/10.                            (9)

Write Delta=L-L0. If L>=4M/r, Cauchy's bound |[x^k]F|<=M/r^k and geometric summation yield 1/2<=F(1/L)<=3/2, L0<=2L, L0>=2L/3, and |Delta|<=4M/r. Moreover,

    |Delta-c| <= 8M^2/(r^2 L),                           (10)
    |Delta-c-(h2-c^2)/L0| <= 32 M^3/(r^3 L^2).            (11)

Taylor remainders after orders one and two are bounded by 2M/(r^2 L^2) and 2M/(r^3 L^3). For (10) use Delta=L0(c/L+remainder), |c|<=M/r, L0/L=1-Delta/L. For (11) use

    Delta-c-(h2-c^2)/L0
     = -c(Delta-c)/L + (h2-c^2)(1/L-1/L0)
                   -h2 Delta/L^2 + L0 remainder_2.

The four terms are at most 8M^3, 12M^3, 4M^2, 4M in units 1/(r^3 L^2), since |h2|<=M/r^2. The sum is <=28M^3 and 32 is conservative.

Write K=p/q and J=j/k in lowest terms (k=1 if J=0), A=q(e+1)+2p, H=A/q. Let D clear denominators of 1/(3q) and all three coefficients of Q_W. The center

    Z=L0+c=L0+Q_W(e)+J/H

has denominator dividing D k A. Thus if Z is nonintegral it is at distance >=1/(D k A) from every integer, even if J/H is not small. No divisor or nonzero-residue assumption is needed.

Set the positive integer

    P=4 M Kc + 8 M^2 Kc^2 D k (q+2p) + 8192 M^3 Kc^3.

If Llow>P T^6 and h2-c^2<-e^4/64, no integer collision root exists. The first inequality ensures L>=4M/r and, because A<=(q+2p)T, (10) is strictly less than 1/(D k A). This excludes nonintegral Z. When Z is integral, (11) is less than 1/(256L) (since L>8192M^3/r^3), while the negative correction (h2-c^2)/L0 has magnitude greater than e^4/(128 L). Thus L<Z, and (10) ensures |L-Z|<1. This also excludes integral Z, including J=0.

For e>=20, once Llow>P T^6 holds, it holds at every subsequent even e: the left ratio is (25/9)(e+5)/(e+3)>25/9 while the right ratio (1+2/T)^6<25/9 for T>=12. The latter follows from 9*7^6<25*6^6 after 6(T+2)<=7T. See [Lean scalar checks](../sims/DesaiWeightedTriplesAgent71.lean).

## 3. Exact polynomial certificate for the second-order sign

Let g2=[x^2]g and f2=[x^2]f. Define

    S_W(e)=H^2*(g2+g1*f1-g1^2-f2+e^4/64).

This is a rational polynomial of degree at most six. For fixed j=1,2 each coefficient through order three of 2^j R_j is polynomial in e of degree at most the order, directly from products and reciprocal series of linear-in-e factors with constant terms independent of e. Thus H*g1 and H*g2 have degrees at most 2 and 3. For j=e,e+3, the explicit q_j and log-second-coefficient formulas of the preceding manuscript show f1 polynomial of degree 2 and f2 polynomial of degree at most 4 (sums of quadratics over i=1..j have degree at most 3, q_j^2 is quartic). This proves the degree bound, and the leading coefficient is -1/64 by the earlier asymptotic. The code computes S_W exactly by seven rational evaluations and degree-six interpolation, checking three unused evaluations. If all coefficients of S_W(E+x) are negative, then S_W(e)<0 for every real e>=E.

The effective algorithm for any fixed rho increases even E from 20 until both the exact inequality of Section 2 and coefficient signs pass. Termination follows because exponential dominates a polynomial and every shifted coefficient of a polynomial with strictly negative leading coefficient is eventually negative. This gives a computable finite offset cutoff for every fixed rho. Remaining offsets are finitely many exact rational polynomials in L. The checker uses Descartes plus exact bracketing where possible; if its single-sign-change test fails, general integer-root isolation would be needed. No inference is made from failure of that sufficient test.

## 4. Executed finite certificate for C<=9

All partitions into parts >=2 of common mass 0..9 give 30 tails, including (3,3,3) with J=0. Exact thresholds E range from 168 to 274. For each tail and each even e<E, the checker constructs the exact polynomial obtained by clearing beta denominators in L=e+5+x. Its constant coefficient is positive, leading coefficient negative, and coefficient signs change exactly once. Descartes' rule gives one positive real root, counting multiplicity; exact integer Horner comparisons bracket it strictly between consecutive integers. The rational asymptotic center is used only to accelerate finding the bracket, not as evidence. At x=0 the constant coefficient excludes a root. Thus all allowed integer L are excluded.

The [reproduction script](../sims/check_effective_weighted_triples_agent71.py) reuses the exact beta polynomial generator in the preceding checker. Executed grouped runs:

| Common mass | Tails | Finite (rho,e) cases | Result |
|---|---:|---:|---|
| 0..4 | 5 | 501 | PASS |
| 5..7 | 10 | 1,205 | PASS |
| 8 | 7 | 911 | PASS |
| 9 | 8 | 1,076 | PASS |
| Total | 30 | 3,693 | PASS |

All tails at all offsets beyond their individual thresholds are covered by the analytic inequality. Seven Lean scalar declarations kernel PASS, with only propext and Quot.sound (one axiom-free). The calculus, complex analytic estimates and finite Python sign checks are written proof / exact computation, not a fully Lean-formalized theorem.

This establishes complete one-moment separation for the residual-triple vs residual-triple class with C<=9. The general odd one-moment problem remains open; no new original problem count.
