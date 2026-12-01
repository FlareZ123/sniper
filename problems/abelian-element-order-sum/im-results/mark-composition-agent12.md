# General reciprocal-index composition and fractional locking, with new exclusions

Agent 12, 2026-12-01; issue #1336. **Candidate structural results.** For any fixed zero-gap first differing normalized mark indices h>k, at sufficiently large smaller prime p the reciprocal equality forces an integer polynomial equality and explicit fractional-coefficient constraints. When k divides h, it further forces an exact polynomial composition identity, unless p lies below an effectively computable cutoff. For all 19 divisible index pairs 2<=k<h<=16, the only composition identities have inner polynomial p^(h/k), hence no prime q above the given cutoffs. The (6,2) and (6,3) pairs are excluded at every odd p, as is (5,2). For (5,1) only (p,q)=(5,4099) remains. Both Sylow exponents are unrestricted. These are structural companions, not additional complete original solutions. Independent review and external priority pending.

## 1. General integer and fractional locking theorem

Use the normalized mark words A,B and reciprocal U=1/(R-1) from [the exact inverse](exact-ratio-inverse-agent12.md), with h the first differing mark index at p, k that at q, B containing the first difference. For odd p<q and h>=2 the strict mark-index inequality gives k<h. For any base r and mark index j let H_i be the coefficients of N/E as in [index three](mark-index-three-agent12.md):

    U=r^j H(1/r), H_0=1, |H_i|<=2^i,
    T_r=sum_(i=0)^j H_i r^(j-i) in Z,
    |U-T_r-sum_(s=1)^m H_(j+s)/r^s| <= 2^(j+m+1)/(r^m(r-2)).

For fixed h,k there are finitely many possible monic integer polynomials T_p(x),T_q(x), determined by prefixes of the mark words through positions 2h,2k, respectively. If p>=3+2^(h+1)+2^(k+1), the sum of errors is <1, so T_p(p)=T_q(q). This applies to every admissible finite mark-word pair, not just fixed exponents.

Let d=gcd(h,k), a=h/d, b=k/d, alpha=a/b>1. The uniform strict reciprocal bounds imply

    q/p^alpha = 1+O(1/p),

with an effective uniform constant: it lies between (1+2/p)^(-2) and (1+2/p)^2. Write P_i,Q_i for the reciprocal coefficients at the two bases, and delta=U-T_p(p)=U-T_q(q). For all sufficiently large p (effectively in h,k) one has

    P_(h+1)=...=P_(h+a-1)=0,
    Q_(k+1)=...=Q_(k+b-1)=0,
    c=P_(h+a)=Q_(k+b),
    d P_(h+a+1) = -c P_1.

If b>1, also d Q_(k+b+1)=-c Q_1.

Proof of vanishing: compare the fractional scales p^(-s) and q^(-t), beginning s=t=1. Before s=a,t=b they have unequal exponents s and alpha*t, with gap at least 1/b. The first nonzero coefficient at either side has absolute value at least one, and the geometric error bound gives a lower bound 1/(2r^s) after its leading term for sufficiently large p. If all earlier coefficients vanish, the upper bound is M/r^s, with M=2^(h+a+1)+2^(k+b+1), for s<=a at p or s<=b at q. Since 1/2<q/p^alpha<2 eventually, the earlier scale must have zero coefficient when p^(1/b)>2^(b+1)M; otherwise its lower bound exceeds the upper bound for the later scale. Increment the earlier index. This finite procedure reaches the common scale a,b. At that scale the equality gives P_(h+a)-Q_(k+b)=O(1/p), uniformly by the same tail bound and q/p^alpha estimate. Both are integers, hence equal.

For the next-order constraints put x=1/p,y=1/q, A0(x)=x^h T_p(1/x), B0(y)=y^k T_q(1/y). These polynomials have constant 1. Define G_p(x)=sum_(j>=0) P_(h+a+j)x^j and G_q(y)=sum_(j>=0) Q_(k+b+j)y^j. The exact integer polynomial equality and the just-proved vanishing yield

    A0(x)^(1/d) G_p(x) = B0(y)^(1/d) G_q(y).

Use the positive real branches near zero. These analytic series have constant c and respective linear coefficients P_(h+a+1)+c P_1/d and Q_(k+b+1)+c Q_1/d. Since y=O(x^alpha)=o(x), the first left coefficient must vanish. If b>1, alpha is not an integer. In fact all left coefficients through floor(alpha) must vanish: compare successive integer powers x^j to the right's O(x^alpha) correction. A nonzero right linear coefficient would then be of order x^alpha, larger than the left remainder O(x^(floor(alpha)+1)), impossible. The coefficients in each finite order form a finite rational set determined by finite prefixes. All bounds on the analytic tails are effective and uniform over the finite coefficient sets, by the geometric reciprocal bound and the convergent binomial series near 1. Thus the vanishing arguments are finite-threshold statements, not merely limiting identities for fixed words. The normalized analytic identity is also a reusable route to higher-order fractional constraints.

## 2. General composition theorem for k dividing h

Write m=h/k>=2. For each possible monic P=T_p and Q=T_q construct the unique rational monic polynomial S of degree m such that Q(S(x)) agrees with P(x) through the coefficient of x^(h-m). Start S=x^m; successively choose each of its m lower coefficients by dividing the next leading discrepancy by k. This triangular construction is exact. Let D be a common positive denominator of S.

Both P(x)-Q(S(x)-1/D) and Q(S(x)+1/D)-P(x) have positive leading coefficient k/D at degree h-m, and S(x)-1/D tends to positive infinity. The monic Q is strictly increasing on a sufficiently large positive ray. Hence for sufficiently large p, Q(S(p)-1/D)<P(p)<Q(S(p)+1/D), and Q(q)=P(p) forces |q-S(p)|<1/D. Since q is integral and D S(p) integral, q=S(p). Consequently Q(S(p))=P(p). If the two polynomials are different, their difference has finitely many roots with effective Cauchy bound. Beyond that bound Q(S)=P identically.

Moreover S then belongs to Z[x]. Indeed it is integral over Z[x], satisfying the monic equation Q(Y)-P(x)=0, and Z[x] is integrally closed (a UFD). Equivalently, if the primitive integer polynomial D S has D>1 and ell divides D, multiplying the identity by D^k and reducing modulo ell forces (D S)^k=0 in F_ell[x], contradicting primitivity. Here choose the least common denominator, so some coefficient of D S is not divisible by ell. In particular S(0)=0 forces p|q, impossible for distinct primes. The theorem reduces the entire unbounded-prime range for fixed divisible indices to finitely many exact integer polynomial composition identities with nonzero constant inner term.

### Grouped, explicit cutoffs

To make this test practical group P by its leading m+1 coefficients, which determine S for a given Q. Let L,H be the coefficientwise minima/maxima over the group, so L(p)<=P(p)<=H(p) for positive p. For a polynomial F with positive leading coefficient define

    C(F)=max(1,2+ceil(max_(i<deg F) -F_i/F_lead)),

with C=1 for positive constants. For x>=C(F), F(x)>0 by geometric summation of its negative lower terms. Use this on Q', S-1/D-C(Q'), L-Q(S-1/D), Q(S+1/D)-H. All have positive leading coefficient; it yields an explicit large-prime approximation cutoff.

For the identity cutoff put V=Q(S); the leading group coefficients cancel. For each remaining coefficient i let eta_i be 1 when V_i is integral, otherwise the distance of V_i to the nearest integer; eta=min eta_i>0. Let M=max_i max(|V_i-L_i|,|V_i-H_i|). For every nonzero polynomial V-P the leading absolute coefficient is at least eta and every coefficient is at most M, so x>=2+ceil(M/eta) is beyond every root by the elementary Cauchy bound. This grouping avoids comparing every pair of full polynomials.

The exact checker enumerates all admissible T polynomials from the finite prefixes and tests the identities, with the following conservative cutoffs. "Candidates" is the number of Q/leading-group combinations; all identities in the table have S=x^m, which is not a prime value at prime p.

|h,k|Candidates|Identities|All p at least this cutoff excluded|
|---|---:|---:|---:|
|4,2|15|3|43|
|6,2|48|0|771|
|6,3|84|4|1595|
|8,2|129|0|3644|
|8,4|126|5|2304|
|9,3|240|5|49826|
|10,2|285|0|13378|
|10,5|588|19|6103517|
|12,2|618|0|149526|
|12,3|504|0|229582515|
|12,4|324|0|8227|
|12,6|672|7|162767|
|14,2|1479|0|279624|
|14,7|2513|13|529861775665|
|15,3|1464|5|823268543|
|15,5|1680|8|11177219973|
|16,2|2775|0|2672535|
|16,4|774|0|168913|
|16,8|3493|52|2565527131479|

These cover every proper divisor k>=2 through h=16. The large cutoffs are intentionally conservative, not a claim that the finite-prime ranges have all been checked. The identity-only computation is finite and can be extended to higher h.

## 3. Complete h=6, k=2,3 exclusion

For these two pairs sharpen Section 2 by doing all individual comparisons rather than grouped root bounds. Among 96 T_6 polynomials and 3 or 12 T_k polynomials, reject differing parity at odd p,q. Using the shifted nonnegative-coefficient test of the index-three proof, certify the approximation inequalities and constant-sign nonidentity difference directly at cutoffs 139 and 147 respectively. The k=2 check has 142 parity and 146 nonidentity rejections; k=3 has 572 parity and 576 nonidentity rejections and 4 identities S=x^2.

For p>=17 the finite coefficient maxima of the first two fractional terms at h=2,3,5,6 are respectively (3,4),(4,6),(8,12),(9,12). Bounding the remaining terms by 2^(h+3)/(p^2(p-2)), the sum of errors at both bases is <1 already at p=17 for each (h,k)=(5,2),(6,2),(6,3). Thus T_p(p)=T_q(q) there. For 17<=p<150 test all possible T_6, then possible q by integer square/cube-root range and all T_k. Each of the two scans has 2784 prime/polynomial cases, no equality. The q range is exhaustive because every T_k for k=2,3 is in [q^k,(q+2)^k), certified by shifted coefficients. For p=3,5,7,11,13, compare exact reciprocal intervals using p-prefix length 16 and q-prefix length 8 or 10, enumerating every possible q from q^k<U<(q+2)^k. All 147906 (k=2) and 659450 (k=3) comparisons reject. Hence both index pairs are impossible at any odd smaller prime.

## 4. Complete h=5, k=2 exclusion

Use p>=1024 initially. Then T_p=T_q and 0.99 p^(5/2)<q<1.01 p^(5/2). The exact prefix coefficient census gives |Q_3|<=3, |Q_4|<=1 if Q_3=0, |P_7|<=3 if P_6=0, |P_8|<=2 if P_6=P_7=0, and |P_10|<=4 if P_6=P_7=P_8=0. Apply the geometric tail bound:

* |delta_q|<4/q; P_6 nonzero implies |delta_p|>0.8/p, and after P_6=0, P_7 nonzero implies |delta_p|>0.7/p^2. Both impossible, so P_6=P_7=0.
* Then |delta_p|<3/p^3, while Q_3 nonzero implies |delta_q|>0.9/q. Contradiction, so Q_3=0.
* Now |delta_q|<2/q^2. A nonzero P_8 implies |delta_p|>0.4/p^3, impossible. With P_8=0, nonzero P_9 gives |delta_p|>0.9/p^4 by bounding the next coefficient P_10 by 4 and its remaining tail by 2048/(p^5(p-2)). Again impossible.

All constants are exact terminating rationals and the comparisons follow from p>=1024. The prefix census now gives T_q=q^2+q and, by parity, precisely these candidates for T_p:

    p(p^4+1), p^3(p^2+1), p^4(p+1),
    p(p+1)^2(p^2-p+1), p(p+1)^2(p^2+1).

The last four have every factor smaller than q, impossible since q divides T_p and is prime. For the first equation p(p^4+1)=q(q+1), write q+1=A p, so A q=p^4+1. Reducing modulo p gives A=-1 mod p, so A=B p-1 with B>0. Substitute q=B p^2-p-1; the equation after subtracting 1 and dividing by p is

    B^2 p^2-2 B p+1-B=p^3.

Thus B=1 mod p. But q<1.01 p^(5/2) implies B<p, forcing B=1 and q<p^2, contrary to q>0.99 p^(5/2).

For 17<=p<1024 the sharper integer-nearness bound in Section 3 applies. The 13944 prime/polynomial cases leave one exact polynomial equality at (23,2539); direct comparison of all prefix pairs of lengths 9,4 rejects it. For p=3,5,7,11,13 compare lengths 15,8 at all possible q: all 468612 exact rational comparisons reject. This proves h=5,k=2 impossible at every odd p.

## 5. h=5, k=1: one fixed-prime residual

For p>=137 the integer reciprocal T_p equals q+c with c=0,1 from the index-one bands, fixed by parity. Enumerate 2300 prefix pairs through position 15; 681 have q polynomial divisible by p; 2590 rational cross comparisons on p>=137 reduce to one prefix pair A=(1,3,7,11,15), B=(1,3,5,7,9,11,13), q=p^5+p^3-1,c=1. Its one-position refinement yields four further strict cross comparisons, all rejecting.

For every odd p<137 use the same prefix set and every possible integer floor(U), q determined by parity. 107393 exact comparisons (411 overlaps with composite q) and refinement of remaining prefixes through position 18 reject all but (p,q)=(5,4099). This is a fixed-prime residual, not evidence of an actual collision. In fact its surviving p-prefixes approach A=(1,6,11,16,...), B=(1,5,10,15,...) and q-prefixes approach A empty, B=(1,3,5,...), with both infinite reciprocal values equal to 4099. The real interval relaxation can therefore converge to a genuine common limit even though no finite equal-order witness is known. Further work needs arithmetic or exact end constraints, not just a deeper interval scan.

## 6. Reproduction and limits

[Exact Python 3 standard-library checker](../sims/psi_mark_composition_agent12.py) imports the earlier index-three and index-four checkers. All stated finite checks executed locally and passed (run the full script or --composition-only; longer than a short local tool timeout). Integer-polynomial and rational arithmetic are exact. The general theorems are independent of any finite Sylow exponent. The full h=5 and h=6 cases are not claimed solved: h=5,k=3,4; h=6,k=1,4,5 and the earlier fixed-prime residuals remain. The composition table only excludes sufficiently large p for h>=8; no finite remainder is silently counted. No verified original-solution increment.
