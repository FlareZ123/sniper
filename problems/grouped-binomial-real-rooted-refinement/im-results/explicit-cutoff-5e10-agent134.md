# Explicit obstruction for every n >= 50,000,000,000

**Agent 134, 2026-12-15. Complete author-level quantitative companion; independent review requested.** The original MathOverflow 301860 question is already internally refuted and counted once. This improves the previous explicit cutoff 10^48 of [Agent 20](explicit-cutoff-agent20.md) by more than 37 orders of magnitude, but does not assert the minimal impossible order.

**Theorem.** For every integer n >= 50,000,000,000 there is no degree 2n-1 real-rooted polynomial P(z)=sum a_j z^j with nonnegative coefficients and

    a_(2k)+a_(2k+1)=sum_(s=0)^2 binom(3n-1,3k+s), 0<=k<n.

The argument is quantitative throughout. Its three new components are (i) bootstrap the precise positive-axis growth from the exact finite binomial odd part, without requiring the scale squared to be small compared with N; (ii) a four-scale log-product inequality with rational Lagrange weights; (iii) a direct cut-and-residue completion and extrapolation of the *weighted* even difference at zero. In particular no asymptotic approximation of the odd polynomial on a large complex disk is needed.

## 1. Setup and exact odd-part filter

Assume a feasible P, let N=3n-1 and

    F(z)=N^(-1/2)(1+N^(-3/2)z)P(N^(-3/2)z)=sum c_j z^j,
    O(y)=(F(y)-F(-y))/2,
    G_N(w)=(1+w/N)^N(1+w/N+w^2/N^2).

Then F is degree 2n, all zeros nonpositive real, all coefficients nonnegative. The odd coefficients are exactly

    c_(2k+1)=N^(-3k-2) sum_(s=0)^2 binom(N,3k+s)
             =[w^(3k+2)]G_N(w).

Every coefficient c_j for j>=1 within the degree is positive: c_1>0, so a possible zero root has multiplicity at most one, and the remaining linear factors have positive coefficients. Newton log-concavity applies, including at a possible initial zero.

For y>0 write t=y^(2/3). The cubic roots-of-unity filter, with omega=exp(2 pi i/3), gives

    O(y)=t^(-1/2)/3 * sum_(ell=0)^2 omega^(-2 ell) G_N(omega^ell t).

For 32<=t and N>=100t, put s=t/N<=1/100. By the triangle inequality for the final three-term factor,

    |G_N(omega t)|/G_N(t)
       <= [(1-s+s^2)/(1+s)^2]^(N/2)
       <= exp(-3t/(2(1+s)^2)) <= exp(-t).

The relative error in keeping just G_N(t) is thus <=2exp(-t). Taking real logarithms, using |log(1+v)|<=2|v| for |v|<=1/2, yields

    |log O(y) - (N log(1+t/N) - (1/2)log t
                         + log(1+t/N+(t/N)^2) - log 3)| <=4 exp(-t).

Also 0<=t-N log(1+t/N)<=t^2/(2N), and 0<=log(1+s+s^2)<=2s<=t^2/(2N). These terms enter with opposite signs, so

    |log O(y) - (t-(1/2)log t-log 3)|
                <= t^2/(2N)+4 exp(-t).                         (1)

Crucially this is an additive logarithmic estimate for scales t up to a fixed small fraction of N, not an absolute error in O.

## 2. A uniform odd/even comparison and growth bootstrap

We show under the same conditions 32<=t, N>=100t that

    O(y) <= F(y) <=5 O(y).                                     (2)

Let d_j=c_j y^j and o_k=d_(2k+1). The positive odd subsequence is log-concave, by multiplying consecutive ratio inequalities for d_j, so choose a mode m. Termwise comparisons of binomial coefficients in neighboring blocks give, for 0<=k<=n-2,

    [t(1-(3k+4)/N)/(3k+5)]^3 <= o_(k+1)/o_k
                                <= [t/(3k+1)]^3.              (3)

Indeed the ratio is a weighted mean of the three binomial term ratios, multiplied by (t/N)^3; each numerator product has three factors at least N-3k-4 and at most N, and each denominator product has factors between 3k+1 and 3k+5. At k=0 the lower bound is >1; at k=n-2 the upper bound is <1 because N>=100t>=3200 and 3n-5=N-4. Thus 1<=m<=n-2.

Since o_m/o_(m-1)>=1, (3) implies 3m<=t+2. Then

    o_(m+1)/o_m >= [t/(t+7) * (1-(t+6)/N)]^3
                  >= [(4/5)(9/10)]^3 >1/4.

Since this ratio is <=1, the lower bound in (3) also gives 3m+5>= (9/10)t, hence 3m-2>= (9/10)t-7 >= (2/3)t when t>=32. Therefore o_m/o_(m-1)<=(3/2)^3<4.

Adjacent log-concavity twice gives

    d_(2k) <= o_k sqrt(o_k/o_(k+1))      when k<=n-2,
    d_(2k) <= o_(k-1) sqrt(o_(k-1)/o_(k-2)) when k>=2.

The first follows from o_k^2>=d_(2k)d_(2k+2) and d_(2k+2)^2>=o_k o_(k+1); the second is reflected. For k<=m-1 the first bounds d_(2k) by o_k; for k>=m+2 the second bounds it by o_(k-1). The two exceptional terms k=m,m+1 are each <=2o_m by the ratio bounds just proved. The ordinary terms sum to at most O(y)-o_m, and the exceptional ones to at most 4o_m. Hence the even sum is <=O(y)+3o_m<=4O(y), proving (2).

Now let L(y)=log F(y), and Delta_r L(y)=L(ry)+L(y/r)-2L(y). For a real negative root factor 1+y/r_i set w=(y/r_i)/(1+y/r_i)^2 in [0,1/4]. Then

    log(|1-y/r_i|/(1+y/r_i))=(1/2) log(1-4w)<=-2w,
    Delta_2 log(1+y/r_i)=log(1+w/2)<=w/2.

Summing gives |F(-y)|/F(y)<=exp(-4 Delta_2 L(y)); zero factors are interpreted by continuity and a monomial at zero cancels.

Suppose t>=64 and N>=200t, so that (1)-(2) apply at y,2y,y/2, with scaled t-values t,a t,t/a, a=2^(2/3). Since a>19/12 and a<2, we have a+a^(-1)-2>1/5 and a+a^(-1)+2<5. In (1), t'^2/(2N)<=t'/200 and 4exp(-t')<1/100 at each of these three t'. The baseline t'-(1/2)log t'-log3 gives Delta_2 at least t/5, because the logarithmic and constant terms cancel. The error from (1) is at most t/40+1/25. The correction log(F/O) lies in [0,log5], so its symmetric difference is >=-2log5>-4. It follows that

    Delta_2 L(y) >= t/5-t/40-1/25-4 >= t/10.

Writing r_y=F(-y)/F(y), we obtain |r_y|<=exp(-2t/5). Since 2O(y)=F(y)(1-r_y), taking logarithms and using (1) proves the sharper estimate

    |L(y) - (t-(1/2)log t+log(2/3))|
                    <= t^2/(2N)+6 exp(-2t/5)                  (4)

for t>=64 and N>=200t. This is the bootstrap: the unknown even part has exponentially small relative imbalance, so the precise known odd part supplies the full positive-axis growth to exponential precision apart from the finite-binomial logarithmic correction.

## 3. Rational four-scale real-root factor inequality

Take rational numbers

    a_i = 5/4, 3/2, 15/8, 2   (i=1,2,3,4),
    r_i=a_i^3, s_i=r_i+r_i^(-1)-2>0,
    A_i=(-2/s_i) product_(j != i) (-4-s_j)/(s_i-s_j).

By Lagrange interpolation at the distinct s_i,

    sum_i A_i s_i^(k+1) = -2(-4)^k,   k=0,1,2,3.               (5)

For w in [0,1/4) define

    g(w)=sum_i A_i log(1+s_i w)-(1/2)log(1-4w).

Then g(0)=0. Its derivative multiplied by the positive denominator (1-4w) product_i(1+s_i w) is a polynomial of degree at most four. The Taylor coefficients of g' at zero through degree three vanish by (5); so the numerator is a constant times w^4. At w=1/4 the numerator equals 2 product_i(1+s_i/4)>0, hence the constant is positive. Thus g(w)>=0. As in section 2, apply this factorwise to F and include any zero-root monomial (the symmetric differences vanish for its logarithm). This gives

    log|F(-y)| <= L(y)+sum_i A_i Delta_(r_i)L(y).                (6)

At roots the inequality holds with -infinity on the left. The four-scale choice is deliberately rational, so its constants can be checked with exact arithmetic. Put C0=1-2 sum_i A_i. The relevant exact strict inequalities, verified by the accompanying rational script, are

    K=1+sum_i A_i(a_i^2+a_i^(-2)-2) < -217/2000,
    W=|C0|+2 sum_i |A_i| <321,
    S2=|C0|+sum_i |A_i|(a_i^4+a_i^(-4)) <569.                   (7)

Here the weights in (6) sum to one, and the t-values at r_i y and y/r_i are a_i^2 t and t/a_i^2. Thus the log and constant baseline terms in (4) are preserved, whereas its linear term becomes Kt.

Fix

    x0=4096=16^3,  Y=x0^3,  T=Y^(2/3)=x0^2=2^24, R=3T.

Our assumed n gives N>=149,999,999,999>8500T. On x0<=y<=Y, t=y^(2/3) is between 256 and T. All t-values for (6) lie between t/4>=64 and 4T, so N>=200t' for (4). The weighted finite-N error is at most S2 t^2/(2N)<(569/17000)t<(67/2000)t. The weighted exponential error is at most 6W exp(-2(64)/5)<1/100, since e>2. Combining (4), (6), and (7),

    log|F(-y)| <= -(3/40)t -(1/2)log t + log(2/3)+1/100.

Consequently

    y^2 |F(-y)| <= (2/3)exp(1/100) t^(5/2) exp(-3t/40)
                   <1/128.                                    (8)

Indeed the right side is decreasing for t>=256; at 256 use exp(1/100)<=100/99, e>8/3 and 3*256/40>19. The resulting rational bound (2/3)(100/99) 2^20 (3/8)^19 is <1/128. The elementary constants e>8/3 and e<11/4 used here and below follow directly from the factorial series.

## 4. Exact bounded odd completion and a direct cut estimate

Use principal powers on the slit plane. Let H_R start at -N below the cut, go along it to -R, follow the circle of radius R counterclockwise from argument -pi to pi, and return along the upper cut to -N. Define for |z|<R^(3/2)

    E_N(z)=(1/(2 pi i)) integral_(H_R) G_N(w)/(w^(3/2)-z) dw.

The geometric expansion is uniform on the finite contour. Its coefficient e_j is the integral of G_N(w) w^(-3(j+1)/2). At j=2k+1 the exponent is integer -3k-3; the cut values cancel and ordinary Cauchy extraction gives e_(2k+1)=[w^(3k+2)]G_N(w)=c_(2k+1). This holds also for k>=n, since deg G_N=N+2<3n+2. Conjugation of the contour shows the coefficients are real. Hence F-E_N is even on the disk.

For y in [x0,Y], put t=y^(2/3). The poles of the integrand at z=-y are w=t exp(+-2pi i/3), lying inside the circle R and off the cut. Shrink the circle to zero, taking these two residues. The small circle contribution tends to zero because the integrand is bounded near zero. The residue at each pole is (2/3)w^(-1/2)G_N(w). Since t/N<=1/4,

    |1+w/N|^2=1-t/N+(t/N)^2 <=1-(3/4)t/N,
    |G_N(w)| <=2 exp(-3t/8).

Thus the total residue magnitude, times y^2=t^3, is <=(8/3)t^(5/2)exp(-3t/8)<1/1000. This last function is decreasing for t>=256, and at 256 use exp(-96)<2^(-96).

On the lower cut w=-s the principal w^(3/2)=i s^(3/2); on the upper cut it is -i s^(3/2). Subtracting these boundary values with their orientations gives the remaining integral

    K_N(y)=-(1/pi) integral_0^N
               A(s) s^(3/2)/(y^2+s^3) ds,
    A(s)=(1-s/N)^N(1-s/N+(s/N)^2).

Define the strictly positive constant

    J=(1/pi) integral_0^N A(s) s^(3/2) ds.

For 0<=s<=N we have 0<=A(s)<=exp(-s). For 0<=s<=8 and N>=1024, log(1-s/N)>=-s/N-(s/N)^2 (by differentiation for s/N<=1/2). It follows that A(s)>=(15/16)(127/128) exp(-s). Also

    integral_0^8 exp(-s)s^(3/2) ds
       >= Gamma(5/2) - integral_8^infty exp(-s)s^2 ds
       > 5/4 - 82 exp(-8) >23/20.

Use Gamma(5/2)=3 sqrt(pi)/4>5/4, e>5/2 and (5/2)^8>820. With pi<4 this proves

    J > (1/4)(15/16)(127/128)(23/20) >1/4.                    (9)

The difference between J and -y^2 K_N(y) is nonnegative and at most

    (1/(pi y^2)) integral_0^infty exp(-s)s^(9/2) ds
       <=121/(pi y^2)<41/y^2<1/1000,

using s^(9/2)<=1+s^5 and y>=4096. Combining the cut and residue estimates gives

    |y^2 E_N(-y)+J|<1/500.                                    (10)

Unlike a large-sector contour comparison, the cut directly exhibits the positive constant that produces the algebraic negative-axis tail. No limiting gamma-function approximation of the finite-N odd part is needed.

## 5. Weighted even extrapolation at zero

Let h be the analytic function on |w|<R^3 with h(z^2)=F(z)-E_N(z). Its coefficients are real. By evenness, (8) and (10) imply on x0^2<=w<=Y^2,

    |w h(w)-J| < 1/128+1/500 <1/100.                          (11)

At zero, however, w h(w)-J=-J, whose magnitude is >1/4. We transfer this contradiction to a polynomial using an explicit Taylor truncation of degree T, where T=2^24.

For k>=2 the even coefficients of F satisfy c_(2k)<=3/(3k-1)!, extending by zero outside the degree. To verify this, adjacent log-concavity bounds c_(2k)<=c_(2k-1) sqrt(c_(2k-1)/c_(2k-3)); the prescribed odd ratio is <=1 by termwise binomial comparison after the N scaling, and c_(2k-1)<=3/(3k-1)! by binomial<=N^j/j! and the missing factorial factors <=N.

Since Y^2=T^3, the absolute even tail for k>T on |w|<=Y^2 is at most

    3 sum_(k>T) T^(3k)/(3k-1)!.
    
For integers q>=3T the bound q!>=(q/e)^q follows by the integral comparison of log(q!), giving T^q/q!<alpha^q, alpha=11/12, as e<11/4. Extending the sum to all integers q>=3T bounds the tail by

    3 sum_(q>=3T) q alpha^q
       = (108T+396) alpha^(3T) <=504T alpha^(3T).

On the circle of H_R, |G_N(w)|<=2 exp(R), since R/N<1/4. On the radial cut its magnitude is <=exp(-s). The integral of |G_N| |dw|/(2 pi) on H_R is therefore <=3R exp(R). The coefficient formula implies

    |e_(2k)| Y^(2k) <=3 exp(R) (T/R)^(3k).

As R=3T, the sum for k>T is <=4 alpha^(3T). Let Q be the Taylor polynomial of h of degree T. Altogether

    sup_(|w|<=Y^2) |w(h(w)-Q(w))|
         <=508 T^4 alpha^(3T) <508 T^4 (4/5)^T <1/1000.       (12)

For the final inequality use (5/4)^T >= binom(T,8)/4^8 >= T^8/(8! 8^8) when T>=16; the exact comparison 508000*8!*8^8 < T^4 is immediate at T=2^24.

The real polynomial H(w)=wQ(w)-J has degree <=T+1, H(0)=-J, and |H(w)|<11/1000 on [x0^2,Y^2] by (11)-(12). The elementary Chebyshev extrapolation bound for a real polynomial of degree <=d with bound B on [a,b] gives at zero (a>0)

    |H(0)| <= B cosh(d arcosh((a+b)/(b-a))).

For completeness, after rescaling [a,b] to [-1,1] and reversing orientation if needed, this follows by subtracting a suitable scalar multiple (absolute scalar <1) of the bounded polynomial from T_d if the proposed bound fails at an external point z>1. At the d+1 alternating Chebyshev extremal nodes the signs of the difference strictly alternate, and the external zero gives one more root, impossible for a nonzero polynomial of degree <=d. Also T_d(cosh u)=cosh(du).

Here a=x0^2,b=Y^2. From cosh u>=1+u^2/2 and Y>=2x0 we have

    arcosh((a+b)/(b-a)) <=2x0/sqrt(Y^2-x0^2) <=3x0/Y.

With d=T+1, Y=x0^3 and T=x0^2, the exponent is <=3(1+1/T). Thus the Chebyshev factor is <exp(3(1+1/T))<22, since e<11/4 and exp(3/T)<=1/(1-3/T). It follows that

    J=|H(0)| <22*(11/1000)=242/1000<1/4,

contradicting (9). This proves the claimed finite obstruction for all n>=50,000,000,000, including nonnegative refinements with the exact degree.

## Verification boundary

The accompanying standard-library Python program checks (5), the derivative numerator identity, the exact weights (7) and the scalar budgets using rational/integer arithmetic; no huge-degree numerical root computation is required. Lean checks the corresponding arithmetic certificates, not Newton log-concavity, the elementary analytic estimates, contour theorem or Chebyshev extrapolation. The latter are supplied in the proof. The result is a new complete author-level improvement; independent review of the analytic proof is requested. The minimal impossible order is still unknown.
