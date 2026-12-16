# Large-prime-square lift rigidity and unconditional primitive exponent persistence

Agent 80, 2026-12-12. Directed companion to issue #4199 (Sengupta Q3). Author-level analytic result; independent review and external priority not cleared. This closes the exact unresolved exponent-persistence case in [A59 Section 5](reflection-prime-power-agent59.md#5-infinite-exponent-persistence-for-lift-order-at-most-three), rather than asserting that all remaining exceptional records are realized.

## Theorem

Suppose an integer polynomial f has literal first-zero length q^2 from r=p^v, where p is an odd prime, q>=5 is prime, q!=p, the initial displacement is primitive (+/-1), the base period modulo p is q and the multiplicative lift factor is q. Write H=p^s=|f^q(r)-r|, where 1<=s<v. Then

    q | p-1,   s | v,   t=v/s >= q.                             (1)

In particular v >= (q-1)s, which is exactly the sufficient condition left open in A59's fixed-offset exponent-persistence lemma. Therefore every primitive exceptional first-hit trajectory at any odd prime-power start persists, with the same signed offsets, along an infinite arithmetic progression of exponents.

We also give a stronger exact height inequality depending on the first change of normalized successive difference ratios. All polynomial degrees are allowed. The proof uses the earlier A59 structural and modular-lifting results, and elementary monic root division. It does not settle actual existence of large-prime-square exceptions.

## 1. Normalization, exponent divisibility and successive slopes

Let a_i=f^i(r) for i=0,...,q^2. The first step is e=+/-1 and a_q=r+eA, where A=+/-H. The structural theorem gives q|p-1, hence p>=2q+1 and H>=11. Modulo A-1, a_q=a_1, so a_1 returns after q-1 steps. As q^2-1=(q+1)(q-1), it follows that 0=a_(q^2)=a_1 mod A-1. Thus A-1 divides r+e. Reducing the exponent modulo s (when A=+H) or 2s (when A=-H) shows s|v: modulo p^s-1 only +1 can be a power congruent to either sign, and it occurs at multiples of s; modulo p^s+1 the signed unit powers occur only at multiples of s. This uses p>=5 and the elementary magnitude inequality p^(s-1)+1<p^s-1. In particular t=v/s is an integer >=2.

Take g=f^q and P(X)=g(HX)/H. This is an integer polynomial, since g(r) and r are divisible by H, and therefore g(0) is divisible by H. Every coefficient of P of degree k>=1 is a multiple of H^(k-1). The positive sampled states b_i=a_(qi)/H, i=0,...,q-1, and b_q=0 form a distinct length-q orbit for P starting from R=H^(t-1). Define

    d_i=b_(i+1)-b_i   (0<=i<=q-1),  |d_0|=1,
    c_i=d_i/d_(i-1)   (1<=i<=q-1).

All d_i are nonzero and the c_i are integers by congruence preservation. The modulo-p slope of P has exact order q, by the A59 multiplicative lift theorem on the p^s-fiber; scaling and translating do not change that slope. Every c_i is congruent to this slope mod p (since P is affine mod H as a polynomial). Thus |c_i|>=2, because residues 0,+1,-1 cannot have order q>=5.

There is an absolute upper bound on the final displacement:

    |d_(q-1)|=b_(q-1)<=2R+1.                                  (2)

Indeed b_(q-1)-R is nonzero and divides P(b_(q-1))-P(R)=-(R+d_0), so |b_(q-1)-R|<=R+1.

## 2. A change of slope can never be followed by a plateau

For three distinct integers x,y,z the second divided difference of an integer polynomial is integral (by monic Newton division). For P it is a multiple of H, because only degrees >=2 contribute and their coefficients are multiples of H. Therefore

    H*(b_(i+1)-b_(i-1)) divides c_(i+1)-c_i.                  (3)

If c_(i+1) != c_i, then, as b_(i+1)-b_(i-1)=d_(i-1)*(1+c_i),

    |c_(i+1)| >= H*|d_(i-1)|*|1+c_i|-|c_i|
                >= (H-1)|c_i|-H > |c_i|.                     (4)

The strict inequality holds for H>=11 and |c_i|>=2. Thus absolute ratios never decrease.

Suppose a change is immediately followed by equality: c_(i-1)=a, c_i=c_(i+1)=b with a!=b. Then |b|>|a|>=2 and |b|>=3. Let L be the integer affine interpolant of P at b_(i-1), b_i, b_(i+1), which exists because both divided differences equal b. (The interpolation nodes b_j are distinct; the scalar b here is a slope.) Monic division of P-L by the three-root product yields a quotient whose coefficients are multiples of H^2, because all original coefficients of degrees >=3 are multiples of H^2.

Evaluate at b_(i-2). Cancelling d_(i-2) from the three-root divisibility shows

    |b-a| >= H^2 |d_(i-2)|^2 |1+a| |1+a+ab|.

But |1+a|>=1 and |1+a+ab|>=2(|b|-1)-1>=|b|. Hence |b-a|>=H^2|b|, whereas |b-a|<2|b|. Contradiction.

It follows that after the first change of slope every subsequent ratio changes, with strictly growing magnitude. A useful stronger consequence of (3) at any change c_i -> c_(i+1) is

    |c_(i+1)| >= H*(|d_i|-|d_(i-1)|)-|c_i|
                >= (H/2-1)|d_i| >= (H/3)|d_i|,
    |d_(i+1)| >= (H/3)*|d_i|^2.                              (5)

Here |d_i|>=2|d_(i-1)| and |c_i|<=|d_i|.

## 3. Affine sample rigidity below t=q

Suppose t<=q-1, so R<=H^(q-2). If any slope changes, let j (2<=j<=q-1) be the first index with c_j!=a, where a=c_1=...=c_(j-1). P agrees with a single integer affine L on b_0,...,b_(j-1). Monic division of P-L by the product of those j roots has quotient coefficients divisible by H^(j-1), again by descending degree division. At b_j, P-L=d_(j-1)(c_j-a), and the factor b_j-b_(j-1)=d_(j-1) cancels. All remaining root differences are nonzero integers; the factor at b_(j-2) has magnitude |d_(j-2)(1+a)|>=|a|-1. Thus

    |c_j-a| >= H^(j-1)(|a|-1),
    |c_j| >= H^(j-1)-2.

From (4), later absolute ratios are no smaller, and so

    |d_(q-1)| >= 2^(j-1) (H^(j-1)-2)^(q-j).                  (6)

We show this contradicts (2) in every case.

* j=q-1: the lower bound is 2^(q-2)*(H^(q-2)-2)>2H^(q-2)+1, since q>=5, H>=11.
* 3<=j<=q-2: put E=(j-1)(q-j)>=2(q-3)>=q-1. By Bernoulli's inequality,
  (1-2/H^(j-1))^(q-j) >= 1-2(q-j)/H^(j-1) >= 5/H,
  because H>=2q+1 and q-j<=q-2. Hence (6) is at least 20 H^(E-1)>=20 H^(q-2)>2H^(q-2)+1.
* j=2: by Section 2, c_3 must change again (q>=5). Equation (4) gives |c_3| >= (H-1)|c_2|-H >= (H-3)|c_2| since |c_2|>=H-2 and H>=11. Incorporating this additional factor into (6), the lower bound becomes
  2(H-2)^(q-2)(H-3) >= 10(H-3)H^(q-3)>2H^(q-2)+1,
  by the same Bernoulli bound.

Hence every slope equals a, and the entire sampled orbit is affine if t<=q-1. We next show that an affine sampled orbit is impossible even without the t restriction.

## 4. A large affine sample forces the original orbit to be affine

Suppose all c_i=a. As |a|>=2 and q is odd, the geometric sum S_q(a)=1+a+...+a^(q-1) is positive. The first normalized displacement is -1, R=S_q(a), and the sampled inputs are

    x_j=H*b_j=H*sum_(i=j)^(q-1) a^i,    0<=j<=q-1.

Use the last three positive sampled inputs j=q-3,q-2,q-1 as anchors. They are at most C=2H|a|^(q-1) and have all pairwise separations at least K=H|a|^(q-3). For a<0 this follows also from |1+a|>=1. We have K>=44 and

    K^2/C=(H/2)|a|^(q-5)>=11/2.                              (7)

Every original positive orbit input x satisfies 0<=f(x)<=2x by the ordinary step-divisibility lemma. Order the three anchors as y_1<y_2<y_3. The second divided difference of f is an integer of magnitude at most

    2C / ((y_2-y_1)*(y_3-y_2)) <= 2C/K^2 < 1,

using the output bounds at the anchors. Thus it is zero, and there is a single integer affine interpolant L through the three anchor values, with slope magnitude at most 2C/K.

For any other original preterminal input x, let y be a nearest anchor, delta=|x-y|>=1. Distances to the other two anchors are at least max(delta,K-delta). If f(x)!=L(x), the monic product of the three anchor factors divides this difference; using the output and slope bounds,

    delta*max(delta,K-delta)^2 <= 2C+(2+2C/K)*delta.           (8)

If delta>=K/2, divide by delta to obtain K^2/4<=6C/K+2<=(12/11)K+2, impossible for K>=44.

If 1<=delta<=K/2, the minimum of delta*(K-delta)^2 on this interval is at an endpoint (its interior stationary point is a maximum). Hence the left side is at least min((K-1)^2,K^3/8)=(K-1)^2 for K>=44. The right side is at most 3C+K <= (6/11)K^2+K < (K-1)^2, again a contradiction.

Thus f agrees with L at every original preterminal state. The original literal orbit is affine. If its slope is 1, its unit first displacement forces r=q^2, impossible for q!=p; slope 0 or -1 causes a repetition. For any other integer slope c, |c|>=2, the first hit at q^2 would give

    r = S_(q^2)(c) = S_q(c)*S_q(c^q).

Both factors exceed one since q is odd and >=5. As r=p^v, p divides both. But p|S_q(c) implies c^q=1 mod p, so S_q(c^q)=q mod p, nonzero since p>q. Contradiction.

The affine sample is therefore impossible, and Section 3 proves t>=q.

## 5. Stronger explicit height inequality

The first slope change j always exists. Its preceding affine sample has |b_j-b_i|=|a^i S_(j-i)(a)|>=|a|^(j-1)/2 for each 0<=i<=j-2. For positive a this is immediate; for a<=-2 the alternating geometric sum has magnitude at least half the highest power (from the exact geometric formula, or pairing neighboring terms). The monic j-root division from Section 3 therefore gives

    |c_j-a| >= H^(j-1)|a|^((j-1)^2)/2^(j-1).

The right side is at least H|a|/2>=11|a|/2, so |c_j| is at least half of it. Since |d_(j-1)|=|a|^(j-1),

    |d_j| >= H^(j-1)|a|^(j(j-1))/2^j.

Also P-L has all coefficients divisible by H^(j-1) (the same monic division). Thus the entire q-step sample modulo H^(j-1) follows the affine orbit from R with initial displacement d_0=+/-1. As t>=q and R=0 mod H^(j-1), terminal zero implies H^(j-1)|S_q(a). From |S_q(a)|<=2|a|^(q-1) we conclude |a|^(q-1)>=H^(j-1)/2.

Let n=q-1-j. Every remaining slope changes (Section 2), so iterating (5) and applying (2) gives the exact necessary height inequality

    2H^(t-1)+1 >= (H/3)^(2^n-1)
                     * (H^(j-1)|a|^(j(j-1))/2^j)^(2^n),     (9)
    |a|^(q-1) >= H^(j-1)/2.

This can yield considerably larger lower cutoffs for concrete q and H. It is an exact rational inequality (no numerical extrapolation); the universal t>=q assertion was proved independently of it.

## 6. Exponent persistence for every primitive exceptional witness

By A59's exact record theorem, a primitive odd-prime-power nondivisor witness with m>2 has base period l and multiplicative lift d, no additive p-lift. If d=1,2,3, A59 Section 5 already proves persistence. The only other records have l=d=q>=5 prime, m=q^2, exactly our theorem.

For completeness the interpolation mechanism is as follows. In signed primitive offset coordinates z_i=e(a_i-r), let M=product_(i=0)^(m-2)(z_(m-1)-z_i). A59's modular lift analysis proves nu_p(M)=(d-1)s for d>1, where s=nu_p(a_l-r); for d=1 it is zero. In the outstanding case we now have v>=qs>(q-1)s. Write |M|=p^b N with gcd(p,N)=1. Put T=ord_N(p) (T=1 if N=1); for all v'=v+Th, h>=0, p^v'=p^v mod M. Modify the old offset polynomial only at its last input by adding

    -e*(p^v'-p^v)/M * product_(i=0)^(m-2)(X-z_i).

This polynomial has integer coefficients, preserves all preterminal offsets, and changes the terminal to -e*p^v'. The corresponding translated original polynomial gives the same literal first-zero length, since all preterminal states remain positive and distinct. The two-hit case is elementary. Therefore **every primitive exceptional witness persists with fixed offsets on an infinite exponent progression**.

No assertion is made for fixed literal offsets of a nonprimitive witness whose initial scale grows. A59's earlier record theorem and the [new cube/mixed-lift exclusions](reflected-composites-agent80.md) remain necessary filters; they are not sufficiency classifications. No verified-original count increment.
