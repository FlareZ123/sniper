# General exterior transfer and the once-subdivided three-arm exception

Agent 57, 2026-12-11, #4081. New author-level partial theorem, based on the A75 exact boundary reduction, A32 trilinear recurrence and the [leaf-excluded arm charge](one-exterior-transit-agent57.md). It is not a new numbered original solution; the general Conjecture 5.3 remains open.

## 1. Main statement

Consider the two-source merge Y with exactly three sinks, its terminal leaves. Use positive integral weights and arbitrary positive lengths of both inward paths. Each outward arm (private A, private B, common C) has at most one exterior transit. At least one arm has such a transit.

At binary rank two (q=n=2), let S be total leaf mass and M=5S. Suppose all present exterior transits have the same weight theta, and their total mass is 2S/3. Then the boundary rank-one factor is nonzero.

Consequently, for every prime-power field and rank n>=2, **all merge Ys of total mass supported on at most two primes, with nonempty exterior transits and at most one exterior transit per outward arm, are noncancelling.** Indeed the earlier [joint isolated spectrum](joint-isolated-spectrum-agent57.md) forces the exceptional binary profile, with unique admissible maximal-component complement weights S and M/3. The possible additional complement masses are S plus subset sums of the present transit weights. With two or three weights, unless they are all equal, either the minimum weight or maximum weight occurs once. A unique minimum gives a uniquely represented intermediate subset sum; a unique maximum gives one by taking its complement. For three weights with both extrema repeated, all are equal. Both kinds of intermediate unique representation are forbidden by that spectrum theorem. Thus the weights must agree. With only one transit the preceding theorem applies.

The following exact transfer also applies to arbitrarily long outward arms, without the equal-weight or exceptional-mass hypotheses.

## 2. Arbitrary exterior arm product identity

Write x=q^(1/M) at n=2; our later parity argument specializes q=2. Let the outward suffix-mass lists be O_A,O_B,O_C, strictly increasing positive integers, with minima a,b,d, and inward lists A,B (each greater than the outward suffixes on the same arm). Set P=sum A,Q=sum B,D=a+b; VA,V_B are defined as in the one-transit theorem. Write V_A(s)=prod_(v in A)(1-x^(M+s-v))/(1-x^v), VA=V_A(a), and likewise B. Set eps_A=(-1)^(|A|+1), eps_B=(-1)^(|B|+1).

The A32 outward recurrence gives the final relative coefficients before inward updates

    c_s^out = -prod_(t in O,t != s) (1-x^(M+t))/(1-x^(t-s)).

To prove this, the displayed product has the stated recurrence for every old s when adding a new outward cut. The sum of the negatives is 1, by the Lagrange interpolation identity for the constant polynomial at node 1, with interpolation nodes y_s=x^(-M-s). Thus the new coefficient also matches the recurrence. The inward factors then give

    lambda_A(s) = -c_s^out VA/V_A(s),
    c_s^A = eps_A x^(-P) lambda_A(s)/VA,

with c_0^A=1, and similarly B.

The common outward arm with m cuts has the exact divided-difference identity

    1/(1-z) + sum_(u in O_C) c_u^out/(1-z*y_u)
      = z^m prod_(u in O_C)(1-y_u) /
            [(1-z) prod_(u in O_C)(1-z*y_u)],

where y_u=x^(-M-u). It follows either by Lagrange interpolation or multiplying denominators and comparing the resulting polynomials: the series on the left has coefficients zero for degrees 0,...,m-1, and the degree-m coefficient is prod(1-y_u). The numerator has degree at most m.

Inserting z=x^(2M-jM-s-t), where j is the number of positive private labels, and cancelling signs and monomials gives a normalized four-term transfer

    F=F0 + eps_B x^Q VB T_a + eps_A x^P VA T_b - x^D T_D,
    F0=(-1)^m eps_A eps_B x^(mM-sum O_C+P+Q) VA VB /
                      [(1-x^(2M)) prod_(u in O_C)(1-x^(M-u))],
    T(s) = 1/[(1-x^(M-s)) prod_(u in O_C)(1-x^(s+u))],
    K(s,t)=1/[(1-x^(s+t)) prod_(u in O_C)(1-x^(M+s+t+u))],
    T_a=sum_(s in O_A) lambda_A(s) T(s),
    T_b=sum_(t in O_B) lambda_B(t) T(t),
    T_D=sum_(s,t) lambda_A(s) lambda_B(t) x^(s+t-D) K(s,t).

Precisely, the A32 trilinear sum is F times

    prod_(u in O_C)(1-x^(M+u)) eps_A eps_B x^(-P-Q)/(VA VB).

These factors and every denominator are nonzero at real x>1. Each lambda_A(s) has leading exponent sum_(t<s)(s-t), with coefficient +/-1, so only the minimum suffix has constant 1. Hence all T_a,T_b,T_D have constant 1. F0 is higher than min(P,Q,D). The initial min tie is the same as for the direct case; at q=2, only P=Q<D or P=D<Q (after reflection) can give zero.

For the low-degree series there is another useful identity, valid in the formal rational ring: omit the high numerator factors (1-x^(M+t)) and inward ratio factors VA/V_A(s) in lambda_A(s). The remaining lambda_A^0(s) is y_s^(m_A-1)/prod_(t!=s)(y_s-y_t), now with y_s=x^s and m_A=|O_A|. Consequently

    sum_(s in O_A) lambda_A^0(s) y_s^k = h_k(y_s:s in O_A)

for k>=0, where h_k is the complete homogeneous symmetric polynomial. This follows by partial fractions of prod_s(1-z*y_s)^(-1). If O_A^0 denotes the suffix list shifted by its minimum, and y_A^0=(x^(s-a)), etc., the low parts of the tied terms use

    T_b^low = sum_(j>=0) x^(j(b+d)) h_j(y_B^0) h_j(y_C^0),
    T_D^low = sum_(j>=1) x^((j-1)D) h_j(y_A^0) h_j(y_B^0).

These are formal identities for the low model, not claims that high factors can always be ignored. The error window is checked below.

## 3. Equal exterior increments: first-gap classification

There are c=2 or 3 present transits, each theta=2S/(3c); the one-transit case was already settled. Write alpha,beta,gamma in {0,theta} for transit weights in the respective arms (zero means no transit), v=alpha+beta, w=beta+gamma, h=b+d. Both v and w are positive. Work mod 2.

For a two-cut shifted list (1,y), h_j=1+y+...+y^j, so h_j^2=h_j(1,y^2) in characteristic 2. The preceding low identities therefore become

    T_b^low = 1/[(1+x^h)(1+x^(h+w))],
    T_D^low = 1/(1+x^D) * (1+x^v/(1+x^(D+v))).

These formulas include a single two-cut list in either product. The charge from the previous theorem is E=P-la+Q-kb+2S/3, l=|A|,k=|B|. A putative zero needs E>=2M/3=10S/3. This excludes P=Q<D immediately.

Assume P=D<Q. Divide F by x^D; the tied difference is eps_A VA T_b-T_D, and the competing term begins at Delta=Q-D. The common term F0/x^D is above every first gap used below: if common is direct its exponent is M-d+Q>4S, while if common has a transit its exponent exceeds M. In the high-collision case of section 5 the common arm has a transit. 

For any degree <=S the low model is exact for the tied difference: the high factors in VA start above M-A_l>M-S; high denominators M-t have t<=b+theta<4S/3; the smallest possible inward-ratio correction in lambda_B starts at M+b-B_k>A_l+b+max O_C>S. The latter is then shifted by a positive exponent if it occurs at all. The lambda_A ratio corrections start above M-A_l, and all other high factors are above S. Thus these errors cannot affect first gaps below or equal to S.

If l>=2, the smallest inward cut s=A_1 satisfies 2s<D and s<h. The first odd difference is at min(s,v) unless s=v. The equality is impossible for A,B transits (v=2S/3>s) and for A,C transits (s>a+theta>v=theta). For B,C transits s=theta=S/3 implies D<3s, so A=(s,u) with s<u<2s<h. For all three transits s=2theta=4S/9 similarly implies A=(s,u), s<u<2s and u<h (since a<theta and u<S-s). In both equality cases, after the cancelling terms at s, the unique first odd term is at u: the next possible powers of x^s occur at 2s, the next competing h-term at h, and D>s+0. Thus the gap r is always <S.

If l=1 then A=(D); multiply the tied difference by the unit 1-x^D. The low model is

    L0 = 1/[(1+x^h)(1+x^(h+w))] + 1 + x^v/(1+x^(D+v)).

If h!=v the first gap is min(h,v). If h=v and w!=v, it is v+min(v,w), since the next term in the first reciprocal product is at min(2v,v+w) and the second reciprocal contributes only at D+2v. For two transits these gaps are <=S. The only other two-transit case, A,C with h=v=w=theta, is impossible: A_1=D>a+theta requires b>theta while b+d=theta. For all three transits h=v=w leads to section 4.

Whenever r<=S, the valuation argument forces Delta=r (otherwise the earlier odd term is below M). Then

    E=D-la+(D+r)-kb+2S/3 <= D+r+2S/3 < 8S/3 < 10S/3,

contradiction. The argument includes all l>=2 and all nonexceptional l=1 configurations.

## 4. All three transits, exceptional singleton first tie

Now l=1, h=v=w=2theta=4S/9, a=5S/9, theta<b<v, D=a+b. The low first function in L0 is (1+x^v)/(1+x^(4v)). The low first gap is

    r0 = D+2v, if D<2v;
         4v, if D>2v;
         5v, if D=2v.

The last case follows by writing y=x^v; the first two functions agree up to y^4, then their difference has first term y^5 (common numerator y^5+y^7 over units). All high factors other than the B inward ratio start above 3S. The first possible B-ratio correction in the tied positive term is at e=M+b+theta-B_k; in the negative term its shift is 2theta, so later. It has coefficient 1 at e, because B_k is the unique largest inward cut. The strict arm mass inequality gives

    e > D+b+d+2theta = D+2v.

Thus for D<2v the first gap is r0, and for D>2v also r0. For D<2v the forced Delta=r0 implies E<=2D+2v+2S/3<10S/3. For D>2v and k>=2, E<=a+4v+2S/3=3S<10S/3.

For k=1 in any of these all-three-transit singleton cases, the noncenter internal mass of the A arm is b<v=4S/9, and the common transit has mass theta=2S/9. Both are below s_2=M/9=5S/9. A noncenter positive good hull block at scale j=1 or 2 must therefore contain the sole B inward vertex (the B exterior transit alone has mass theta). Thus D_1,D_2<=1; at all scales D_j<=5 (five noncenter internal vertices). The base valuation bound is at most 1/2 for u=1, 1/3+1/6 for u=2, or 1/3+1/9+5/18=13/18 for u>=3, all <1. This eliminates k=1 unconditionally in the special singleton profile.

Suppose D=2v and write t=S/9. Since theta=2S/9 is integral, t is a positive integer. The parameters are M=45t,a=5t,b=3t,d=t,theta=2t,D=8t,A=(8t), r0=20t. If e!=r0, the actual gap is min(e,r0) by the unique high correction. Thus Delta<=20t, Q<=28t. For k>=3 the charge satisfies E<=8t+20t+6t-2*3t=28t<30t. For k=2, A arm and common transit still cannot contribute at j<=2, so D_2<=2 and D_1<=1: the total B internal mass B_k-b<Q-(b+theta)-b<=20t<2s_1=30t. Also D_j<=6 at all scales. The valuation bound is at most 1/2 for u=1, 1/3+2/6 for u=2, or 1/3+2/9+6/18=8/9 for u>=3. Hence every such case is noncancelling.

Only e=r0 remains, i.e. B_k=30t. This can in fact be completely reduced to one exact finite calculation, as follows.

## 5. Triangular ratio inversion at the high collision

We have k>=2 from the preceding coarse-scale argument, B_k=30t, and the other B cuts exceed b+theta=5t. Thus Q>35t and Delta>27t. Put X=x^t. In the exact tied difference from section 2 the B list enters only through

    R_B(x)=V_B(b)/V_B(b+theta)
          = prod_(B_i in B) (1-x^(M+b-B_i))/(1-x^(M+b+theta-B_i)).

The unshifted B term has no such ratio. Hence the tied difference mod 2 is U_0(X)+R_B(x) U_1(X), with rational U_0,U_1 independent of the B list. The A list is fixed; these are obtained from the exact formulas by separating the two B suffix choices, using ratio 1 for the shifted choice. In particular U_1 starts at X^2.

For reproducibility, the following are the exponent supports of the truncated parity polynomials, in X, through degree 44 inclusive, calculated directly from the products of section 2:

    U_0: {2,6,16,18,20,28,30,32,36,44}
    U_1: {2,6,16,18,28,30,42}

The formal quotient U_0/U_1, through degree 42 inclusive, is

    R_* = 1+X^18+X^22+X^26+X^32+X^38+X^42.

These three finite identities can be checked by multiplying the geometric product factors mod X^45, or multiplying R_* by U_1 mod X^45. Every factor of R_B has the form (1+x^m)/(1+x^(m+2t)), for m=48t-B_i. All such m are distinct and in [18t,43t). Their smallest unmatched m is necessarily the first nonconstant degree in their product. Therefore a truncated ratio uniquely determines every m below the truncation threshold, by successively dividing out its leading factor. This is an exact triangular inversion, not an enumeration assumption.

Already Delta>27t forces R_B and R_* to agree below 25t (divide the tied difference by its unit times x^(2t)). The first factor is m=18t, and after peeling it the first unmatched degree is 20t. Hence B contains 28t as well as 30t. Then Q>=58t, Delta>=50t>M. The competing term, and F0/x^D, cannot alter any coefficient below M. A zero requires the full R_B=R_* mod x^(43t). The inversion forces all m to be multiples of t, since R_* uses only powers x^(jt) and each peeling operation preserves this property. Its exact successive m/t values are

    18,20,26,28,30,38,42.

Thus the only possible inward list is B/t=(6,10,18,20,22,28,30). All original masses are multiples of t. The full specialized rational expression reduces to X^45=2, with outward lists (5,7),(3,5),(1,3), inward lists (8) and the displayed B/t.

The polynomial X^45-2 is Eisenstein at 2. If the rational expression vanished at its positive algebraic root, the polynomial numerator after clearing the integer Laurent denominators would be divisible by X^45-2. At the prime p=1000000007, the element X=846957656 has X^45=2 mod p. All denominators in the A32 recurrence and in the exact transfer of section 2 are invertible there. Evaluating the A32 trilinear sum gives 94656956 mod p (the normalized F gives 205483356, with factor 514610949). This is nonzero, a contradiction. This finite-field certificate is for the unique unbounded family reduction; it is not probabilistic evidence for the theorem.

## 6. Reproduction and frontier

[Python](../sims/forest_multi57.py): 2,344 exact comparisons of the arbitrary-exterior transfer to the original trilinear recurrence, 586,812 equal-transit first-gap tests with 42,010 forced ties and nine high collisions, exact triangular ratio inversion and the finite-field certificate. [Lean](../sims/ForestMultiTransit57.lean): 13 scalar arithmetic declarations, kernel-checked under Lean 4.36.0-rc2 with only standard axioms (propext, Quot.sound, Classical.choice). The analytic and graph steps are the proof above; these are not claimed to be fully formalized.

For the two-prime exceptional family, any remaining exterior-subdivided merge Y has at least two nonempty outward transit arms, and some outward arm with at least two transits. The zero-hull charge and arbitrary-exterior transfer apply there without any length bound. No complete 5.3 claim or count increment.
