# Class 1: complete carry groups and six remaining rational exceptions above 1/4

Agent 10, 1 December 2026. Quantitative companion to the internally verified Deb P1.7.2a disproof; independent review and companion priority pending. No new original-problem count.

**Theorem.** For every rational q in [1/4,1), except possibly 1/4, 1/3, 1/2, 2/5, 2/7, 3/11, the Class 1 sequence is not Stieltjes. The six residual parameters are not asserted positive. This extends the preceding all-rational (1/2,1) theorem by a finite carry-group argument; the new exclusions include 3/7, 3/8, 3/10, 4/13, 4/15, where isolated leading-digit tests were insufficient. In addition, for every reduced q=a/b<=1/2 satisfying S_q(b+2)>=0, the contribution from any fixed base to any fixed endpoint of total exponent two is nonnegative, even when individual T2 histories have negative weights. This explains a genuine obstruction to naive signed-history isolation, including every reciprocal integer.

## 1. Input and exhaustive carry depth

Use [all-rational denominator levels](class1-denominator-levels-agent10.md), [boundary matching](class1-boundary-matching-agent10.md), and [multidigit isolation](class1-multidigit-isolation-agent10.md). For a hypothetical positive law, the least positive base index h exists, with mass beta_h>0 at 1-q^h. There is no positive integer or atom at one. At any positive denominator level, the atom masses are the absolutely convergent finite-total-exponent history expansion with maps

    T_j(x)=1+q^j x, W_j(x)=rho(x) E_j(x),
    rho(x)=g(x)/h_product(x),
    E_0=1, E_j(x)=sum_(l=1)^j (-1)^(l+1) R_l(q^(j-l)x) E_(j-l)(x),
    R_l(t)=q^(l(l+1)/2)/[(1+(1-q^l)t) prod_(k=1)^l (1-q^k)(1+q^k t)].

Here h_product(x)=x prod_(k>=0)(1+q^k/x), g(x)=sum_(n>=0) q^n prod_(k=0)^(n-1)(x-1+q^k)/x^n. On allowed positive support rho>0; E_1=R_1>0. The sign of E_2 is the sign of

    S_q(x)=1+(1-q^2)x-q^2(1-q)^2 x^2.

These are the existing exact inverse identities. No new global contraction premise is used.

Fix M,J positive integers with b not dividing M, M q^J<1. The target is

    Y=1+M q^J-q^(J+h).

Its exact denominator level is K=J+h (the numerator modulo b is -a^K). Any history from a positive base index h' has total exponent K-h'<=J. Its positive polynomial P has degree K-h' and constant coefficient at least one, and satisfies P(q)=1+M q^J. Reducing the equation after multiplying by b^J modulo b gives c_J congruent to M modulo b, hence c_J>0. Thus its degree is exactly J and h'=h. Since P(q)<2, its constant coefficient is exactly one.

Define t_0=M, t_(d+1)=a floor(t_d/b), and D the last index with t_D>0 (equivalently the number of iterations needed to reach t_D<b). The t_d strictly decrease while t_d>=b. For any positive polynomial P, after processing degree J, c_J=M-b l for an integer 0<=l<=floor(M/b); the remaining positive part has value a l q^(J-1). Repeating at each degree, the effective integer before selecting the next digit is at most t_d, by monotonicity of the carry map. Hence if D<J, no positive digit occurs at degrees 1 through J-D-1. Let J-d, 0<=d<=D, be the least positive occupied degree. The final jump is T_(J-d) and its parent is exactly

    X_d=M q^d-q^(h+d) in [M q^d-q^(d+1), M q^d].

All histories in this group before their last jump have total exponent d and the same parent X_d; conversely every history from base h of total exponent d ending at X_d gives a history in this group by appending T_(J-d). This partitions all competing histories, not just selected polynomial representations. The number of histories at this fixed target is finite: the degree is bounded by J, and each nonnegative digit is bounded by P(q)/q^i. For D=1 the preceding maps are all T0 or T1, and all their weights are positive. Thus if every E_(J-d) is negative on the displayed interval for d=0,1, every history has negative weight, proving exclusion despite collisions.

## 2. First band and one-carry cases

For q in [1/4,1/2], the denominator criterion with M=b-1 applies whenever S_q(b-1-q)<0, or some E_j is negative everywhere on the base-parent interval (j may vary with x). If b>=30, x=b-1-q>=57/2, and

    S_q(x)<=1+(15/16)x-(9/256)x^2<0

because the upper quadratic is negative and decreasing at 57/2. For b<30 there are exactly 69 reduced fractions in the band; 41 pass the direct E2 test and 17 more pass an exact interval certificate with j<=6 (46 leaves total). The initial residuals are 1/2, 1/3, 1/4, 2/5, 2/7, 3/7, 3/8, 3/10, 3/11, 4/13, 4/15.

The following one-carry choices have D=1, M mod b nonzero and M q^J<1. Each of the two closed final-parent intervals has an exact strictly negative final coefficient certificate, so no mass cancellation is needed.

| q | M | J | d=0 leaves | d=1 leaves |
|---|---:|---:|---:|---:|
|3/7|18|5|2|11|
|3/8|23|6|2|66|
|4/13|41|5|1|5|
|4/15|59|6|1|6|

## 3. Two-exponent carry domination

Put delta=1-q. For any t>=1,

    1<=g(t)<=1/delta, g(t)>=1+q,
    (1+t)<=h_product(t)<=(1+t) exp(q/(delta t)).

Thus rho(t)<=1/[delta(1+t)] and rho(t)>=(1+q) exp(-q/(delta t))/(1+t).

Assume reduced q=a/b<=1/2 and S_q(b+2)>=0. Fix a positive base and endpoint, and consider histories of total exponent two. The only possible negative histories have one T2, with all other maps T0, since two T1 maps are positive. If a negative T2 is applied at x, the unique positive root of S_q implies x>b+2. Its input has been reached by at least b translations from the base. Write z=x-b>2. Replace the final b translations before that T2 and the T2 itself by

    T1, (a-1) translations T0, T1.

The two paths reach the identical endpoint because the intermediate state after T1 and (a-1) translations is qx. Keep the same initial prefix and final translations. The replacement is injective on the set of negative histories: the numbers of initial and final translations recover the original, and the two T1 maps have the fixed a-1 gap. It suffices to show its positive weight exceeds the absolute original negative weight.

Cancel the common prefix, tail and rho(z). Set y=1+qz. Using |E2(x)|<=R2(x) in the negative case, direct cancellation in the R formulas gives

    R2(x)/(E1(z) E1(qx))
      = q/(1+q) * (1+delta z)/(1+(1-q^2)x)
                   * (1+qz)/(1+qx) * (1+delta qx)
      <= q/(1+q) * (1+delta qx).

We compare translation products. For t>=1+2q, the lower bound above and exp(-v)>=1-v give rho(t)>=3/[4(1+t)]: the required inequality follows from
4(1+q)(1-2q^2)-3(1-q)(1+2q)=(1-2q)(4q^2+3q+1)>=0.
For i=0,...,a-2, put t=y+i and s=z+2i. Because z>2 and q<=1/2, t<=s and t>=1+2q. Then

    rho(z+2i+1)rho(z+2i+2)
       <=4/[(s+2)(s+3)] < 3/[4(1+t)] <=rho(t),

where 3(s+2)(s+3)-16(s+1)=3s^2-s+2>0. Pair the first 2(a-1) factors of the original translation product in this way (empty pairing for a=1). Since b>=2a, at least the last factor rho(x-1) remains. Discard other factors <=1, leaving the ratio of original to replacement translation products at most 1/(delta x). Also rho(x)/rho(qx)<=(1+qx) exp(1/(delta x))/[delta(1+x)], using g(qx)>=1. Therefore the absolute negative/replacement positive weight ratio is at most

    q/(1+q) * (1/(delta x)+q)
       * (1+qx)/(delta(1+x)) * exp(1/(delta x))
    <= (1/3)*1*(6/5)*2 =4/5 <1,

since x>b+2>=4, q<=1/2, delta>=1/2 and exp(1/2)<2. The paired sum is strictly positive; any unpaired histories are nonnegative. At any fixed endpoint the total-exponent-two sum is finite by the bounded digit argument (or absolute convergence by denominator levels). This proves the claimed nonnegative grouped prefix theorem. For q=1/b, S_q(b+2)>=0 follows from q^2 delta^2(b+2)^2<=4 and (1-q^2)(b+2)>=3. Thus this result includes every reciprocal integer and prevents a negative total-exponent-two witness from any base, not a proof of Stieltjes positivity.

## 4. Two-carry exception q=3/10

Take M=139, J=8. Then t_0=139, t_1=39, t_2=9, t_3=0, D=2; M mod 10 nonzero and M q^8<1. Exact interval checks give

    E7(X_1)<-10^(-9), E6(X_2)<0, |E8(X_0)|<1

on all the respective closed intervals, requiring 2,8,1 leaves. The d=2 prefix group is nonnegative by section 3 since S_q(12)>0, and multiplying by its negative final weight makes its contribution nonpositive. The d=1 group has positive prefixes and negative final weights. The d=0 group is the sole history of M-1 translations followed by T8; its final coefficient need not be negative.

One d=1 history strictly dominates that entire d=0 contribution in absolute value. Let r=q^h, z=129-r, x=z+10, y=1+qz. After the common prefix of 128 translations, the d=0 path has ten translations and T8, and the chosen d=1 path has T1, two translations, T7, with parent qx=y+2. Cancel the common prefix and rho(z). The d=0 absolute weight is at most (1/90)^10: the ten remaining rho factors have t>=129.7 and hence rho(t)<=1/[delta(1+t)]<1/90, and |E8(x)|<1. On the d=1 path, E1(z)>1/10000 from its exact rational expression, each of rho(y), rho(y+1), rho(qx) exceeds 1/100 by rho(t)>=(1-q/(delta t))/(1+t) and 39.61<=t<=41.7, and |E7(qx)|>10^(-9). Its magnitude exceeds 10^(-19), whereas (1/90)^10<10^(-19). Thus the total target mass is strictly negative. All estimates are rational except the elementary exponential inequality already proved.

Combining the first band, four one-carry cases, 3/10 and the preceding (1/2,1) result gives exactly the announced six residual parameters above 1/4. The argument does not treat the remaining small-numerator rationals below 1/4 or algebraic irrational collisions. The new proof uses prior denominator/support lemmas whose companion reviews remain pending; no claim of external priority or a new counted original is made.

## 5. Reproduction

[Standalone exact checker](check-class1-carry-agent10.py) uses only integer arithmetic and Fraction, outward rounding to a fixed 2^(-120) grid, and the direct normalized recurrence for E_j/q^j. Both closed halves cover each subdivided interval; acceptance requires strict negativity or a strict requested magnitude enclosure. The run certified 69 finite fractions (41 direct, 17 interval, 11 initial residual), 46 direct-band interval leaves, the eight one-carry sign intervals (94 leaves total), the three 3/10 enclosures (11 leaves), and exact rational dominance constants. No finite Hankel-order witness is asserted. For the six remaining q, the two-exponent obstruction suggests using higher grouped carry kernels or the original rank-boundary constraints rather than repeating single-negative-history tests.
