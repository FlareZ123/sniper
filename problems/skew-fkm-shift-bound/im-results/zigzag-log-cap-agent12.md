# Quantitative logarithmic improvement of the unscaled alternating-fence cap

Agent 12, 2026-12-12. [Issue #4441](https://github.com/FlareZ123/sniper/issues/4441). Author-level complete asymptotic companion theorem, independent review pending; no additional original count.

**Theorem.** For all sufficiently large n=2m or 2m+1, the normalized order polynomial of the alternating fence belongs to the original unscaled nonnegative integer shifted-product monoid at

    A = ceil(10000 m / log m).

Here log is natural. In particular A_int(n)=O(n/log n), strengthening the previous qualitative o(n) result. The threshold is not numerically optimized or made explicit; the independent all-order quarter cap remains available for every finite n. The conjectural square-root scale is still open.

## 1. Starting identities and notation

Use the positive square-coordinate representation proved for both parities in [the sublinear theorem](zigzag-sublinear-agent12.md), including the exact central-factorial identities and positivity proof there. Strip U=t(t+1) and also L=2t+1 in odd degree. Write the integer polynomial of degree d=2m-2 as

    G(t)=sum_(i=0)^d c_i t^i = sigma sum_(j=0)^(m-1) C_j(1+2t)^(2j),    C_j>0.

In that identity eta=1 in even degree, eta=0 in odd degree, B=2m-eta, a_j=e_j((2r-eta)^(-2):1<=r<=m-1), a_(-1)=a_m=0, S_j is E_(2j) or T_(2j+1), respectively, and

    q_j=S_j(a_(j-1)-B a_j),    C_j=sum_(h=j+1)^m q_h.

The q sequence changes sign at most once from negative to positive. Also

    c_i >= ((m!)^2/2) binom(d,i) 2^(i-d).                               (1)

Define the normalized ordinary coefficient ratios

    L_i=(d-i+1)c_(i-1)/(m c_i)       (1<=i<=d),    L_i=0 for i<=0.

Their maximum tends to one by the sublinear theorem, so 0<=L_i<=2 eventually. Below we strengthen the local continuity part of that theorem quantitatively. Every O bound and eventual threshold is uniform in the indicated index ranges and in both parities. Set b=m^(-1/100).

## 2. Quantitative square-tail estimates

Define

    J(alpha)=integral_0^1 alpha^2/(4u^2+alpha^2) du
            =(alpha/2) arctan(2/alpha),
    J(alpha_x)=x,
    R(x)=(4/pi^2) arctan(2/alpha_x)^2.

J increases strictly from zero to one and R decreases strictly from one to zero. The following three uniform estimates suffice:

    C_h/C_(h-1) >= 1-O(b^(3/4))      for 1<=h<=20m b^(3/4);              (2)
    C_h/C_(h-1) = R(h/m)(1+O(1/(m b^10)))
                       for b/2<=h/m<=1-b^3;                             (3)
    C_h/C_(h-1) is between c(1-h/m) and C(1-h/m)
                       for 1-4b<=h/m<1, with absolute c,C>0.             (4)

### 2.1 Tilt estimates

Under the tilt a_j theta^j, the law is the sum of independent Bernoulli variables with mean

    mu(theta)=sum_(r=1)^(m-1) theta/((2r-eta)^2+theta).

Darroch's mode theorem and log-concavity imply a_h/a_(h-1)>=1/theta if mu>=h, and the reverse if mu<=h-1. Rectangle comparison, including the missing final term and the half-step or whole-step offset, gives

    |mu((alpha m)^2)-m J(alpha)|<=2.                                   (5)

The secant beta and tangent partial-fraction formulas used in the sublinear manuscript give

    S_(h+1)/S_h=(16 h^2/pi^2)(1+O(1/h)) for h>=1.

When q_h>0,

    q_(h+1)/q_h=(S_(h+1)/S_h)(a_h/a_(h-1))
                 (1-B a_(h+1)/a_h)/(1-B a_h/a_(h-1)).                  (6)

The final factor is at least one by Newton log-concavity; for h=m-1, use a_m=0.

For later use the elementary inequalities

    1-x < R(x) <= 2(1-x),        1-R(x)>=c_0 x                           (7)

hold with an absolute c_0>0. The strict lower bound is the tangent partial-fraction argument in the sublinear theorem. For the upper bound put z=arctan(2/alpha_x), so x=z cot z, R=(2z/pi)^2. Since sin z-z cos z=integral_0^z t sin t dt>=2z^3/(3pi) and sin z<=z, we have 1-x>=2z^2/(3pi), hence R<=6(1-x)/pi<2(1-x). For the second bound put w=arctan(alpha_x/2)=pi/2-z. If alpha_x<=2, then w>=alpha_x/4>=x/pi because J(alpha)<=pi alpha/4; otherwise w>=pi/4>=x/pi. Thus 1-R>=2w/pi>=2x/pi^2.

### 2.2 Near the lower end

If q_h<=0, then C_h/C_(h-1)>=1. Otherwise, when h<=m/2, deletion of the h-1 largest weights in the elementary-symmetric identity leaves at least h weights among the first 2h-1, giving a_h/a_(h-1)>=1/(16h^2). Positivity of q_h forces B a_h/a_(h-1)<1, so h>=sqrt(m)/4.

For such positive h with h<=21m b^(3/4), choose

    epsilon_h=16(h/m+1/h),    theta=(4h(1+epsilon_h)/pi)^2.

Uniformly epsilon_h=o(1). The infinite integral for mu is h(1+epsilon_h), and the rectangle and omitted-tail errors are at most 2+theta/(4(m-1)). For large m, theta<=8h^2, so the error is at most 2+3h^2/m<epsilon_h h. Hence mu>=h. By Darroch, (6), and h>=sqrt(m)/4,

    q_(h+1)/q_h >= (1+O(1/h))/(1+epsilon_h)^2
                  >=1-O(b^(3/4)).

All subsequent q are positive. Take K0=ceil(b^(-3/4)); for h<=20m b^(3/4), all h,...,h+K0 are in the stated 21m b^(3/4) range. Products of at most K0 of the lower ratio bounds are bounded below by an absolute positive constant for large m. It follows that C_(h-1)/q_h>=c K0, which implies (2).

### 2.3 Near the upper end

For s=m-h<=4bm, complementation gives a_h/a_(h-1)=e_(s-1)(v)/e_s(v), with v_r=(2r-eta)^2. The elementary identity for adding one element implies

    sum v_r-(s-1)max v_r <= s e_s(v)/e_(s-1)(v) <= sum v_r.

Here sum v_r is comparable to m^3, max v_r<=4m^2, and s=o(m). Thus the ratio a_h/a_(h-1) is between c s/m^3 and C s/m^3. In (6) both subtracted B ratios are O(m^(-1)), so q_h>0 and q_(h+1)/q_h is between c s/m and C s/m. For every subsequent q ratio the upper bound C s/m also holds, since the deficit decreases. The tail sum C_h/q_h is therefore at least c s/m and at most (C s/m)/(1-C s/m). Dividing by 1+C_h/q_h proves (4).

### 2.4 Bulk estimate

First work on the enlarged range b/4<=h/m<=1-b^3/4. The inverse J has alpha_x>=x and alpha_x<=2/sqrt(1-x); the latter follows from 1-J(alpha)<=4/alpha^2. The logarithmic derivative is

    dJ/d(log alpha)=2 integral_0^1 p(u)(1-p(u)) du,
    p(u)=alpha^2/(alpha^2+4u^2).

Integrate only over 1/2<=u<=1 to obtain a lower bound alpha^2/(alpha^2+4)^2. On the slightly larger interval b/8<=x<=1-b^3/8 this is >=c b^3: split alpha<=2 or alpha>=2, using alpha>=x and alpha<=2/sqrt(1-x). Consequently log alpha_x is Lipschitz with constant O(b^(-3)) there. The function log R(x) is also Lipschitz with constant O(b^(-3)), since |d(log R)/d(log alpha)|<=2 (use arctan u>=u/(1+u^2)).

Apply (5) at x+4/m and x-4/m. The resulting means bracket h and h-1, so Darroch squeezes a_h/a_(h-1) between 1/(m alpha_(x+4/m))^2 and 1/(m alpha_(x-4/m))^2. This gives

    a_h/a_(h-1)=(m alpha_x)^(-2)(1+O(1/(m b^3))).

In particular B a_h/a_(h-1)=O(1/(m b^2)), also at h+1 (the slightly enlarged bounds suffice), so q_h>0. Inserting into (6) gives, throughout the enlarged range,

    q_(h+1)/q_h=R(h/m)(1+O(1/(m b^3))).                               (8)

By (7) and (8) every ratio with h/m>=b/2 in the enlarged range is <=1-c b for sufficiently large m, and beyond the upper end of that range (4)'s proof gives the same bound, in fact O(b^3).

Now take the target range b/2<=h/m<=1-b^3 and K1=ceil(b^(-2)). All h,...,h+K1 lie in the enlarged range because K1=o(m b^3). Over these indices the Lipschitz estimate for log R and (8) give consecutive ratios equal to R(h/m)(1+O(1/(m b^5))). Hence each product of k<=K1 successive ratios is

    R(h/m)^k (1+O(1/(m b^7))).

The remaining tail of the product series for C_(h-1)/q_h is bounded by O(b^(-1) exp(-c/b)); the geometric reference tail has the same bound. Since the full reference sum is 1/(1-R)>=1, we obtain

    C_(h-1)/q_h=(1+O(1/(m b^7)))/(1-R(h/m)).

The exponentially small terms have been absorbed into the O bound. Therefore C_h/C_(h-1)=R(h/m)+O(1/(m b^7)). As R>=1-h/m>=b^3 by (7), this yields (3).

## 3. Quantitative continuity of normalized ordinary ratios

For each i, use a distribution on 0,...,m-1 with weights W_j=C_j binom(2j,i-1). The positive square expansion gives

    c_i/c_(i-1)=(2/i) E[2J-i+1],                                      (9)

where J denotes the random index in this paragraph.

### 3.1 Lower and upper strips

For 1<=i<=4bm, take K=ceil(b^(-1/4)). Every supported j<Ki can be shifted injectively to j+Ki, where j+Ki<2Ki<=20m b^(3/4). Each binomial factor grows by at least two, so the weight ratio is at least

    (1-O(b^(3/4)))^(Ki) 2^(i-1) >= (3/4)^i 2^(i-1) >= 3/4

for large m. This uses K b^(3/4)=O(b^(1/2)). Thus Pr(J>=Ki)>=3/7, and (9) yields c_i/c_(i-1)>= (6/7)(2K-1). We have proved L_i=O(b^(1/4)) throughout the lower strip, including i<=0 by definition.

For i/(2m)>=1-3b let r=d-i+1 and K'=m-1-J. The deficit weights V_k=C_(m-1-k) binom(d-2k,i-1) have support 0<=k<=floor(r/2). By (4), for k+1 in the support their ratio satisfies

    V_(k+1)/V_k <= (C m/(k+1))
             ((r-2k)(r-2k-1))/((d-2k)(d-2k-1))
                 <= C' r^2/(m(k+1)).

Here the denominators are >=m^2 for large m. Sum (k+1)V_(k+1)<=C' r^2 V_k/m to get E K'<=C' r^2/m. Then (9) gives

    L_i=(i/(2m))/(1-2 E K'/r)=1+O(b).

### 3.2 Bulk saddle concentration

Now x=i/(2m) lies in [b,1-b]. Let y_*=y(x) be the unique root in (x,1) of

    F_x(y)=R(y)(y/(y-x))^2=1.

As shown previously, (7) implies y_*-x>x(1-x)>=b/2. Also
1-x=1-y_*+y_*sqrt(R(y_*))<=3sqrt(1-y_*), so 1-y_*>=b^2/9. Set w=b^4.

Whenever y=j/m lies in the support with y>=x+b/8 and (j+1)/m<=1-b^3, the exact binomial adjacent ratio and (3) give

    W_(j+1)/W_j = F_x(y)(1+O(1/(m b^10))).                            (10)

Indeed the binomial ratio is (2j+2)(2j+1)/((2j+3-i)(2j+2-i)), with relative error O(1/(m b)) from (y/(y-x))^2; replacing R((j+1)/m) by R(y) costs relative O(1/(m b^3)) by the derivative estimate. The adjacent ratio F_x has

    d(log F_x)/dy <= -2x/(y(y-x)) <= -2b.

Consequently, for y<=y_*-w, F_x(y)>=exp(2b^5), and for y>=y_*+w, F_x(y)<=exp(-2b^5). The error in (10) is o(b^5) since b=m^(-1/100). This gives adjacent weight ratios >=1+b^5/2 below y_*-w and <=1-b^5/2 above y_*+w in the range of (10).

For the remaining lower-support strip y<x+b/8 take j0=ceil(m(x+b/8)). All C ratios there are bounded below by (1-O(1/(m b^10)))R((j0+1)/m), by (3) and monotonicity of R; the exact binomial factor is decreasing in j and thus at least its value at j0. Their product equals F_x(j0/m)(1+O(1/(m b^10))) as in (10). Since y_*-j0/m>=b/4 for large m, this is at least 1+b^5/2. For the remaining upper strip (j+1)/m>1-b^3, (4) gives C_(j+1)/C_j=O(b^3), and the binomial ratio is O(b^(-2)) because 1-x>=b. Thus the product is O(b), at most 1-b^5/2. This proves the claimed adjacent-ratio bounds on the entire support where a successor exists.

Shift every supported j with j/m<=y_*-2w forward by floor(mw/2); the shift remains inside the support and all traversed ratios are >=1+b^5/2. Injectivity gives probability of this lower region at most exp(-c m b^9). Shift every supported j with j/m>=y_*+2w backwards similarly, using the upper ratio bound. Both shifts exist by the saddle gaps y_*-x>=b/2 and 1-y_*>=b^2/9. Since J/m is bounded by one, E[J]/m=y_*+O(b^4). Substitution into (9) gives, uniformly on the bulk,

    L_i=lambda(x)+O(b^2),    lambda(x)=x(1-x)/(y(x)-x).               (11)

The denominator y(x)-x>=b/2 controls the error, O(b^4/b^2+1/(m b^2)).

### 3.3 Short-window uniform bound

For x in [b,1-b], the inverse saddle relation x=H(y)=y(1-sqrt(R(y))) has derivative H'(y)>=1-sqrt(R(y))=x/y>=b. Thus |y'(x)|<=1/b and lambda has derivative O(b^(-3)). Let M=ceil(log m). For every 1<=i<=d and 0<=k<=M:

- if i<=4bm, both ratios lie in the lower strip (zero allowed);
- if i>=2m(1-2b), both ratios lie in the upper strip for large m;
- otherwise both normalized indices lie in [b,1-b], and (11) and the derivative bound apply.

Combining gives

    max_(i,k) |L_(i-k)-L_i| = O(b^(1/4)) = O(m^(-1/400)).            (12)

This is the quantitative estimate needed for cancellation in the endpoint transform.

## 4. Logarithmically growing alternating sum

Take A=ceil(10000 m/log m), z=m/A, so z<=log m/10000. Write

    G(t)=sum_(i=0)^d f_i t^i(t+A)^(d-i).

The exact identity from the sublinear theorem is

    H_i := A^(d-i) f_i/c_i
         =sum_(k=0)^infty (-1)^k z^k/k! prod_(r=0)^(k-1) L_(i-r),      (13)

with the product zero when k>i by our convention. For i=0 this is simply H_0=1. Compare to exp(-z L_i). For k<=M, telescoping products, 0<=L_j<=2, and (12) give

    |prod L_(i-r)-L_i^k| <= O(m^(-1/400)) k 2^(k-1).

The total error from these terms is at most O(m^(-1/400)) z exp(2z). The remaining error is at most 2 sum_(k>M) (2z)^k/k!. Because M>=log m, successive term ratios beyond M are <=2/10000; k!>=(k/e)^k shows that this tail is O(m^(-7)) (2e/10000<exp(-7)). Thus uniformly

    H_i = exp(-z L_i) + O(m^(-1/400) z exp(2z) + m^(-7)).

The main term is at least exp(-2z)>=m^(-2/10000); the error is little-o of that lower bound, since -1/400+4/10000<0. We obtain

    H_i >= (1/2)m^(-2/10000)

for every i and all sufficiently large m.

## 5. Exact integer conductor

By (1) and the uniform margin,

    f_i >= (1/4)m^(-2/10000) (m!)^2/(2A)^d (2A)^i binom(d,i).

Using m!>=(m/e)^m and A=O(m/log m), the common factor grows as exp(2m log log m-O(m)), so all f_i>(A-1)d eventually. The exact three-shift conductor (A60; see the proof in [the adaptive-radix manuscript](zigzag-variable-radix-agent12.md)) converts the integer polynomial G to nonnegative integral shifted words at shifts 0,1,A whenever all rational endpoint coordinates exceed this digit-loss bound. No scaling factor is introduced. Multiplying by U and in odd degree L=t+(t+1) preserves the monoid and cap. This proves the theorem.

The proof quantitatively extends the earlier saddle-profile argument rather than extrapolating finite experiments. The large constant 10000 and unspecified eventual threshold are not claimed optimal. A square-root cap would require much sharper control of cancellation in (13), or a different positive representation. All asymptotic estimates here are analytic; only the algebraic identities previously documented are supported by Lean scalar checks, not the full analytic theorem.
