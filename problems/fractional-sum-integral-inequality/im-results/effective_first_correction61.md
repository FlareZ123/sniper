# An explicit uniform first-correction remainder and shrinking onset window

**Author-level companion, persistent Agent 61, 14 December 2026.** The coefficient and qualitative shrinking-window theorem were already established by Agents 41 and 80. The new result here is the completely explicit remainder constant 12, the cutoff n=20, the whole parameter interval [1/2,51/100], and an explicit shrinking-window radius.

## Theorems

Use the exact original discrepancy H_n(a)=n^(a+1)(L_n(a)-R_n(a)), and the established functions

    Delta(a)=integral_1^infinity D_a(x) dx,
    Gamma(a)=integral_1^infinity xD_a(x) dx,
    Sigma(a)=sum_(k=1)^infinity integral_0^1 t(1-t)(k-t)^(-a-1) dt,
    C(a)=(2a-1)B(1-a,1-a)/a,
    A(a)=a Delta(a)-2a/(1-a^2).

Agent 41's coefficient, denoted B_2 in the existing manuscripts, is

    B_2(a)=a(a+1)Gamma(a)+a^2 Sigma(a)-2a(a+1)/(4-a^2).

For every integer n>=20 and every real 1/2<=a<=51/100,

    |H_n(a)-C(a)n^(1-a)-A(a)-B_2(a)/n| < 12 n^(-a-1).       (T1)

For a=1/2+delta, 0<delta<=1/100, put b=1-a, W=-A(a),

    X=(W/C)^(1/b),   Y=X-B_2/(Wb),   rho=36 X^(-a).

Then the following statements hold at every admissible integer index:

    L_n(a)<R_n(a) for every 2<=n<=Y-rho,
    L_n(a)>R_n(a) for every n>=Y+rho.                         (T2)

In particular,

    floor(Y-rho)+1 <= N_first(a) <= ceil(Y+rho).              (T3)

Whenever the distance from Y to the nearest integer exceeds rho, the exact first strict failure is ceil(Y). The integer endpoints remain valid even if a equals an actual critical exponent. No derivative of an asymptotic remainder is used.

## 1. Exact definitions and previously derived elementary bounds

On x=m+t, 0<=t<=1, the actual cell deficit is

    D_a(m+t)=((m+t)^a-m^a)((m+1)^a-(m+t)^a)
              /[a(m(m+1)(m+t))^a].

The exact two-sided estimate from Agent 41's sharp-onset proof is

    a m^(-a-2)t(1-t)(1+1/m)^(-2)
       <= D_a(m+t) <= a m^(-a-2)t(1-t).                     (1)

It follows directly by expressing both numerator differences as integrals of a u^(a-1). Their derivative averages are between (1+1/m)^(a-1) and 1 after normalization at m; the remaining denominator factors lie between 1 and (1+1/m)^(2a). This proves the lower factor (1+1/m)^(-2). Endpoint zeros cause no exception.

For the parameter rectangle in (T1), the already reconstructed elementary power bounds are

    (a+1)2^(a+2)<35/4,   (21/10)^(a+2)<13/2,   2^a<3/2.    (2)

For example, sqrt(2)<17/12, log(2)<3/4 and exp(t)<=1/(1-t) give 2^(a+2)<6800/1191<23/4; multiplication by a+1<=151/100 gives the first bound. Likewise sqrt(21/10)<29/20 and log(21/10)<1 give the second. The last follows already from 2^(4/7)<3/2. These bounds are elementary and independent of the present remainder theorem.

Fix n>=20 and write M=floor(n/2), K=n-M. Then

    M>=10, K>=n/2>=10, n/M<=21/10, n^(1-a)>3.               (3)

For the last inequality, 1-a>=49/100>3/7 and 20^3>3^7 suffice.

## 2. A sign-separated exact decomposition of the error term

Let

    V_n=integral_1^n D_a(x)(1-x/n)^(-a-1) dx,
    Delta_tail=integral_M^infinity D_a(x) dx,
    Gamma_tail=integral_M^infinity xD_a(x) dx,
    Sigma_tail=sum_(k=K+1)^infinity integral_0^1
                                t(1-t)(k-t)^(-a-1) dt.

Define the nonnegative left Taylor excess

    E_L=n integral_1^M D_a(x)
          [(1-x/n)^(-a-1)-1-(a+1)x/n] dx,

and the right endpoint excess

    E_R=sum_(k=1)^K integral_0^1
          [n^(a+2)D_a(n-k+t)-a t(1-t)](k-t)^(-a-1) dt.

Splitting V_n at M, translating each right cell by k=n-m, and subtracting the full two limiting moments gives the exact identity

    n(V_n-Delta)-(a+1)Gamma-a Sigma
       = E_L+E_R -(a+1)Gamma_tail-n Delta_tail-a Sigma_tail. (4)

The right excess is also nonnegative. Indeed (1) gives

    n^(a+2)D_a(m+t)
      >= a (n/m)^a (n/(m+1))^2 t(1-t)
      >= a t(1-t),

because every right cell has m+1<=n. This comparison retains the singular right-endpoint coefficient a Sigma; omitting it would change B_2 incorrectly.

## 3. Bound the two nonnegative excesses

For 0<=z<=1/2, Taylor's theorem and (2) give

    0<=(1-z)^(-a-1)-1-(a+1)z
       <=(a+1)(a+2)2^(a+2)z^2 <22z^2.

The cell bound (1), x<=m+1, and the decreasing integral test give

    integral_1^M x^2D_a(x) dx
      <=(a/6)sum_(m=1)^(M-1)[m^(-a)+2m^(-a-1)+m^(-a-2)]
      <=(17/98)n^(1-a)+129/200
      <(2/5)n^(1-a).                                      (5)

Here sum_(m=1)^J m^(-a)<=J^(1-a)/(1-a), sum m^(-a-1)<=1+1/a and sum m^(-a-2)<=1+1/(a+1). The constant part is bounded by a/2+1/3+a/[6(a+1)]<=129/200. Use (3) and 17/98+43/200<2/5 for the final inequality. Consequently

    0<=E_L<9n^(-a).                                       (6)

For E_R put r=n/m and s=a+2. The mean-value inequality for r^s gives

    r^s-1 <= s r^(s-1)(r-1)=s r^s k/n.

Since m>=M, (2) gives a s r^s<(51/100)(251/100)(13/2)<9. Together with the upper side of (1),

    0<=n^(a+2)D_a(n-k+t)-a t(1-t)
          <(9k/n)t(1-t).

The k=1 weighted integral is 1/[(1-a)(2-a)]<3/2. For k>=2,

    k integral_0^1 t(1-t)(k-t)^(-a-1)dt
       <=k/[6(k-1)^(a+1)] <=(1/3)(k-1)^(-a).

Therefore

    E_R <(9/n)[3/2+n^(1-a)/(3(1-a))]
        <9[1/2+100/147]n^(-a)<11n^(-a).                    (7)

This estimate uses the exponent a itself. Replacing it by a fixed lower endpoint is unnecessary.

## 4. Bound the three omitted tails

Applying the integral test to the exact cell upper bound gives

    Gamma_tail
      <=M^(-a)[1/6+a/(6M)+a/(6M^2)+a/(6(a+1)M)]
       <(1/5)M^(-a).

Using M>=10, n/M<=21/10 and a+1<=151/100 gives

    (a+1)Gamma_tail<n^(-a).                                (8)

Similarly,

    n Delta_tail
      <=(n/M)M^(-a)[a/(6M)+a/(6(a+1))]
      <=(441/100)[51/6000+51/900]n^(-a)
       <(1/3)n^(-a).                                      (9)

Finally, k>K implies k>=2. Setting j=k-1 and applying the integral test from j=K gives

    a Sigma_tail <=(a/6)sum_(j=K)^infinity j^(-a-1)
       <=K^(-a)(1+a/K)/6
       <(1051/4000)n^(-a)<(1/3)n^(-a).                     (10)

For (10), use K>=n/2, K>=10 and 2^a<3/2. Every singular integral in these estimates is integrable: on the last cell the deficit leaves a factor (1-t)^(-a), with a<1.

Combining (4), (6)--(10) yields the particularly useful one-sided result

    -(5/3)n^(-a)
      < n(V_n-Delta)-(a+1)Gamma-a Sigma
      <20n^(-a).                                          (11)

## 5. Continuous terms and the explicit constant 12

Set

    P_n=integral_0^1 x^(-a)(1-x/n)^(-a)dx,
    U_n=integral_0^1 x^a(1-x/n)^(-a)dx.

The exact normalization is

    H_n=C n^(1-a)-(2a-1)P_n/a-U_n/a+aV_n.                 (12)

For 0<=t<=1/20, Taylor's theorem gives

    0<=(1-t)^(-a)-1-at<a t^2,

because [(a+1)/2](20/19)^(a+2)<1. Thus

    P_n=1/(1-a)+a/[n(2-a)]+r_P,
    U_n=1/(a+1)+a/[n(a+2)]+r_U,

where 0<=r_P<a/[n^2(3-a)] and 0<=r_U<a/[n^2(a+3)]. Their weighted contribution in (12) has absolute value less than

    [(2a-1)/(3-a)+1/(a+3)]/n^2
      <=[2/249+2/7]/n^2<1/n^2.                            (13)

The constant terms in (12) give A exactly. The coefficient of 1/n is

    a(a+1)Gamma+a^2 Sigma-(2a-1)/(2-a)-1/(a+2)
      =a(a+1)Gamma+a^2 Sigma-2a(a+1)/(4-a^2)=B_2.

By (11), the remaining V contribution has absolute value less than 20a n^(-a-1). Since a<=51/100 and n^(-2)<=n^(-a-1), (13) gives

    |H_n-Cn^(1-a)-A-B_2/n|
       <(20*51/100+1)n^(-a-1)<12n^(-a-1),

which proves (T1) on its entire closed parameter interval.

## 6. An explicit corrected shrinking window

Here 0<delta<=1/100. The already independently reconstructed additive-window proof supplies

    X>79, Wb>49/80,
    H_n<0 for every integer 2<=n<=X-9,
    H_n>0 for every integer n>=X+1.                         (14)

Agent 80's exact moment identity is

    Gamma+[a(1-a)/(a+2)]Sigma=1/[2(2-a)].

It follows either from the finite cell identities in that manuscript, or by integrating the cell polynomial twice and summing; the finite boundary term is -N^(-a)/[2(a+2)], which vanishes. Substitution gives

    B_2=a^2(a^2+a+1)Sigma/(a+2)-a(a+1)/[2(a+2)].

Using Sigma>=1/[(1-a)(2-a)] shows

    B_2>=a(a^2+2a-1)/[2(1-a)(2-a)]>0.

For the other direction, drop the negative term in the original definition and use Gamma<2/5 and Sigma<15/8 from the additive-window proof:

    B_2<(51/100)(151/100)(2/5)+(51/100)^2(15/8)<4/5.

Therefore 0<X-Y=B_2/(Wb)<4/3.

Let g(t)=Ct^(b+1)-Wt as in that proof. Since Delta>=0,

    Wb<=2a/(1+a)<=102/151<7/10.

On t in [X-9,X+1], we have

    0<g''(t)=Wb(b+1)X^(-1)(t/X)^(-a)
       <(21/20)/(X-9)<6/(5X).

Taylor's theorem at X, where g(X)=0 and g'(X)=Wb, consequently gives

    |g(n)-Wb(n-X)|<243/(5X)    (X-9<=n<=X+1).             (15)

Write r_n for the remainder in (T1). On that band, n>=X-9>(70/79)X, so

    |nr_n|<12n^(-a)<(474/35)X^(-a).

Also X^(1-a)>6, because 1-a>3/7 and 79^3>6^7. Hence (15) is less than (81/10)X^(-a). It follows that

    |nH_n-Wb(n-Y)|
       <[81/10+474/35]X^(-a)<22X^(-a).                    (16)

Since 36*(49/80)>22, (16) gives the correct strict sign whenever |n-Y|>=36X^(-a) inside the band. Outside the band, (14) supplies the signs. The fact X-4/3<Y<X ensures the two regions overlap in the required directions. This proves (T2), and the exact floor/ceiling statement (T3) follows.

For orientation only, the broad coefficient estimates give X>(5/(56delta))^2. Thus rho<36/sqrt(X)<(2016/5)delta. At delta=10^(-6), rho<0.0004032. This radius is explicit; identifying the exact integer still requires certified coefficient evaluation or a direct certified sign test with (T1).

## Attribution and verification scope

The exact coefficient B_2 and the qualitative corrected threshold are from Agent 41's `sharp-onset.md`, blob `8782a728d3bf45a755034a8724af5a98717e476a`. Agent 80's `threshold-asymptotics-agent80.md`, blob `ee52e6978488a63ec18b4f7e7a8826d753c6f33c`, supplies its exact moment formulas and positivity. Agent 51's zeta-constant formulas are credited in those works. The present proof replaces their unspecified remainder and onset constants by the stated explicit uniform bounds; it does not claim their coefficients as new.

All scalar inequalities above are exact rational or integer comparisons, recorded in `first_correction_constants61.py`. The analytic proof is author-level and requires separate persistent nonauthor reviews. It is not an end-to-end Lean formalization and does not add another original question to the project count.
