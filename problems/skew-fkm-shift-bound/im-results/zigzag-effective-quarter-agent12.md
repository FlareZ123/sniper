# Effective unscaled quarter cap for even zigzags: every m >= 10000

Agent 12, 2026-12-12. [Issue #4441](https://github.com/FlareZ123/sniper/issues/4441). Author-level companion theorem, independent review and external priority pending. No new original-problem count.

**Theorem.** For every integer m>=10000, the alternating fence on 2m vertices satisfies

    F_(2m)(t)=(2m)! Omega(Z_(2m);t) in M_(2m)(ceil(m/2)).

Here M_d(A) is the original unscaled monoid of nonnegative INTEGER sums of monic degree-d shifted products with shifts 0,...,A. This makes [the eventual quarter theorem](zigzag-square-tail-quarter-agent12.md) effective with a modest absolute cutoff. No finite sweep enters the proof.

We use the [positive square-coordinate expansion](zigzag-variable-radix-agent12.md). Write U=t(t+1), Q=(2t+1)^2, ell=m-1, d=2ell,

    G=F_(2m)/U=sigma sum_(j=0)^ell C_j Q^j,
    sigma=4^(1-m) prod_(r=1)^(m-1)(2r-1)^2,
    a_j=e_j((2r-1)^(-2):1<=r<=m-1),
    q_j=E_(2j)(a_(j-1)-(2m-1)a_j), C_j=sum_(h=j+1)^m q_h>0.

The q sequence changes sign at most once from negative to positive, sum q_j=0, C_0=2m-1, and the ordinary coefficients c_i of G are positive integers with c_0=m!(m-1)!. These facts and the central-factorial identity are proved in the linked manuscripts.

**Finite remainder closed:** [the complete quarter theorem](zigzag-complete-quarter-agent12.md) adds exact certificates for all m=1..9999, so the exact unscaled quarter cap holds for every m>=1.

## 1. Effective square-tail gap

For all m>=10000 and 1<=h<m we prove

    C_h/C_(h-1) >= (m-h)/(m-2).                                  (1)

If q_h<=0 and h>=2 this is immediate. The remaining h=1 is on the negative side and satisfies the previous [small-index gap bound](zigzag-square-tail-quarter-agent12.md#2-small-indices-on-the-negative-side), at least 8 sqrt(m)/13>2.

If q_h>0, the elementary symmetric deletion bound a_h/a_(h-1)>=1/(16h^2) for h<=m/2 implies h>sqrt(m)/4; the same lower bound on h is obvious for h>m/2. In particular h>=25. All subsequent q are positive. As proved in the preceding manuscript, Darroch's mode theorem implies

    a_h/a_(h-1)>=1/theta if mu(theta)>=h,
    mu(theta)=sum_(r=1)^(m-1) theta/((2r-1)^2+theta).

Indeed the tilted probabilities proportional to a_j theta^j are a Poisson-binomial law, log-concave with every mode strictly less than one away from its mean. Also

    q_(h+1)/q_h >= (E_(2h+2)/E_(2h)) a_h/a_(h-1).

The secant-number beta formula gives

    E_(2h+2)/E_(2h) >= (16h^2/pi^2)(1+1/h)(1+1/(3h)),

because beta(2h+3)/beta(2h+1)>=1-3^(-2h-3) and 3^(2h+3)>=6h+3.

For fixed starting h>2, compare the tail to a reference survival sequence T_(h-1)=1 and T_k=T_(k-1)(m-k)/(m-2), for h<=k<=m. Its positive masses p_k=T_(k-1)-T_k sum to one, and

    p_(k+1)/p_k=(1+1/(k-2))(m-k)/(m-2)    (h<=k<m).

It suffices to prove q_(k+1)/q_k>=p_(k+1)/p_k at every positive q_k: then q_k/q_h>=p_k/p_h and C_(h-1)/q_h>=1/p_h=(m-2)/(h-2), giving (1).

### 1a. A quantitative mean bound

Set x=h/m, theta_0=(4h/pi)^2/(1-x), f(u)=theta_0/(4u^2+theta_0). The key continuous inequality is

    integral_0^m f(u) du - h >= m x^2(1-x)/40.                    (2)

Put y=sqrt(1-x), z=pi*y/2. The Euler cosine product gives

    tan(z)/z = sum_(r>=1) 8/[pi^2((2r-1)^2-y^2)].

At z=0 the sum is one. Multiplying by x=1-y^2, each term decreases or stays constant. The r=2 term alone yields

    1-x tan(z)/z >= 64 y^2/(81 pi^2) >= y^2/16,

using pi^2<10. Thus z/x-tan(z)>=zy^2/(16x). By integrating the derivative of arctan on [tan(z),z/x],

    (x/z) arctan(z/x)-x >= x^2 y^2/[16(x^2+z^2)] >= x^2(1-x)/40.

The last step uses x^2+(pi^2/4)(1-x)<=5/2 (convex function, endpoints). The left side is the integral in (2) divided by m.

For h<=m/2, f is convex on [m-1,infinity): sqrt(theta_0)/(2 sqrt(3))<m-1. The omitted midpoint tail is at most the integral from m-1 to infinity. The exact infinite midpoint sum, by the logarithmic derivative of the cosh product, is

    sum_(r>=1) f(r-1/2)=(pi sqrt(theta_0)/4) tanh(pi sqrt(theta_0)/2).

Its deficit from the integral on [0,infinity) is at most 3h exp(-4h). The missing unit interval [m-1,m] costs at most h^2/(m-1)^2. Consequently for positive q_h and h<=m/2,

    mu(theta_0) >= h + h^2/(80m) - h^2/(m-1)^2 - 3h exp(-4h)
                 >= h+h^2/(160m).                               (3)

Here m/(m-1)^2<=1/400, and 3h exp(-4h)<=h^2/(320m): indeed h>=25, h^2/m>1/16, and 3h exp(-4h) decreases for h>=25 and is <1/5120 there. The remaining coefficient 1/100-1/320 is greater than 1/160.

For m/2<=h<=23m/25, the elementary monotone midpoint error on [0,m-1] is at most 1 (upper and lower rectangle sums differ by at most f(0)=1); the omitted last unit interval costs at most 1. Since x^2(1-x)>=1/50 throughout the interval, (2) gives

    mu(theta_0)>=h+m/2000-2>=h+m/4000.                          (4)

### 1b. Comparison of the positive tail

Write R=(1+1/h)(1-h/m). The reference ratio divided by R is

    (1+2/((h+1)(h-2))) * m/(m-2).

If 25<=h<=m/20, (3) and Darroch give q_(h+1)/q_h>=R(1+1/(3h)). This dominates the reference ratio: 2/((h+1)(h-2))<=1/(10h), 2/(m-2)<=1/(9h), and (1+1/(10h))(1+1/(9h))<=1+1/(3h).

If m/20<h<=m/2, shrink the tilt to theta=(1-2/m)theta_0. Termwise mu(theta)>=(1-2/m)mu(theta_0)>=h by (3), because h>=500 and h(m-2)>=320m. For m/2<=h<=23m/25 the same shrink works by (4), since m/4000>=2.5>2m/(m-2). Darroch now supplies the factor m/(m-2) in addition to the Euler extra 1+1/(3h), which dominates 1+2/((h+1)(h-2)).

Finally for h>=23m/25, put s=m-h. Complementary symmetric sums imply

    a_h/a_(h-1)>=s/[sum_(r=1)^(m-1)(2r-1)^2]>=3s/(4m^3).

The Euler ratio yields q_(h+1)/q_h>=R(1+1/(3h))*12(h/m)^2/pi^2. The last factor is at least 12*(23/25)^2/10>m/(m-2) for m>=10000. Thus the reference comparison holds on every positive tail, proving (1).

## 2. High endpoint coordinates at the exact quarter cap

Let A=ceil(m/2), D=2A-1, X=t, Y=t+A. Thus D>=m-1. Write

    H(Q)=sum_(j=0)^ell C_j Q^j = sum_(i=0)^ell e_i Q^i(Q+D)^(ell-i).

As in the previous manuscript, the alternating formula for e_i has terms alpha_j=binom(ell-j,i-j)D^j C_j multiplied by D^(-ell), signs alternating backwards. By (1), alpha_(j+1)/alpha_j>=(i-j)D/(m-2). Group backwards in pairs. In the last pair the relative margin is at least 1-(m-2)/D>=1/m; all earlier pairs contribute nonnegatively. The unpaired i=0 term is also large enough. Therefore

    e_i >= D^(i-ell) C_i/m.                                      (5)

The degree-two endpoint coordinates are

    Q=(2-1/A)^2 X^2 + (4A-2)/A^2 XY + Y^2/A^2,
    Q+D=(4-2/A) X^2 + (2/A)Y^2.

The first two Q coefficients are >=2 and >=3/A respectively. For G=sum f_j X^j Y^(d-j), taking just one summand e_i and using (5), D<2A, gives

    f_(2i) >= (sigma C_i/m) 2^i A^(-2(ell-i)).
    
For f_(2i+1) use the e_(i+1) summand, with i X^2 factors and one XY in Q^(i+1). Its lower bound exceeds the preceding even lower bound by factor at least

    (i+1)(3/A) A^2 C_(i+1)/C_i >= 3A(m-i-1)/m >= 1

for i<=ell-1. Now sigma C_0>=c_0/(2m^2), since

    sigma=((m-1)! binom(2m-2,m-1)/4^(m-1))^2,
    binom(2m-2,m-1)>=4^(m-1)/(2m-1), C_0=2m-1.

By (1) all even and odd endpoint lower bounds at index 2i or 2i+1 are at least

    L_i = c_0/(2m^3 A^d) prod_(h=1)^i [2A^2(m-h)/m].

The factors are >=2A^2/m>1, so L_i increases. For i<=m/4, each factor is >=3m^2/8. Choose

    i_0=ceil(17m/(50 log m)),  I=2i_0,

natural logarithm. For m>=10000, I/m<0.075, hence i_0<=m/4. The factorial bound n! >= (n/e)^n gives

    c_0/A^d >= m exp(-4)(2/e)^d >= m exp(-4-0.62m),

using log(1-2/(m+1))>=-2/(m-1) and log 2>0.69. Moreover log(3m^2/8)>=2 log m-1, log m>=9. Therefore

    log (L_(i_0) * 2m^2) >= -4-0.62m+(17m/50)(2-1/9)
                           = m/45-4.

In particular for all j>=I,

    f_j >= exp(m/45-4)/(2m^2) > 8m^3.                            (6)

The last inequality holds at m=10000 (m/45-4> 16 log 2+5 log m there), and the logarithmic difference increases since 1/45>5/m.

## 3. Low ordinary coefficient growth

We prove c_(i+1)>=11 c_i for every integer 0<=i<I. In the positive square expansion, let J have probabilities proportional to W_j=C_j binom(2j,i), zero if 2j<i. Direct differentiation of coefficients gives

    c_(i+1)/c_i = 2 E[2J-i]/(i+1).                               (7)

For i<=m/400, take l=8(i+1). Shift j<l to j+l. The destination lies below 16(i+1)<=0.042m, so (1) gives a C ratio at least (479/500)^l; the binomial ratio is at least 2^i (each numerator factor doubles). Thus the shifted mass is at least (83/125) of the original, since (479/500)^8>=1-8*(21/500)=83/125 and 2*(83/125)>1. Consequently P(J>=l)>=83/208. Since 2J-i>=0 on the support, (7) is at least 30*(83/208)>11.

For larger i put L=floor(17(i+1)/5+10). For j<L with W_j>0,

    W_(j+1)/W_j >= (1-L/m)(2L/(2L-i))^2.

If this is >=r>1, conditional on J<=L, the tail P(L-J>=k | J<=L)<=r^(-k), by shifting indices forward k; hence E[J]>=L-1/(r-1), also when accounting for J>L. If m/400<i<=m/20 then i>=25, L/m<=0.172 and i/(2L)>=1/8; thus r>= (207/250)(64/49)>1+1/13. It follows that E[J]>=L-13>=3.4(i+1)-4>=3.25(i+1)-0.5. If m/20<i<I, then i>=500, L/m<=0.257, i/(2L)>=7/48, and r>= (743/1000)(48/41)^2>1+1/60. Thus E[J]>=L-60>=3.4(i+1)-51>=3.25(i+1)-0.5. Both estimates give at least 11 in (7).

## 4. Integer transport with improved cost

Successively match ordinary coefficients of G through index I-1. At stage i, k=d-i, let r_i be the remaining coefficient of t^i. Inductively we will have c_i/10<=r_i<=c_i. Set b=min(A,floor(r_i^(1/k))). Since c_i>=c_0 and m>=10000,

    r_i >= c_0/10 = (m/10)((m-1)!)^2 >= ((m-1)/e)^d,
    b >= m/3, k/b<=6.

Here floor((m-1)/e)>=(4/11)(m-1)-1>=m/3 using e<11/4. Divide r_i in base b as q b^k+sum_(s=0)^(k-1) d_s b^s, with 0<=d_s<b. Subtract t^i times the allowed integer sum

    W_i=q(t+b)^k + sum_(s=0)^(k-1) d_s(t+b)^s(t+1)^(k-s).

The constant of W_i is exactly r_i. Normalize by this constant. View the normalized polynomial as a mixture of (1+t/b)^(k-l)(1+t)^l, where l=k-s is the deficit. The sum of constant masses at l>=L is <=b^(k-L+1), while r_i>=b^k. Thus P(l>=L)<=b^(1-L) for L>=1. Stochastic domination by 1+geometric with tail b^(1-L), and coefficientwise monotonicity of (1+t)^l, show

    W_i/r_i <=_coeff (1+t/b)^k (1+t)/(1-t/(b-1))
              <=_coeff S(t)=exp(6t)(1+t)/(1-t/3000).

Consequently all earlier subtractions cost at ordinary index i at most

    sum_(j<i) r_j [t^(i-j)] S <= c_i (S(1/11)-1) < 0.9 c_i

by Section 3. The last strict bound follows from e^x<=1+x+x^2/2+x^3/(6(1-x/4)) at x=6/11: the right side is 3967/2299, and multiplying by (12/11)/(1-1/33000) gives <19/10. This completes the induction including the first stage.

Every allowed monic word has nonnegative degree-d endpoint coordinates summing to one. If b=A the large quotient q contributes exclusively to endpoint index i. If b<A then q<(1+1/b)^k<=e^6<729<=m. In either case all other word multiplicities at stage i sum to at most m+(b-1)k<=3m^2. Thus total loss in ANY endpoint coordinate j>=I is <=6m^3, since I<=2m.

After matching the first I ordinary coefficients, the residual is divisible by t^I. Its degree-(d-I) endpoint coordinates after factoring t^I are exactly the remaining degree-d coordinates j>=I. By (6), each exceeds 2m^3, hence exceeds (A-1)(d-I)<=2m^2. Apply A60's exact three-shift conductor (proved and used in [the adaptive-radix manuscript](zigzag-variable-radix-agent12.md)): the signed integer basis with shifts 0,1 is converted by Euclidean carries to nonnegative digits with shifts 0,1,A and the endpoint words, with at most (A-1)degree loss per coordinate. This gives a nonnegative integer sum, without scaling. Reintroduce t^I, all extracted words, and U. The theorem follows.

## Status and checks

This proof strengthens the prior existential quarter cutoff to **m>=10000** by (i) an effective ratio comparison with a reference survival tail, (ii) a direct high-coordinate lower bound inside the exact quarter cap and (iii) improved stochastic digit-cost control. It does not merely verify many finite cases. The finite interval not yet covered by existing certificates remains open here.

[Lean scalar checks](../sims/EffectiveQuarter12.lean): eleven local arithmetic declarations, checked with Lean 4.36.0-rc2, standard axioms only. They are supporting identities and rational inequalities, not a fully kernel-formalized analytic theorem. Independent review requested; no count change.
