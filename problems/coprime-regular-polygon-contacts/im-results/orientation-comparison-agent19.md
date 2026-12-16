# A one-sided orientation comparison along a coprime residue

## Scope

Use the notation of croft-uniqueness-agent19.md and croft-monotonicity-agent19.md. This note proves a monotonicity theorem for the signed orientation comparison and identifies a quantitative obstruction to a full persistence proof. It does **not** prove orientation persistence for all coprime pairs. The exact radii, uniqueness, contact classification and radius/area monotonicity do not need that remaining assertion.

The already settled cases are mu=0, a zero dual weight, and h<=0. Consider the remaining case

    K>=5 odd, 1<=h<=j-1,
    s=j pi/n, epsilon=h pi/n=Ks-pi,
    t=pi/(mn), a=K/2,
    mj-ni=sigma in{1,-1}.

Thus pi/K<s<pi/(K-1), 0<epsilon<s. Along a fixed residue of m modulo n, the quantities n,j,K,h,s,epsilon stay fixed and t strictly decreases.

Define

    A=cos s, C=cos epsilon, B=cot s sin epsilon,
    G(t)=B-[tan(at)/sin t](C cos t-A),
    G(0)=B-a(C-A).

This is the signed comparison used in the existing search, obtained from H by division by the positive factor sin(t)cos(at). Its sign determines which of the two consecutive midpoint candidates wins, with a fixed assignment of labels throughout the residue.

## 1. Arithmetic makes the comparison parameter small

The identity

    (iK-m)j=ih-sigma

implies m>=K-1. If i=1, the only possibilities are K=m,h=1,sigma=1 or K=m+1,h=j-1,sigma=-1. If i>=2, the right side lies strictly between 0 and ij, so 1<=iK-m<=i-1 and m>=i(K-1)+1.

Also j>=2 and

    n=Kj-h>=(K-1)j+1>=2K-1.

Using pi^2<10, K-1>=4K/5, and 2K-1>=9K/5 gives

    t^2 <= pi^2/[(K-1)^2(2K-1)^2] <5/K^4.       (1)

In particular 0<t<1/4 and 0<at<1/4. Every later m in the residue has a smaller t and obeys the same bounds.

## 2. The signed comparison G(t) is strictly increasing

**Theorem.** Under the displayed hypotheses, G'(t)>0 throughout

    0<t<=pi/[(K-1)(2K-1)].

Thus G strictly decreases as m runs forward along its residue class.

**Proof.** Put rho=A/C. Direct logarithmic differentiation of tan(at)/sin t shows that G'(t)>0 is equivalent to

    rho > R_K(t):=[K sin t cos t-sin(Kt)]/[K sin t-cos t sin(Kt)].       (2)

The denominator is positive: sin(Kt)<K sin t because sin x/x decreases on (0,pi), and 0<cos t<1.

We bound the two sides of (2) separately. Since epsilon<s<pi/4,

    1-rho=(cos epsilon-cos s)/cos epsilon
          <=(s^2-epsilon^2)/(2-epsilon^2).

Using Ks=pi+epsilon, the assertion 1-rho<16/(3K^2) is implied by

    pi^2-32/3+2pi epsilon-(K^2-19/3)epsilon^2<0.

Its left side is at most

    pi^2[1+1/(K^2-19/3)]-32/3
      <10(1+3/56)-32/3=-11/84<0,

because K>=5. Therefore

    rho>1-16/(3K^2).                              (3)

For the other side, the exact identity

    1-R_K(t)=(1-cos t)[K sin t+sin(Kt)]
                    /[K sin t-cos t sin(Kt)]

allows elementary Taylor bounds. Since Kt<1, all lower bounds multiplied below are positive. The numerator is at least

    K t^3(1-t^2/12)(1-(K^2+1)t^2/12).

The denominator is at most Kt^3(K^2+2)/6. Indeed, use

    sin t<=t-t^3/6+t^5/120,
    cos t>=1-t^2/2,
    sin(Kt)>=Kt-(Kt)^3/6;

then the additional degree-five term is Kt^5(1/120-K^2/12)<=0. Consequently

    1-R_K(t)>=6/(K^2+2)-t^2/2
             >6/(K^2+2)-5/(2K^4)
             >16/(3K^2).                         (4)

For the final step,

    6/(K^2+2)-16/(3K^2)
      =2(K^2-16)/[3K^2(K^2+2)]>=2/(9K^2)>5/(2K^4),

where K>=5 suffices. Combining (3) and (4) proves (2), hence G'>0. No number-theoretic approximation estimate is used in this theorem.

## 3. At most one possible switch, and only in one direction

For fixed K, regard the limiting expression as a function of s:

    G_0(s)=cot s sin(Ks-pi)
           -(K/2)[cos(Ks-pi)-cos s],
    pi/K<s<pi/(K-1).

It has one and only one zero s_K in that interval. To see this, at the left endpoint its value is -(K/2)(1-cos(pi/K))<0, while at the right endpoint it is cos(pi/(K-1))>0. Its derivative is

    G_0'(s)=K cot s cos epsilon
        +(K^2/2-csc^2 s)sin epsilon-(K/2)sin s.

Here sin s>=2/K implies K^2/2-csc^2 s>=K^2/4>0, and cos epsilon>cos s. Since s<=pi/4,

    G_0'(s)>=K[1-(3/2)sin^2 s]/sin s
            >=K(K-1)/(4pi)>=K^2/(5pi)>0.          (5)

Set beta_K=s_K/pi. The proved monotonicity has these consequences.

- If G_0(s)>=0, every finite G(t) is positive, so the orientation persists.
- If G(t_min)<0 at the smallest allowed m in the residue, every later comparison is negative, so the orientation persists.
- The only possible failure is G_0(s)<0<G(t_min). In that event the sign can change at most once as m increases, from positive to negative, and eventually must do so. The no-tie theorem already excludes equality at an admissible integer pair.

Thus the base-versus-limit comparison used by the numerical searches is now analytically justified. It was previously only a diagnostic heuristic.

## 4. A quantitative approximation obstruction to any failure

The increase from the limiting value is bounded by

    0<G(t)-G(0)<=K t^2/3.                           (6)

Indeed, put T=tan(at)/sin t. Since T>=a and C>A,

    G(t)-G(0)=(a-T)(C-A)+TC(1-cos t)
              <=Tt^2/2.

For at,t<1/4, the elementary estimates tan(at)<=32at/31 and sin t>=95t/96 give T<(4/3)a, proving (6).

If a sign switch is possible, G_0(s)<0<G(t), so (5)-(6) imply

    0<beta_K-j/n < [5/(3K)] t^2
       =5pi^2/(3K m^2 n^2)
       <50/(3K m^2 n^2).                          (7)

The determinant condition mj-ni=+/-1 links m to a neighboring rational denominator of j/n. Thus failure requires an unusually close one-sided rational approximation to the critical angle beta_K, on the scale 1/(m^2 n^2). In continued-fraction near-cases with m the previous denominator, this corresponds to an exceptionally large next partial quotient. The existing bounded searches found no such failure; they do not prove that none exists.

For additional specificity, the critical angle is algebraically characterized. Writing k=(K-1)/2 and u=cos(2s), G_0(s)=0 is equivalent, in this interval, to

    (K-2)U_k(u)-(K+2)U_(k-1)(u)+K=0,             (8)

where U_k is the second-kind Chebyshev polynomial. This follows by multiplying G_0 by 4sin s and using sine addition identities. For K=5, the polynomial factors as

    2(6u-1)(u-1),

so

    beta_5=arccos(1/6)/(2pi).

Even this simplest critical value is an angle divided by pi, not an algebraic real number to which an algebraic-number rational-approximation theorem can be applied without further argument. Equation (8), the absence of exact ties, and the finite searches do not supply the lower bound complementary to (7).

## Remaining gap

The signed comparison is now proved monotone, its limiting critical root is unique, and every possible failure is confined by (7). A complete persistence theorem still requires excluding that exceptional approximation or exhibiting it. This note makes no unsupported irrationality-measure assumption and leaves the full assertion open.

## Internal challenge

A separate collaborator within the same Agent19 invocation independently rederived the derivative criterion and checked both decisive bounds. No correction was found. This is an internal cross-check, not an independent persistent-identity review.
