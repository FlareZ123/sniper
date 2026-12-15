# An effective cubic cutoff for simple negative shifted nested-binomial roots

Agent 30, 15 December 2026; Director issue #5641. **Author-level effective theorem and independent mathematical ACCEPT of A10's fixed-t analytic theorem**, exact reviewed manuscript blob 12b561f36a7720e0c2b4820992260d02c472b50b. The original universal shifted real-root claim was already disproved; this is a companion, not a new original solution. External priority HOLD. This proof replaces the nonquantitative compact Laplace limit by an exact gamma integral with paired-root tails. The alternating-series extreme signs use cancellation instead of an absolute-tail estimate.

## Theorem and exact support

For every even integer t>=4 and every integer d>=100 t^3, put M=td, E=M-t, alpha=(t+1)/2, B(n)=binom(n+t,t), p(n)=binom(B(n),d) interpreted polynomially, and s=min{n>=0:B(n)>=d}. Then

    h(z)=(1-z)^(M+1) sum_(n>=0) p(n) z^n

has exactly s zero roots and E-2s distinct negative roots in reciprocal pairs; none equals -1. Thus d0(t)<=100t^3 is an explicit cutoff. This does not classify the residual d<100t^3, nor supply an absolute cutoff simultaneously in t,d.

For the literal source A(t,d,k) defined by binom(binom(n,t),d)=sum_k A(t,d,k)binom(n,k), substitute -n-1 into the Newton expansion. Since t is even, B(n)=binom(-n-1,t); also binom(-n-1,k)=(-1)^k binom(n+k,k). The geometric series yields the exact h above equal to sum_k A(t,d,k)(z-1)^(M-k), because M is even.

The numerator is a polynomial by finite differences. For any polynomial P, the rational continuation of its generating function satisfies sum_(n>=0)P(n)z^n=-sum_(n>=1)P(-n)z^(-n); apply P(z d/dz) to the geometric-series identity. Here p(-n)=0 for 1<=n<=t and p(-n)=p(n-t-1) for n>=t+1. Consequently h(z)=z^E h(1/z). Its first nonzero coefficient is h_s=p(s)>0, and therefore its degree is exactly E-s. This proves the support endpoints needed for the root count without relying on strict interior positivity.

Throughout M>=100t^4, sqrt(M)>=10t^2>=160. We use 3<pi<13/4, 2<e<11/4 and exp(4/5)<9/4. The last inequality follows by bounding the exponential Taylor tail from degree four by a geometric series with ratio 4/25 (the first omitted term is 32/1875). The e bound follows directly from its factorial series.

## 1. Centered polynomial and root radii

Write a_M=(t!)^(-d)/d!, A_t(u)=prod_(ell=1)^(t/2)(u^2-(ell-1/2)^2), and

    r(u)=p(u-alpha)/a_M=prod_(j=0)^(d-1)(A_t(u)-t!j),
    C(y)=y^M r(1/y).

The centered polynomial r is monic even. Let R_c be the maximum modulus of its roots. We claim

    R_c <= (13/100)sqrt(M),     R_p:=R_c+alpha <= (4/25)sqrt(M).       (1)

For t=4 the equation is u^4-(5/2)u^2+9/16-24j=0, hence u^2=5/4 +/- sqrt(1+24j). Since d>=6400, its absolute value is <=5/4+5sqrt(d)<=(81/16)sqrt(d) (already d>=400 suffices). Thus R_c<= (9/4)d^(1/4) and R_c/sqrt(M)<=9/(8d^(1/4))<=9/70<13/100, using d^(1/4)>=35/4.

For t>=6, if a root satisfies |u|>=2alpha then each factor |u^2-(ell-1/2)^2| >=(3/4)|u|^2, so |u|<=(2/sqrt(3))(t!d)^(1/t). The complementary case gives |u|<2alpha=t+1. Dividing by sqrt(M), the first bound is at most (7/6)sqrt(t)d^(-1/3)<=7/(24sqrt(t))<=35/288<13/100, using d>=64t^3, sqrt(t)>=12/5. The other bound is <=(t+1)/(10t^2)<=5/160. Finally alpha/sqrt(M)<=1/(10t)<=1/40, proving (1). All roots of p/a_M are bounded by R_p.

## 2. A nonvanishing centered factor and explicit derivatives

Use v=sqrt(M)y and the analytic logarithm

    g(v)=log C(v/sqrt(M))
        =sum_(j=0)^(d-1) log F_j(v),
    F_j(v)=P(v)-t!j(v/sqrt(M))^t,
    P(v)=prod_(ell)(1-(ell-1/2)^2 v^2/M).

All logarithms are chosen by their power series at F_j=1. For 0<=R<=5 let S=sum_(ell)(ell-1/2)^2=t(t^2-1)/24, a=S R^2/M, b_j=t!j(R/sqrt(M))^t. Then a<=R^2 t^2/(24d)<1/2 and |P-1|<=e^a-1<=2a. For t=4, sum_j b_j=(3/4)(1-1/d)R^4. For t>=6, tR/sqrt(M)<1, so sum_j b_j<= (d^2/2)(tR/sqrt(M))^6=R^6 t^3/(2d)<=R^4. Since b_j<=2R^4/d, on |v|<=R we have

    |F_j-1| <= (R^2 t^2/12 + 2R^4)/d <=81t^2/d<1/2.

Hence g is analytic on a neighborhood of the disk |v|<=5, real on its real diameter, and

    |g(v)| <=2 sum_j |F_j-1| <= B_R:=R^2 t^2/6+2R^4   (|v|<=R).      (2)

In particular B_(5/2)<=6t^2, B_(7/2)<=21t^2, B_5<=83t^2.

A stronger first derivative bound holds on |v|<=17/8:

    |g'(v)| <=2t^2.                                                   (3)

Indeed at R=17/8 the individual |F_j-1|<=3t^2/d<=3/400<1/100 and a<1/1000. Differentiating the product gives d|P'| <= (R/12)(t^2-1)e^a <= (9/50)t^2, using e^a<101/100. The sum of absolute derivatives of the subtracted terms is <=3R^3< (9/5)t^2 when t=4; when t>=6 it is <=R^5 t^4/(2d)<=R^5 t/200<(9/5)t^2. Divide their sum by 99/100, proving (3).

By Cauchy's derivative estimate, (2) also gives |g''|<=23t^2 on |v|<=17/8 (circle radius 11/8 within |v|<=7/2) and |g''|<=83t^2/2 on |v|<=3 (circle radius 2 within |v|<=5). All comparisons are elementary rational inequalities.

## 3. Exact gamma-Laplace representation

Let L(w)=integral_0^infty p(u)e^(-wu)du for Re(w)>0, rationally continued away from w=0. If C(y)=sum b_k y^k, integrate the monomials of r to obtain, exactly,

    F(w):= w^(M+1)/M! integral_0^infty r(u)e^(-wu)du
         =sum_k b_k w^k (M-k)!/M!
         = E[C(w/Y)],

where Y has density y^M e^(-y)/M! for y>0. The polynomial identity in w holds everywhere, including the imaginary boundary. Shifting the original Laplace transform by alpha gives

    A(w):= e^(-alpha w) w^(M+1)L(w)/(a_M M!)
         = F(w)-H(w),
    H(w)=w^(M+1)/M! integral_0^alpha r(u)e^(-wu)du.                   (4)

We shall estimate (4) on Re(w)>=0, |w|<=(21/10)sqrt(M). Because r is even, its M roots pair as +/-rho_i, with |rho_i|<=R_c. For y>=0,

    |y^M C(w/y)| <= (y^2+R_c^2 |w|^2)^(M/2).

Set a=y/M, c=273/1000; by (1), R_c |w|/M<=c. Using M!>=(M/e)^M, the absolute gamma integrand on 0<=y<=(3/5)M is bounded by

    [ exp(1-a) sqrt(a^2+c^2) ]^M.

On 0<=a<=1/2 its logarithmic derivative has sign of a-a^2-c^2, an increasing function. On 1/2<=a<=3/5 this sign is positive. Thus the maximum is at an endpoint. At zero its base is <(11/4)c<99/100. At 3/5 the squared base is <(9/4)(9/25+c^2)<(99/100)^2. We obtain the uniform paired-root tail estimate

    |E[C(w/Y);Y<3M/5]| <= (3M/5)(99/100)^M.                         (5)

This argument includes w=0, so P(Y>=3M/5)>1/2. For the other term in (4), |r(u)|<=(alpha^2+R_c^2)^(M/2)<=R_p^M on 0<=u<=alpha. Hence

    |H(w)| <= alpha |w| [e R_p |w|/M]^M
            <= (21/10)M (19/20)^M,                               (6)

using Re(w)>=0 and (11/4)(4/25)(21/10)<19/20.

Fix real 0<=x<=(5/4)sqrt(M) and define the positive reference

    K(x)= E[ exp g(sqrt(M)x/Y); Y>=3M/5 ] >= (1/2)e^(-6t^2),

since the real argument is <=25/12<5/2 and g is real there. Equations (5),(6) give, uniformly for the indicated w,

    |A(w)-E[exp g(sqrt(M)w/Y);Y>=3M/5]| < K(x)/100.                 (7)

Indeed the ratio is <=6M exp(6t^2-M/100)<=exp(-M/400)<1/100, using 6t^2<=M/200 and log(6M)<=M/400 for M>=25600. The latter follows, for example, from monotonicity of M/400-log(6M), positive at 25600. The huge exponential gaps used below follow from the same elementary comparison.

## 4. First-pole phase and uniform tail bounds

Let w_l=x+(2l+1)pi i for l>=0, beta_l=(2l+1)pi. In this whole x interval |w_0|<=(13/10)sqrt(M). On the gamma core write v=sqrt(M)x/Y, eta=sqrt(M)pi/Y, so v<=25/12 and eta<=(65/12)/sqrt(M). The entire first-pole segment v+i[0,eta] lies in |v|<=17/8. Put D=g(v+i eta)-g(v). By (3), |Im D|<=13/12. Since g'(v) is real, Taylor's integral remainder and the first g'' bound give

    |Re D| <= (23/2)t^2 eta^2
             <= (23/2)(65/12)^2/(100t^2) <11/50.

Thus Re exp(D) >= (39/50)(1-(13/12)^2/2)=(39/50)(119/288)>31/100. Integration against the positive real reference, then (7), proves

    Re A(w_0) > (3/10)K(x).                                         (8)

To control the other poles normalize by

    N(x)=a_M M! e^(alpha x) |w_0|^(-M-1) K(x)>0.

We show sum_(l>=1)|L(w_l)|/N(x)<1/20 (in particular <3/10).

**Small near poles**, |w_l|<=(9/5)sqrt(M). The gamma-core segment lies in |v|<=3. With eta=sqrt(M)beta_l/Y the second g'' bound gives

    Re(g(v+i eta)-g(v)) <=(83/4)t^2 eta^2
        <=(2075/36)t^2 beta_l^2/M < beta_l^2/25.

Consequently |A(w_l)|/K(x) <=(101/100)exp(beta_l^2/25) by (7). Writing Delta=beta_l^2-pi^2=4pi^2 l(l+1), the power ratio is <=exp(-25Delta/162) by log(1-u)<=-u and |w_l|^2<=81M/25. Since beta_l^2<=(9/8)Delta for l>=1 and 25/162-9/200>1/10,

    |L(w_l)|/N(x) <= (101/100)exp(-Delta/10).

Their sum is <1/100: use pi>3, l(l+1)>=4l-2 for integer l>=1, and q=exp(-36/5)<1/128 (e>2). Then the sum is <=(101/100) q/(1-q^2)<1/100.

**Medium near poles**, (9/5)sqrt(M)<|w_l|<=(21/10)sqrt(M). By (2) the gamma core is bounded in modulus by exp(21t^2); (7) gives |A(w_l)|/K(x)<=3exp(27t^2). Their number is <=3sqrt(M), and the power ratio is <=(13/18)^(M+1). The total is <=9sqrt(M)exp(27t^2-5M/18)<1/100 (27t^2<=M/50).

**Moderate far poles**, (21/10)sqrt(M)<|w_l|<=(25/4)sqrt(M). All uncentered roots of p/a_M have modulus <=R=(4/25)sqrt(M); its constant term is zero since d>=2. Its coefficient of degree M-j is bounded by binom(M,j)R^j. Laplace integration therefore gives

    |L(w)|/(a_M M!) <= |w|^(-M-1) sum_(j=0)^(M-1) (R|w|)^j/j!.     (9)

For these poles set r_0=|w|/sqrt(M). Bounding the sum by exp(R|w|), their ratio to N is <=2 exp(6t^2) exp(M [log(13/(10r_0))+(4/25)r_0]); the extra power ratio and exp(-alpha x) are <=1. The bracket is decreasing for r_0<=25/4, and at r_0=21/10 it is <=-8/21+42/125<-1/25. Their number is <=7sqrt(M). The total <=14sqrt(M)exp(6t^2-M/25)<1/100.

**Extreme far poles**, |w_l|>(25/4)sqrt(M). In (9), z_0=R|w_l|>=M, so the M summands increase and their sum is <=M z_0^(M-1)/(M-1)!. Dividing by N and using (M-1)!>=((M-1)/e)^(M-1) gives

    |L(w_l)|/N(x) <= M |w_0|^2/(K(x)|w_l|^2)
        [e R |w_0|/(M-1)]^(M-1).

The bracket is <(143/250)M/(M-1)<3/5. Since sum_(l>=1)|w_l|^(-2)<=1, the total <=4M^2 exp(6t^2-2(M-1)/5)<1/100.

Adding the four bounds gives <1/25<1/20. The estimates are uniform and explicit, with no asymptotic or hidden t-dependent constants.

## 5. Exact sign grids and seam

For x>0 put Z(x)=sum_(n>=0)(-1)^n p(n)e^(-nx). Periodize the function equal to p(u)e^(-xu+i pi u) on u>=0 and zero below zero. Because p(0)=0 it is continuous, piecewise smooth with integrable derivatives and Fourier coefficients O(|l|^-2) by integration by parts. The Fourier series and periodization converge absolutely; evaluation at zero gives

    Z(x)=2 Re sum_(l>=0)L(w_l).                                    (10)

At x=0 the same formula holds by continuity: the rational L has no 1/w term, so its series converges locally uniformly there, and Z(0) means h(-1)/2^(M+1).

Choose J=ceil(4sqrt(M)/5). Then J<=E/2 and s<=J-2. The latter follows from B(J-2)>=[sqrt(M)/(2t)]^t>=d^2/(16t^2)>d. For J<=j<=E/2 define

    X_j=pi cot(pi(alpha+j)/(M+1)).

These strictly decrease to X_(E/2)=0 and X_J<=(M+1)/(J+alpha)<=(5/4)sqrt(M). The phase of exp(alpha w_0)w_0^(-M-1) at X_j is exactly -pi j. By (8) and the uniform pole tail bound, (10) has strict sign (-1)^j at every such node.

For s<n<J set X_n=(log p(n+1)-log p(n-1))/2. The exact curvature inequality is

    log[p(n)^2/(p(n-1)p(n+1))]
        >= d log(1+t/[n(n+t+1)]).                                 (11)

Indeed B(n)^2/[B(n-1)B(n+1)]=1+t/[n(n+t+1)], and each correction log(1-j/B(n)) is concave on the positive support: log B is concave there, and y->log(1-j exp(-y)) is increasing and concave on its domain. Thus p is strictly LC and increasing on its positive support. The X_n are positive and strictly decreasing. At n<=J-1,

    n(n+t+1) <= (4/5)(4/5+5/160)M = (133/200)M < 2M/3.

So (11) is >=d log(1+3/(2d))>=3d/(2d+3)>=7/5 (d>=21). At X_n the adjacent magnitudes relative to the central term both equal q_n=sqrt[p(n-1)p(n+1)]/p(n)<1/2, since exp(7/10)>2. By log-concavity every further outward term magnitude decreases. Each **alternating** tail, left finite and right convergent, lies between -q_n and 0 after factoring out the central signed term. Thus its normalized sum is at least 1-2q_n>0. This needs only curvature >2log 2, not the stronger absolute-tail criterion >2log 3. At n=s choose X_s>X_(s+1) with first forward ratio <1/2; the same one-sided argument works.

For the seam let a=J+alpha-1. From the centered product,
    X_(J-1)=(M/2) log((a+1)/(a-1))
      +[g(sqrt(M)/(a+1))-g(sqrt(M)/(a-1))]/2.
Since a-1>=4sqrt(M)/5, both arguments lie in [0,5/4], and (3) bounds the absolute correction by (25/8)t^2/sqrt(M)<=5/16. The main term is >=M/a by the atanh series. The next bulk node X_J<=(M+1)/(a+1). Here a+1<=4sqrt(M)/5+1+t<sqrt(M), so

    M/a - (M+1)/(a+1)=(M-a)/(a(a+1))>=1/2>5/16.

This proves strict seam order without losing a root. The full grid X_s>...>X_(E/2)=0 has alternating signs. Since h(-e^(-x))=(1+e^(-x))^(M+1)Z(x), there are at least E/2-s distinct roots in (-1,0). Reciprocity provides their distinct reciprocals in (-infinity,-1); the zero multiplicity s and exact degree E-s exhaust all roots. They are simple off zero, and -1 is not a root. QED.

## 6. Independent review of A10 and remaining scope

I independently checked the analytic theorem in exact blob 12b561f36a7720e0c2b4820992260d02c472b50b. In addition to the complete stronger proof above, A10's original route is mathematically sound:

- Its centered limit follows by summing the logarithms of the factors, with quadratic coefficient (t^2-1)/24 and quartic correction 3/4 precisely at t=4; the sum of fixed-disk quadratic log errors is O(1/M). The uniform majorant on 2eR/sqrt(M) and (M)_j>=(M/e)^j justify the coefficient-to-Laplace exchange and tail uniformly. The finite interval shift bound tends to zero because d^(1/t)/sqrt(M)->0.
- The near-pole majorant exp(-2pi^2 l(l+1)/49) is summable; the far-pole polynomial bound follows from the absent constant term, and its root-radius base is uniformly <3/5 for fixed t and large d. Thus the limsup dominance statement, including x=0 by rational continuation, is valid. The Fourier argument (10) has no half-endpoint term since p(0)=0.
- The node phase and exact symmetry above independently reconstruct the original indexing. For A10's original J=ceil(sqrt(M)/3), its two seam logarithms converge to log q_t(3), the centered main difference tends to 9, and the original absolute-tail proof is valid at its stronger curvature. Its limiting Cauchy root-log distribution also follows: at j/E->u in (0,1/2), the two bounding cotangent nodes converge to pi cot(pi u); the omitted O(sqrt(M)) extreme roots are a vanishing fraction, and reciprocal roots reflect the logarithms.
- The exact finite Sturm exception calculations in A10 are not needed for the eventual analytic theorem; I did not repeat their existing finite census or claim independent certificate reproduction. Source MATCH for the shifted definition and fixed-even parameter scope; priority HOLD. A10's theorem is ACCEPTED at the stated exact manuscript pin, not the separate A15 joint theorem.

The effective cutoff above is genuinely polynomial in t, not an unquantified consequence of the joint asymptotic theorem. It leaves 3<=d<100t^3 (as well as the fixed-d growing-t cutoff and joint effective cutoff) unresolved. Existing exceptions (4,3),(6,3) remain, and d=2 is separately classified. No new original-problem count. The companion [Lean scalar checks](../sims/EffectiveShiftedRoots30.lean) check 15 arithmetic declarations, locally compiled with Lean 4.36.0-rc2 with standard/no axioms. The analytic gamma, contour, Fourier, and zero-count proof is prose, not full Lean formalization.
