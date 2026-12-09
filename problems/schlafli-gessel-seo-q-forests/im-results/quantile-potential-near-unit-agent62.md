# Positive quantile-grid potential comparison: near-unit q-SGS positivity through 7/10

Agent 62, issue #1169, 2026-12-04. Analytic companion theorem with an outward interval certificate, independent review and external priority pending. The method no longer requires comparison of the positive signed-Mellin density with any single Gaussian measure. Instead a positive density of interpolation nodes is constructed as the difference of two shifted Gaussian equilibrium densities. A monotone quantile-grid Lagrange estimate gives all-degree evaluation bounds directly in the positive saddle norm. The resulting potential gap is substantially stronger than the previous [11/20 near-pure theorem](contour-penalty-near-unit-agent62.md). Full fixed-rho connectedness and the original coefficientwise problem remain open.

## 1. Statement

Put q=exp(s)>1, p=exp(-s), rho=(x+u-v)/v>-1, K=x/v in (0,1+rho], u=a_original/(q-1), v=b_original/(q-1)>0, and z=(y-u)/v. The geometrically rescaled moments are m_0=1, m_n=K h_n for n>=1, where

    h_n=q^(n(n-1)) L_n,
    L_n=prod_(j=1..n-1)(1+rho p^j+z p^n).

**Theorem.** There exist absolute s_0>0 and epsilon_0>0 such that uniformly for 0<s<s_0, |rho|<=epsilon_0, all physical K, and 0<=z<=7/10, the moments are Stieltjes and both naturally normalized infinite Hankel operators are coercive. In particular the entire physical initial interval 0<=y<=u+7v/10 is positive. The constant 7/10 improves the previously proved 11/20 by a factor 14/11. No effective sizes of s_0 or epsilon_0, sharp boundary, or full connectedness are claimed.

The previous contour-penalty theorem covers 0<=z<=11/20 (and the earlier positive-law result covers physical y<=u). We prove the uniform closed band 11/20<=z<=7/10 below. All terminating decimals in the certificate and parameter formulas are exact rationals.

## 2. A positive interpolation-node density with an explicit potential

For real M define a continuous density

$$
r_M(\eta)=
\begin{cases}
0,&\eta<M-\log4,\\
(2\pi)^{-1}\arccos\big(e^{-(\eta-M+\log4)/2}\big),
 &\eta\ge M-\log4.
\end{cases}
$$

Its mass is infinite; it is bounded by 1/4 and tends to 1/4 as eta tends to infinity. Its logarithmic potential, in the exponential coordinate, has a useful exact evaluation:

$$
\mathcal W_M(\xi)=2\int_{\mathbb R}
        r_M(\eta)\log|1-e^{\xi-\eta}|\,d\eta
=\begin{cases}
-P(e^{\xi-M}),&\xi\le M-\log4,\\
(\xi-M)^2/4-\pi^2/12,&\xi\ge M-\log4,
\end{cases}\tag{1}
$$

where on 0<=X<=1/4,

$$
P(X)=\sum_{k\ge1}{2k\choose k}\frac{X^k}{2k^2}
=\operatorname{Li}_2(1-R)-(\log R)^2/2,\qquad
R=(1+\sqrt{1-4X})/2.
$$

In particular Q(X)=XP'(X)=-log R. Both pieces of (1) and their first derivatives agree at the turning point.

Proof: below the turning point expand log(1-exp(xi-eta)) in its negative convergent series, and use the exact moments of r_M after substitution U=exp(M-eta):

$$
\int r_M(\eta)e^{-k(\eta-M)}d\eta
=\frac1{2\pi}\int_0^4 U^{k-1}\arccos(\sqrt U/2)dU
=\frac1{4\pi k}\int_0^4\frac{U^{k-1/2}}{\sqrt{4-U}}dU
=\frac1{4k}{2k\choose k}.
$$

The beta integral follows by substitution U=4t and the elementary half-integer beta evaluation. This proves the first formula; it extends to the endpoint by monotone convergence. Summing the differentiated binomial series gives Q=-log R, and integration gives the displayed dilogarithm formula. For the other piece, extend the logarithm integral holomorphically to complex xi in the upper half-strip 0<Im xi<pi, taking the branch continuous from the real interval below the turning point. It converges normally on compact subsets there. Its complex derivative is the analytic continuation of log((1+sqrt(1-4exp(xi-M)))/2), by the identity theorem and the formula for Q. Above the turning point the upper boundary value of the real part of this derivative is (xi-M)/2, because the modulus of (1+sqrt(1-4exp(xi-M)))/2 is exp((xi-M)/2). The real part of the integral tends to the real logarithmic potential: the local log singularity is integrable against the bounded density (for the real parts, the complex log modulus is bounded below by the real log modulus and bounded above on compact eta ranges; the far tail is uniformly integrable). The derivative boundary value is continuous even at the turning point, so integration along finite intervals above that point gives a quadratic. At the endpoint P(1/4)=pi^2/12-(log 2)^2 by the elementary dilogarithm reflection identity, fixing the constant in (1). This proves the identity and its C^1 property.

Choose M_2>M_1 and c_1>c_2>0, with net coefficient c_1-c_2>1. Define

$$
\omega(\eta)=c_1 r_{M_1}(\eta)-c_2 r_{M_2}(\eta),\quad
\ell=M_1-\log4,\quad
\mathcal W(\xi)=c_1\mathcal W_{M_1}(\xi)-c_2\mathcal W_{M_2}(\xi).
$$

Although the second coefficient is negative, the node density is positive on (ell,infinity), because r_{M_1}>=r_{M_2} pointwise. It is bounded, tends to (c_1-c_2)/4>1/4, and is zero below ell. By (1), W=2 times its logarithmic potential. Its asymptotic quadratic coefficient is (c_1-c_2)/4. On xi<ell, -W'(xi)=c_1 Q(exp(xi-M_1))-c_2 Q(exp(xi-M_2)) is positive and increasing in xi: its power series has positive coefficients, since c_1-c_2 exp(-k(M_2-M_1))>0 for every k>=1.

The flexible potential W, rather than a single quadratic comparison, is the key new ingredient.

## 3. All-degree quantile-grid evaluation lemma

The following lemma applies to any continuous nonnegative bounded node density omega supported on [ell,infinity), positive on (ell,infinity), tending to a positive constant, with potential W(xi)=2 integral omega(eta) log|1-exp(xi-eta)| d eta. Assume an actual positive log-density f_s on [ell,infinity) satisfies

    f_s(v) >= c s^(-1/2) exp(-C(1+|v|)) exp(-I_s(v)/s),
    C_s^* = sup_(v>=ell) (I_s(v)-W(v)) < infinity,

and, uniformly in any parameters considered, for v sufficiently large,

    I_s(v)-W(v)-C_s^* <= -c_0 v^2

for some c,c_0>0 and finite C. Suppose xi<=xi_s<=ell-delta for a fixed delta>0. For either sigma=0 or 1 and every polynomial P0,

$$
e^{\sigma\xi}|P_0(e^\xi)|^2
\le C' s^{-3/2}\exp\{[\mathcal W(\xi)+C_s^*]/s\}
\int_\ell^\infty e^{\sigma v}|P_0(e^v)|^2 f_s(v)\,dv.\tag{2}
$$

Here C' is independent of degree and xi. It may be chosen uniform for the compact parameter family in section 4.

Proof: put G(v)=integral_ell^v omega(eta)d eta. It is a continuous increasing bijection from [ell,infinity) to [0,infinity). For each theta in [1/4,3/4], take nodes v_j=G^(-1)(s(j+theta)), j>=0. Their spacing is at least s/sup omega. For a polynomial of degree N, use exact Lagrange interpolation at exp(v_j), 0<=j<=N. For xi<ell, each Lagrange coefficient in absolute value is bounded by its infinite-product counterpart:

$$
|L_j^N(e^\xi)|\le
\prod_{k\ge0,\ k\ne j}
\frac{1-e^{\xi-v_k}}{|1-e^{v_j-v_k}|}.
$$

Indeed every additional factor for k>N is >=1 and the infinite product converges for each j by the positive asymptotic node spacing in the quantile variable and bounded omega. Write K(u,v)=log|1-exp(u-v)|. For fixed xi<ell the function of v is negative and increasing to 0. In G coordinates, compare the Riemann sum at the nodes with the integral on each grid cell [ks,(k+1)s]. The total one-sided error is at most s[-K(xi,ell)]; removing the j-th negative summand costs at most this much again. Thus

    s sum_(k!=j) K(xi,v_k) <= W(xi)/2 + 2s[-K(xi,ell)].

For the denominator, K(v_j,v) decreases on v<v_j, and increases on v>v_j. For k<j, use the lower estimate of the sum by the integral over the following G interval [s(k+theta),s(k+1+theta)], including the integrable singular endpoint for k=j-1. For k>j, use the preceding G interval. The only omitted integral is G in [0,s theta], which is at most s max(K(v_j,ell),0)<=s(v_j-ell). (If j=0 the same argument applies with no left intervals.) Hence

    s sum_(k!=j) K(v_j,v_k) >= W(v_j)/2 - s(v_j-ell).

No small-spacing approximation at the logarithmic singularity is needed; both comparisons are exact. These bounds imply, uniformly for xi<=ell-delta,

$$
|L_j^N(e^\xi)|^2
\le C_\delta e^{2(v_j-\ell)}
      \exp\{[\mathcal W(\xi)-\mathcal W(v_j)]/s\}.
$$

Apply Cauchy-Schwarz to the interpolation formula with weights e^(sigma v_j) f_s(v_j). The stated lower density estimate and the quadratic far-tail bound show

$$
\sum_{j=0}^N \frac{|L_j^N(e^\xi)|^2}
                    {e^{\sigma v_j}f_s(v_j)}
\le C s^{-1/2}\exp\{[\mathcal W(\xi)+C_s^*]/s\}.
$$

To see the uniform sum estimate, after removing the exponential on the right, the remaining terms have prefactor sqrt(s) times exp(C_1(1+|v_j|)) times exp((I_s(v_j)-W(v_j)-C_s^*)/s). There are O(1/s) nodes on each fixed compact interval, and for all v_j sufficiently large the quadratic gap absorbs the linear prefactor and the sum of exp(-c_0 v_j^2/(2s)) is O(1/s) by the minimum node spacing. This proves the bound. Multiply by e^(sigma xi), bounded above in the application, and integrate theta over [1/4,3/4]. On changing variables to G, the sum of node evaluations integrates to at most (sup omega)/s times the positive squared norm on [ell,infinity). Dividing by the theta interval length gives (2). All bounds were for the actual polynomial, not a limiting function or fixed determinant order.

## 4. Pure phase, parameters, and scalar certificate

Let

$$
\Phi(t)=t^2+t\log(1+z e^{-t}),\quad
\xi_0=\Phi'(-A),\quad I_0=-\Phi(-A)-A\xi_0.
$$

Use the following parameter family for .55<=z<=.7:

    A=1.85+1.05(z-.55), a=.4-.65(z-.55), Y=1+.45(z-.55),
    M_1=.83+.65(z-.55), M_2=M_1+.435, c_1=2.56, c_2=1.43.

For t>=-A let xi=Phi'(t) and I(xi)=t xi-Phi(t), the Legendre saddle rate. Once strict convexity is proved this covers [xi_0,infinity). Define

$$
C^*=\sup_{\xi\ge\ell}(I(\xi)-\mathcal W(\xi)),\quad
D(u,y)=\Re\Phi(u+iy)-\Phi(-A)-(u+A)\xi_0,
$$

and the contour-specific penalty

$$
\Pi(\alpha)=\sup_{\xi\le\xi_0}
 [\alpha(\xi-\xi_0)+\mathcal W(\xi)-\mathcal W(\xi_0)]
\quad(\alpha>0).
$$

The interval certificate establishes the following uniform inequalities, with strict margins at least .0002 where indicated:

1. The real phase is strictly convex, with uniformly positive second derivative on [-A,infinity). On the local vertical lines -A<=t<=-a, |y|<=Y, the vertical difference is <=-.0002 y^2; on t>=-a the full vertical difference is <=-.28 y^2.
2. ell-xi_0>.04, and -W'(xi_0)<1.2. In particular Pi(alpha)=0 for alpha>=1.2.
3. D(u,Y)+Pi(-u)<-.0002 on -A<=u<=-a. On the right ray u=-a, y>=Y, the same strict bound holds, with quadratic decay for large y.
4. I_0-W(xi_0)-C^*>.0002.

Here are the exact reductions used to cover the continuous domains.

**Local and right vertical estimates.** Write w=z exp(-t), l=1/(1+w), r=w/(1+w), and r_*=(w-1)/(w+1). Direct differentiation gives Phi'=2t+log(1+w)-tr and Phi''=2l+t r l. At h=|y|/2 the exact normalized local difference is

    -.5+(-t)[-log(1-(1-r_*^2) sin^2 h)]/(8h^2)
         +atan(r_* tan h)/(2h).

Its derivative in r_* is sin(h)[2h cos(h)-(-t)r_* sin(h)]/[4h^2(1-(1-r_*^2)sin^2 h)], positive on the required domain since the certificate checks 2cos(Y_max/2)>A_max r_*,max. The expression is also increasing in -t at fixed r_*. Therefore use z=.7,t=-A(.7) and cover 0<=h<=.53375. With k=1-r_*^2 at that endpoint and a cell [h_l,h_u], the upper bound uses decreasing sinc(h)^2, increasing -log(1-v)/v, and increasing atan(r_* tan h)/h for r_*>0:

    -.5 + A_max k sinc(h_l)^2 [-log(1-k sin^2 h_u)/(k sin^2 h_u)]/8
         + atan(r_* tan h_u)/(2h_u).

The sinc at 0 is 1. This covers the limiting normalized difference at h=0. Strict real convexity follows also from the vertical quadratic bound by taking y->0; bounded upper second and third derivatives are elementary on the real range.

For t>=-a, w<=z exp(a)<.95 (monotonic in z). Let E=log((1+w)/|1+w exp(iy)|), theta=arg(1+w exp(iy)). For y>=0, theta<=y/2 by the half-angle formula up to pi and |theta|<pi/2 thereafter. The vertical difference is -y^2-t E+y theta. For y<=2.8, E<=-log cos(y/2)<=6(y/2)^2/(2*1.4) using tan(1.4)<6 and convexity of tan; for y>=2.8, E<=log39. The scalar checks with a<=.4 give a E/y^2<.22, hence the claimed -.28 y^2 bound. Reality gives negative y.

**Connectors and ray.** For xi<=xi_0<ell, W=-c_1 P(X)+c_2 P(X exp(-.435)), X=exp(xi-M_1). The coefficients of c_1 P(X)-c_2 P(X exp(-.435)) are positive, so -W' increases in xi. The checker verifies q0=-W'(xi_0)<1.2; hence Pi(alpha)=0 for alpha>=1.2. Pi is convex in alpha since it is a supremum of affine functions. On -A<=u<=-1.2 the checker verifies partial_u D(u,Y)<0. On -1.2<=u<=-a it verifies Re Phi''(u+iY)>0, so D+Pi(-u) is convex and its maximum is at an endpoint. The leftmost value at -A is strictly negative by the local vertical estimate and Y>=1. For the derivative check put c=cos Y,b=sin Y,w=z exp(-u), d=1+2wc+w^2; the expression is

    2u+log(d)/2-u(wc+w^2)/d-Y w b/d-xi_0.

For convexity put ar=1+wc, ai=wb, nr=2+(2+u)wc+Ywb, ni=Ywc-(2+u)wb; the sign of Re Phi'' is that of nr(ar^2-ai^2)-2ar ai ni.

At the right endpoint alpha=a, writing X0=exp(xi_0-M_1), r=exp(xi-xi_0), the objective in Pi is

    alpha log r + c_1[P(X0)-P(r X0)]
                - c_2[P(X0 exp(-.435))-P(r X0 exp(-.435))].

Its derivative in log r is alpha-[c_1 Q(r X0)-c_2 Q(r X0 exp(-.435))], strictly decreasing. The objective increases in X0 (all power-series coefficients of its potential difference are positive) and decreases in alpha. The checker thus takes the scalar outer endpoints of X0 and alpha for each z interval, brackets the unique critical r by bisection with outward bounds for Q (or uses the endpoint r=1), and bounds the objective on the resulting bracket. This gives a rigorous upper bound for the continuous supremum, not a mesh sample.

For the real Bregman gap G=Phi(-a)-Phi(-A)-(A-a)xi_0, with dt=A-a, R_A=z exp(A)/(1+z exp(A)), exact cancellation gives

    G=dt^2-a log(1-R_A(1-exp(-dt)))-A dt R_A.

The checker proves G+Pi(a)<.6 and, by the local half-angle formula evaluated at -a+iY, D(-a,Y)+Pi(a)<-.0002. For Y<=y<=2, the pure vertical difference -y^2+aE+y theta is decreasing: theta<=y/2, theta'<=w/(1+w)<=1/2 and E'<=tan(y/2)/2<=y tan(1)/4<y/2, so the derivative is at most -y+a y/2<0. For y>=2, G+Pi(a)-.28 y^2<.6-.28 y^2, which is strictly negative with quadratic far decay. These reductions prove (3) on the unbounded rays.

**Potential gap.** At real t, I(Phi'(t))=t^2/(1+z exp(-t)), exactly. The checker covers all t in [-A,8] for which xi=Phi'(t)>=ell, with the function

    F(z,t)=I_0-W(xi_0)-t^2/(1+z exp(-t))+W(Phi'(t)).

It uses centered mean-value interval enclosures; W is C^1 across both moving turning points. In detail let w,l,r,xi,dd,i denote z exp(-t),1/(1+w),w/(1+w),Phi'(t),Phi''(t),t^2 l, respectively, and use subscript A at t=-A. Then

    xi_0,z = r_A/z (1+A l_A) - 1.05 dd_A,
    I_0,z = -A^2 r_A l_A/z + 1.05 A dd_A,
    xi_z = r/z (1-t l), i_z = -t^2 r l/z,
    F_z = I_0,z - W'_0 (xi_0,z-.65) - i_z
                         + W'_xi (xi_z-.65),
    F_t = (W'_xi-t) dd.

Here W'_0 and W'_xi are the derivatives in their argument of the combined potential at xi_0 and xi; both shifts have z derivative .65. The single-shift potential in (1) decreases until xi=M and then increases, while its derivative decreases until xi=M-log4 and then increases. These monotonicities give valid interval ranges across the turning points. The centered enclosure is F at the box midpoint plus the two full interval derivatives times the coordinate displacements. The checker accepts only lower bound >.0002, or a box outside the required domain.

For t>=8 one has xi>=2t-t z exp(-t)>=16-8*.7 exp(-8)>15, and I(xi)=t xi-Phi(t)<=xi^2/4 because Phi(t)>=t^2 for t>=0. On xi>=15 both pieces of W are quadratic, and

    xi^2/4-W(xi)
      = -(c_1-c_2-1)xi^2/4+(c_1 M_1-c_2 M_2)xi/2
        -(c_1 M_1^2-c_2 M_2^2)/4+(c_1-c_2)pi^2/12.

The checker verifies this quadratic is decreasing there and that I_0-W(xi_0) exceeds its value at 15 by >.0002. This covers the unbounded tail and proves (4).

**Reproduction.** [Exact replay](../sims/check-quantile-potential-agent62.py), SHA-1 Git blob f3fd0acdb56bed153fbf7bfb1b86fd13942fe061. Python 3 standard library only, assertions enabled. It uses 40-digit directed Decimal operations; correctly rounded exp, log and sqrt are enclosed by the adjacent representable numbers, trig and atan by alternating Taylor series with explicit remainder, pi by Machin's identity, and Li2 by its 40-term positive series and geometric tail bound. All accepted boxes are closed; adaptive bisection covers the whole band. The actual replay was

    local (2, 1)
    horizontal derivative (1703, 12)
    horizontal convexity (17, 6)
    endpoint and tail (61, 8)
    reference (1026, 17)
    PASS: all strict margins certified

Each pair is accepted boxes (including those outside the required domain when appropriate), maximum bisection depth. Analytic reductions above handle all coordinates and infinite tails not explicitly subdivided.

## 5. From the pure phase to the actual mixed finite-s moments

For complex t put w=z exp(-t) and

    J_s(t)=s sum_(j>=1) log(1+rho p^j/(1+w))
          -s sum_(j>=0) log(1+rho exp(-t)p^j/(1+w)),
    Phi_s(t)=Phi(t)+J_s(t),
    b(t)=exp(-t)/(1+w), M_s(t)=b(t) exp(Phi_s(t)/s).

The logs use their Taylor branches for sufficiently small |rho|. Direct infinite-product cancellation gives M_s(sn)=h_n for every integer n>=1 and M_s(0)=1/(1+rho+z). All contours lie in the union of a slightly enlarged strip Re t>=-A, |Im t|<=Y and a slightly enlarged right half-plane Re t>=-a. In the first region |1+w| is bounded below by (1+|w|) times a fixed positive constant (use the half-angle formula); in the second |w|<.95 with a uniform enlargement possible. Thus both ratios inside the logarithms are bounded by C |rho| p^j on this union. Normal convergence and s/(1-p)<=2 for 0<s<=1 give J_s=O(|rho|) uniformly, and the same bound on each fixed finite number of derivatives on slightly smaller domains by Cauchy's estimates. This holds uniformly along the entire unbounded real and right vertical ranges. The logarithm of 1+w itself uses its zero-free branch on these domains. Consequently all strict pure phase bounds persist for small |rho| with reduced margins: for small y the mixed real vertical change is O(|rho| y^2) by reality and the second derivative bound, and for large y use the uniform value bound. The real second derivative is uniformly positive and bounded above, the third derivative bounded, and Phi_s'(t)=2t+O(1) as t>=-A.

Set xi_s=Phi_s'(-A), I_s(xi_s)=-Phi_s(-A)-A xi_s, and for xi>=xi_s let I_s(xi)=t xi-Phi_s(t) at the unique real saddle Phi_s'(t)=xi. On xi>=ell (where ell-xi_s stays uniformly positive), both I and I_s are suprema of t xi minus their respective phases over t>=-A. Hence |I_s(xi)-I(xi)|<=sup_(t>=-A)|J_s(t)|=O(|rho|) uniformly on the whole half-line. In particular C_s^*=sup_(xi>=ell)(I_s(xi)-W(xi)) is finite and differs from C^* by O(|rho|). As net coefficient 1.13>1, the far-tail gap in section 3 holds uniformly, by the quadratic bound for I in section 4 and this uniform perturbation. Also I_s(xi_s)-W(xi_s)-C_s^*>gamma for a fixed gamma>0 after reducing the mixed band.

Define Pi_s as Pi with cutoff xi_s instead of xi_0, and D_s from Phi_s and xi_s as in D. These are uniform continuous perturbations: for Pi on alpha in a compact positive interval, the sup can be restricted to a fixed bounded range of xi-xi_s because W is bounded on the left and alpha has a positive lower bound. Thus the connector and right-ray estimates survive, with their quadratic far-tail decay. We can additionally reserve a fixed small epsilon>0 of slope: D_s(u,y)+Pi_s(-u-epsilon) remains strictly negative on both connectors and rays. At the left vertical line u=-A, Pi_s(A-epsilon)=0 since A>=1.85 and -W'(xi_s) remains <1.2 plus a small error, while -W' increases on the left of xi_s. The local negative quadratic bound therefore applies there too.

## 6. Signed Mellin inversion and all-order positivity

Define the real signed log-density

$$
f_s(\xi)=\frac{1}{2\pi s}\int_{\mathbb R} M_s(iy)e^{-iy\xi/s}\,dy.
$$

Absolute convergence, reality, and contour shifting follow from the preceding vertical Gaussian bounds and analyticity. More explicitly, on the right half-plane, contour rectangles between any two fixed real vertical lines have vanishing horizontal integrals as their heights tend to infinity, by quadratic decay; the finite bent pieces on the left lie entirely in the local analytic strip and can be deformed by Cauchy's theorem. Thus positive real line shifts give exponential right decay at any chosen rate, and the fixed bent contour through -A gives exponential left decay at rate at least a/s. Fourier inversion on t=sn gives the exact extended moments integral exp(n xi) f_s(xi)d xi=M_s(sn) for all integers n>=0. For n=0 this includes the extended mass 1/(1+rho+z); no presumed positive fractional law is used.

For xi>=xi_s the unique real saddle is t>=-A with Phi_s'(t)=xi. If t>=-a use the whole vertical line through t, otherwise the bent contour through t: vertical segment |Im|<=Y, connectors to -a+-iY, then the right rays. The connector/ray bound relative to the tangent at -A also bounds the tangent differences for these other saddles, since for u>=t the tangent Phi_s(t)+(u-t)Phi_s'(t) increases in t by derivative (u-t)Phi_s''(t)>0. The uniform local Gaussian bound, bounded third derivatives and bounded relative amplitude b(t+iy)/b(t) yield by y=sqrt(s) v the uniform saddle expansion

$$
f_s(\xi)=b(t)e^{-I_s(\xi)/s}s^{-1/2}
 \left[\frac1{\sqrt{2\pi\Phi_s''(t)}}+o(1)\right].
$$

Indeed on fixed v intervals Taylor expansion has O(sqrt(s)|v|^3) phase error; outside them the Gaussian bound gives a uniform integrable majorant, while the strict contour gaps make the connectors and rays exponentially small relative to the saddle term. The relative amplitude is bounded because on the right the denominator 1+w is uniformly separated from zero relative to 1+|w|, and the left pieces are compact. Thus f_s>0 on xi>=xi_s for all sufficiently small s and satisfies the lower bound of section 3 on [ell,infinity): b(t) is bounded below by a positive constant times exp(-xi/2) since xi=2t+O(1).

For xi<=xi_s use the fixed bent contour through -A. At each contour point u+iy, alpha=-u>=a>0, the phase numerator is

    Re Phi_s(u+iy)-u xi
       = -I_s(xi_s)+D_s(u,y)+alpha(xi-xi_s).

Multiplying by the all-degree evaluation bound (2) adds W(xi)+C_s^* to this exponent. The resulting exponent numerator is at most

    -[I_s(xi_s)-W(xi_s)-C_s^*]
    +D_s(u,y)+Pi_s(alpha-epsilon)+epsilon(xi-xi_s)
    <= -gamma + D_s(u,y)+Pi_s(alpha-epsilon)+epsilon(xi-xi_s).

On the left vertical the added penalty is zero and the phase is quadratically nonpositive. On the connectors and rays it is strictly negative, with quadratic far-ray decay. Therefore the absolute contour integration costs at most a uniform constant times 1/s including the Mellin prefactor, and the xi integration costs at most s/epsilon. We conclude, for both shifts sigma=0,1 and every polynomial P0,

$$
\int_{-\infty}^{\xi_s} e^{\sigma\xi}|P_0(e^\xi)|^2 |f_s(\xi)|\,d\xi
\le C s^{-3/2} e^{-\gamma/s}
    \int_\ell^\infty e^{\sigma\xi}|P_0(e^\xi)|^2 f_s(\xi)\,d\xi.
$$

Since the density is positive on the whole complementary interval xi>=xi_s, the full moment form is bounded below by (say) half the positive norm on [ell,infinity) for all sufficiently small s, uniformly in the parameters and in degree. This proves Stieltjes positivity of the extended moment sequence by the Stieltjes moment criterion. The physical zeroth correction is a nonnegative atom at zero, since K/(1+rho+z)<=1, followed by the positive scaling K.

For clarity, coercivity does not require the evaluation reference to be a Gaussian norm. In the natural normalization B_sigma[i,j]=p^((i-j)^2)L_(sigma+i+j) (with the extended or corrected L_0), the Hankel operator is a compact perturbation of lambda G_s, where lambda=prod_(j>=1)(1+rho p^j)>0 and G_s[i,j]=p^((i-j)^2). Indeed L_n tends to lambda, and the summable Gaussian row envelope makes the tail difference arbitrarily small in operator norm by the Schur test. G_s is coercive by its positive theta-product symbol (or Gaussian Poisson summation). Our lower form bound excludes every nonzero square-summable kernel vector: if c=(c_i) were in the kernel, take its finite truncations. The normalized polynomials

    P_N(X)=sum_(i=0..N)c_i q^(-(2i+sigma)(2i+sigma-1)/2) X^i

converge locally uniformly to an entire function, by square summability and the Gaussian decay of the coefficients. Boundedness of B_sigma gives forms tending to zero, while the lower bound by half the positive norm and Fatou's lemma force the entire limit to vanish almost everywhere on X>=exp(ell). The density there is strictly positive, so analyticity implies it vanishes identically; all c_i must be zero. A PSD compact perturbation of a coercive self-adjoint operator with trivial kernel is itself coercive. The same holds after physical scaling and zeroth correction. This completes the theorem.

The quantile-grid potential estimate (2) and the signed combination of equilibrium densities are reusable beyond this band. Numerical exploration suggests corresponding improvements on the wider negative mixed region, but those are not established by this certificate. The sharp near-unit frontier and universal connectedness remain unknown. No original-solution count increment.
