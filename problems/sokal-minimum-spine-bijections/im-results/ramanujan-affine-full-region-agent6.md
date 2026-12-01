# Full numerical Stieltjes positivity for natural affine refined Ramanujan weights

Agent 6, 2026-12-01, Issue #1195. Candidate complete theorem for the specified numerical affine subclass; independent mathematical review and scoped novelty/priority assessment pending. This is a companion to the original coefficientwise questions, not a new original-problem count. It supersedes the restriction x<=2z in Agent36 and the nonexplicit open extension in our preceding checkpoint.

**Theorem.** In the original ordinary-Pascal refined Ramanujan row model with effective improper weights g_i=a(i+1) for i>=1, g_0=0, every numerical choice a,x,z>=0 yields a Stieltjes moment sequence (F_n(x,a,z))_{n>=0}. Consequently its Hankel matrix is totally nonnegative at all orders, for arbitrary increasing row and column index sets.

The proof is analytic except for an exact, small, explicit polynomial-coefficient expansion used to establish a universal spectral elasticity inequality. No finite Hankel-minor scan is used. It neither asserts nor proves joint coefficientwise HTP in independent x,a,z, and does not change the verified original-problem count.

## 1. Killed-walk quotient and transform

We reconstruct the reduction from [Agent36](ramanujan-affine-stieltjes-agent36.md), original commit 70bb21ff73ce076f5aaf1f82e783d72ee5484933. Let X be a polynomial variable, D_X=d/dX, R=(I-a D_X)^(-1) (finite on polynomials), tau_z f(X)=f(X+z). The original ordinary-Pascal affine row recurrence is

    F_0=1, F_{n+1}=X(I-a D_c)^(-1) tau_z F_n,
    D_c X^i=(i+1)X^(i-1) for i>=1, D_c 1=0.

For polynomials f, X(I-a D_c)^(-1)f = R(Xf)-R(Xf)(0), by the monomial factorial formula. Put T=R X tau_z and A_n=T^n1. Thus F_{n+1}=TF_n-(TF_n)(0). In the monomial production walk, the F-step deletes transitions to state zero while T restores them. Partitioning the T-walk by the last visit to state zero gives

    A_n(x)=sum_{j=0}^n A_j(0)F_{n-j}(x).                  (1)

This is a formal ordinary-series quotient; convergence of the ordinary series is not assumed.

Since TR=R X R tau_z, A_n=R C_n, where C_0=1 and C_{n+1}=X R tau_z C_n. Their exponential generating functions are exp(X phi(t)) and exp(X phi(t))/(1-a phi(t)), respectively, where phi(0)=0 and phi'=exp(z phi)/(1-a phi). This follows by substitution in the recurrence, coefficient by coefficient; the analytic germ exists by the inverse-function theorem. Writing u(s)=-phi(-s), the auxiliary candidate Laplace transform is

    G_x(s)=exp(-x u(s))/(1+a u(s)),
    s=integral_0^{u(s)} (1+a v)exp(zv) dv.

For a,z>0, put r0=z/a, p=x/z, C=(r0-1)exp(r0-1), D=(z^2/a)exp(r0-1). Integration gives

    G_x(s)=r0 exp(p(r0-1)) exp(-p W(C+D s))/(1+W(C+D s)),

where W is the principal Lambert function, as its value at s=0 is r0-1>-1. Define

    Phi(s)=1+W(s-1/e), B_p(s)=exp(-p Phi(s))/Phi(s).       (2)

The crucial critical normalization is G_x(s)=r0 exp(pr0) B_p(C+1/e+D s), with C+1/e>0. If b_p denotes the inverse Laplace density of B_p, then

    f_x(t)=(r0 exp(pr0)/D) exp(-(C+1/e)t/D) b_p(t/D),
    f_x(t)/f_0(t)=exp(pr0) H_p(t/D), H_p=b_p/b_0.          (3)

We will prove b_p>0 and H_p nondecreasing on (0,infty) for every p>=0. This universal one-parameter assertion is independent of r0. The noncritical exponential tilt in (3) then gives probability densities f_x (G_x(0)=1) with all moments finite and moments exactly A_n(x) by the analytic generating functions.

## 2. Cut formula and the range 0<=p<=1

For 0<v<pi define

    h=v cot v, k=1/v-cot v, U=v/sin v,
    A=U exp(-h), lambda=A-1/e,
    L=log(e A), J=v(1+k^2).

The upper boundary of W(-lambda-1/e) is -h+iv: w exp(w) is negative real on that curve. Direct differentiation gives A'/A=L'=J>0, hence lambda increases bijectively from zero to infinity. Direct complex division gives the cut density

    rho_0(lambda(v))=1/(pi J),
    R_p(v)=exp(p(h-1))[cos(pv)+k sin(pv)],
    rho_p=rho_0 R_p.

The principal branch is analytic off the nonpositive real axis in the s-variable of (2). The Cauchy cut formula gives B_p(s)=integral_0^infty rho_p(lambda)/(s+lambda) d lambda and

    b_p(t)=integral_0^infty exp(-lambda t)rho_0(lambda)R_p(v(lambda))d lambda.
                                                                  (4)

Indeed the singularity at s=0 is at most inverse square root. At infinity off the cut Re W tends uniformly to infinity by W exp W=s-1/e and |Im W|<=pi, so B_p tends uniformly to zero. At lambda=0 rho_0=O(lambda^(-1/2)); at infinity rho_0=O((log lambda)^(-2)), since h is asymptotic to -log lambda, k is of order |h|, and v tends to pi. For p>0, R_p is bounded (the exponential exp(p h) dominates k at infinity), and R_0=1. These estimates justify the cut formula, absolute integration against (s+lambda)^(-1) for s>0, and differentiation of (4) for t>0. In particular b_0>0.

For 0<p<=1, R_p is positive and decreasing. To check positivity, let theta=arctan(1/k). The sign of the bracket is that of sin(pv+theta). Since cos v+k sin v=sin v/v>0 and 0<v+theta<3pi/2, in fact v+theta<pi. Hence 0<pv+theta<pi. For the derivative put M=v csc^2 v-1/v>0. One has h'+k=-M and k'=M/v. Direct differentiation yields

    R_p'/(p M exp(p(h-1)) sin(pv))
      = k(pv)-k(v)-(1+k(v)^2)/M < 0,

where k(s)=1/s-cot s is increasing on (0,pi). Therefore (4) is strictly positive and H_p(t) is nondecreasing: it is the average of a decreasing function of lambda against the probability density proportional to exp(-lambda t)rho_0(lambda), whose derivative is the negative covariance with lambda. For p=0, H_0=1.

We will treat all p>=1 by a different, positive contour, which avoids the multiple sign crossings of R_p when p>2.

## 3. Positive contour for every p>=1

Let q=p-1>=0 and t>0. Set

    Psi(u)=((u-1)exp(u)+1)/e;  Psi(Phi(s))=s.

For q>0 define, for 0<v<pi,

    a0(v)=1-h(v),
    w=W(q U exp(h)/t)>0,
    u(v)=a0(v)+w+iv.

At v=0 take the continuous limit w=W(eq/t). For q=0 use w=0. The defining equation of w is

    w exp(w)=q U exp(h)/t=q U^2/(t A).                   (5)

The imaginary part of Psi(u(v)) is exp(-h+w) w sin v=qv/t, so the phase t Psi(u)-q u is real on this path. Its real part is

    E(v,t)=t/e-t A exp(w)+q(2h-1-w).                     (6)

Indeed Re Psi(u)=1/e+exp(-h+w)(-U+w cos v), and t exp(-h+w)w cos v=q h.

**Contour justification.** For q>0 the path s(v)=Psi(u(v)) starts at a positive real point and lies in the upper half-plane for 0<v<pi; it has imaginary coordinate qv/t and real part tending to -infty at v->pi, since A tends to infinity, w tends to zero, and (6) holds. The principal inverse Phi(s(v)) is u(v): this is true at v=0, and the continuous curve is a local inverse everywhere since Psi'(u)=u exp(u-1) is nonzero along it. Uniqueness by continuation in the upper half-plane proves the claim. In the upper half-plane deform the upper cut path from 0 to -infty into this path. More explicitly truncate at v=b<pi, connect the terminal s(b) vertically to its real part on the cut, and connect the initial points on the nonnegative real axis. The integrand e^(ts)B_p(s) is analytic in the upper half-plane. The real-axis initial segment has real integral, with the integrable inverse-square-root singularity at zero. The terminal vertical segment tends to zero because its height is bounded by q pi/t, Re s(b)->-infty, and B_p is uniformly bounded there. The upper cut integral, interpreted as a boundary limit, thus has the same imaginary part as the new path. This uses path independence in the upper half-plane and does not require the real coordinate of the new path to be monotonic. For q=0 the new path is the cut itself.

By (4), b_p is 1/pi times the imaginary part of the upper cut integral oriented from zero toward negative infinity. Under s=Psi(u),

    exp(ts) B_p(s) ds = exp(t Psi(u)-q u) du/e.

Because its exponential is positive real on the new curve, its imaginary part is exp(E) dv/e. Hence the exact positive density formula is

    b_p(t)= (1/(pi e)) integral_0^pi exp(E(v,t)) dv > 0.    (7)

This proves positivity even in the multiple-lobe range. The integral is finite: near v=0 the integrand is finite; near pi, the negative term -t A exp(w) dominates, with q h nonpositive and w bounded.

By (4) for p=0 and lambda'=A J,

    b_0(t)= (1/pi) integral_0^pi A exp(-lambda t) dv.

Define F(w)=(1-exp(-w))/w, with F(0)=1. From (5)-(6),

    E+t lambda=q(2h-1-w-U^2 F(w)).

Thus with mu_t the probability measure on v in (0,pi) proportional to A exp(-t lambda)dv,

    H_p(t)= e^(-1) E_{mu_t} K(v,t),
    K(v,t)= A^(-1) exp(q(2h-1-w-U^2 F(w))).              (8)

For q=0, K=1/A. In what follows q>0 unless stated otherwise. The positive kernel K is bounded for each t: 2h-1<=1, w>=0, F>=0, A>=1/e, so K<=e^(q+1).

## 4. Two monotonicity properties of the positive kernel

We prove both:

* For fixed t, K decreases with v (equivalently with y=t lambda).
* For fixed y=t lambda>0, K increases with t (equivalently decreases with v when t=y/lambda(v)).

We use U'/U=k>0, h'=(h-U^2)/v<0, k+h'=(1-U^2)/v<0, L'=J, and

    F(w)=integral_0^1 exp(-w a) da,
    0<-F'(w)<=1/2, -w F'(w)=F(w)-exp(-w)<=F(w).

At fixed t, (5) gives w'=w(k+h')/(1+w)<0. Differentiating the logarithm in (8) gives

    (log K)'=q(2h'-w'-2k U^2 F-U^2 F' w')-J.

The last product in parentheses is nonpositive, and 2h'-w'<=h'-k<0. Hence (log K)'<0. For q=0 the derivative is -J<0.

Now fix y>0. Write d=lambda/A=1-exp(-L), M_L=d'/d=J/(exp(L)-1)>0. Then w exp(w)=q U^2 d/y, so w'=w(2k+M_L)/(1+w)>0. The same logarithmic derivative formula applies. If U^2<=2, the terms -w'-U^2 F'w' sum to a nonpositive quantity, and all other terms give negativity. If U^2>2, the inequality -w F'<=F gives

    -U^2 F'w' -2k U^2 F
        <= U^2 F[(2k+M_L)/(1+w)-2k]
        <= U^2 M_L.

It suffices to show U^2 M_L <= -2h'. Put m=U^2 and u0=1-h. Since J=(m-1+2u0)/v, the required inequality is equivalent to

    exp(L)-1 >= m(m-1+2u0)/(2(m-1+u0)).                 (9)

By Euler's sine product, u0=2 sum_{n>=1} x_n/(1-x_n), log U=sum_{n>=1} -log(1-x_n), x_n=v^2/(pi^2 n^2). Since x/(1-x)>=-log(1-x) for 0<=x<1, u0>=2 log U=log m. Thus exp(L)=U exp(u0)>=m^(3/2). If h>=0, u0<=1 and the right side of (9) is at most (m+1)/2 (it is increasing in u0). For m>=2, m^(3/2)-1>(m+1)/2. If h<0, v>pi/2 and m>pi^2/4>9/4; the right side of (9) is less than m, whereas m^(3/2)-1>=m for m>=9/4. This proves (9). Consequently the logarithmic derivative at fixed y is strictly negative. Since v is strictly decreasing with t for fixed y, both claimed properties of K hold. The case q=0 again follows directly from K=1/A.

## 5. Spectral elasticity: exact positive polynomial certificate

For a fixed t, under mu_t the scaled variable Y_t=t lambda has density proportional to exp(-y)rho_0(y/t) on y>0. We prove that Y_t is stochastically decreasing in t by establishing the following strict geometric convexity:

    lambda -> lambda (d/d lambda) log rho_0(lambda) is increasing.     (10)

Use u=1-v cot v>0 and r=v^2, S=r+u^2, J=S/v, L=log(eA). This r is only a local variable, unrelated to r0 of section 1. Write delta=v d/dv. Elementary differentiation gives

    delta u=S-u,
    delta S=2(1+u)S-4u^2,
    delta L=S,
    J'=[(1+2u)S-4u^2]/r.

Let a1=(1+2u)S-4u^2 and d=1-exp(-L). Because rho_0=1/(pi J) and lambda'=A J,

    -lambda (d/d lambda) log rho_0 = d J'/J^2 = d a1/S^2.

Furthermore delta(d a1/S^2) has the sign of

    a1 S^2 - (exp(L)-1) N,

where

    N=2 a1 delta S - S delta a1
     =2[-S^3+2S^2 u^2+8S^2 u+S^2-12S u^3-14S u^2+16u^4].

We prove strict negativity by exact algebra, without numerical trig bounds or a grid of v.

From the cotangent partial fraction formula (or the differentiated Euler sine product),

    u=2 sum_{n>=1} r/(pi^2 n^2-r),
    r/3 <= u <= r/[3(1-r/pi^2)].

Using pi^2>9 gives the strict enclosure for 0<v<pi:

    9u/(u+3) < r < 3u.                                  (11)

Also the Euler product for U=v/sin v has a nonnegative power series in r with coefficients 1,1/6,7/360 at orders 0,1,2. Thus

    exp(L)-1 = U exp(u)-1 >= E,
    E=(1+u+u^2/2+u^3/6+u^4/24)(1+r/6+7r^2/360)-1.

It is enough to prove N>0 and P=8640(E N-a1 S^2)>0 throughout (11). The following polynomial certificate proves both. Introduce T>=0 and set

    D_*=(u+3)(1+T),
    R_*=u(9(1+T)+3uT),
    r=R_*/D_*.

This maps T in (0,infty) bijectively onto (11) for every u>0. Expand D_*^3 N(u,R_*/D_*) and D_*^5 P(u,R_*/D_*). The resulting integer-coefficient polynomials have the following coefficient arrays (row i gives coefficients of u^i T^j for increasing j; unlisted rows are zero):

    N: j=0..3
    i=2: 486,1458,1458,486
    i=3: 648,2268,2592,972
    i=4: 324,1566,2214,972
    i=5: 162,810,1098,450
    i=6: 72,234,342,126
    i=7: 6,78,120,48
    i=8: 10,36,42,16
    i=9: 2,6,6,2

    P: j=0..5
    i=4: 19210608,83455920,141717600,116523360,45664560,6613488
    i=5: 39575952,200399184,397439136,385681824,182763216,33697296
    i=6: 38403720,249440472,586640880,645917328,337655304,67342104
    i=7: 31807728,224182080,578791008,698906880,399130416,86640192
    i=8: 20984994,153727146,424774692,553024260,341089866,80098146
    i=9: 11197440,86088096,248285736,338320152,218752488,53827416
    i=10: 5350860,40623930,117311652,161950752,106757352,26763534
    i=11: 2162430,15700770,44449236,61149060,40558374,10238562
    i=12: 692928,4880250,13571226,18584694,12397536,3155922
    i=13: 177210,1217070,3350304,4600296,3108582,805122
    i=14: 33966,227412,636732,896130,623016,166770
    i=15: 2934,25794,81594,124650,91890,25974
    i=16: 0,1116,5598,10476,8622,2628
    i=17: 0,0,126,378,378,126

Both are strictly positive for all u>0,T>=0. The expansions are reproduced by [exact SymPy checker](../sims/ramanujan-critical-elasticity-agent6.py), using integer arithmetic throughout. Local replay output:

    N degree (9, 3) nonzero coefficients 32 minimum 2
    8640P degree (17, 5) nonzero coefficients 81 minimum 126

This completes (10), as lambda is increasing with v. The sign is strict on the full spectral interval; there are no limiting-grid or rounding assumptions.

## 6. Global likelihood-ratio monotonicity

For t2>t1>0, the ratio of the density of Y_{t2} to that of Y_{t1}, up to a positive constant, is rho_0(y/t2)/rho_0(y/t1). Its derivative with respect to log y in logarithmic scale is

    [lambda (log rho_0)'(lambda)]_{lambda=y/t2}
    -[lambda (log rho_0)'(lambda)]_{lambda=y/t1} <0

by (10). Thus Y_{t2} is stochastically smaller than Y_{t1}: the density ratio is decreasing, so after normalization the densities have at most one crossing, from larger to smaller. Equivalently, expectations of any bounded decreasing function are larger for Y_{t2}.

Write K_t(y)=K(v(lambda=y/t),t). Section 4 proved that K_t is decreasing in y for every fixed t, and K_{t2}(y)>=K_{t1}(y) pointwise whenever t2>t1. Consequently

    e H_p(t2)=E[K_{t2}(Y_{t2})]
       >= E[K_{t1}(Y_{t2})]
       >= E[K_{t1}(Y_{t1})]=e H_p(t1).

This proves H_p nondecreasing for every p>=1. All expectations exist since the kernel is bounded by e^(q+1). Section 2 covers the rest. In particular no restriction on p=x/z remains.

## 7. Stieltjes quotient and degenerate cases

We include the standard quotient argument to complete the theorem. Let f_0 and f_x be the auxiliary probability densities (3), with finite moments, and set S_i(w)=integral f_i(t)/(w+t)dt. Since f_x/f_0 is nonnegative nondecreasing, symmetrization gives

    Im(S_x conjugate(S_0))
      = (Im w)/2 integral integral
        [(f_x(t)/f_0(t)-f_x(v)/f_0(v))(t-v) f_0(t)f_0(v)]
        /[|w+t|^2 |w+v|^2] dt dv >=0

in the upper half-plane. S_0 has strictly negative imaginary part there and has no zeros on the cut plane. The ratio S_x/S_0 is a nonnegative Pick function (positive on the positive real axis). By the standard characterization of complete Bernstein functions (Schilling, Song & Vondracek, Bernstein Functions, Theorem 6.2), S_x/(w S_0) is a Stieltjes function. Since S_x/S_0->1 as w->positive infinity, its representing measure (including a possible atom at zero) is a probability measure and there is no additive constant term.

The full finite-moment expansions of S_x,S_0 at positive infinity and (1) show that the coefficients of S_x/(w S_0) are (-1)^n F_n at w^(-n-1). To recover actual moments, assume moments through n-1 are known, subtract their expansion terms from the Stieltjes transform, and multiply the signed remainder by w^(n+1). This equals the integral of w t^n/(w+t) against the representing measure, so monotone convergence as w->infinity proves its nth moment is finite and equals F_n. This proves the claimed representation. Arbitrary-index Hankel total nonnegativity follows by integrating the product of two generalized Vandermonde determinants (Andreief identity); both determinants are nonnegative on ordered nonnegative nodes.

If a=0, the recurrence gives F_n=product_{j=0}^{n-1}(x+jz), gamma moments for positive x,z, point masses otherwise. If x=0, F_n=0 for n>=1. For a>0,z=0, u(s)=(sqrt(1+2as)-1)/a; the auxiliary densities are

    f_0(t)=(2 pi a t)^(-1/2)exp(-t/(2a)),
    f_x(t)=exp(x/a-x^2/(2at)) f_0(t).

These have transforms G_x(s) by the standard Gaussian integral integral_0^infty t^(-1/2)exp(-b t-c/t)dt=sqrt(pi/b)exp(-2sqrt(bc)), and the ratio is nondecreasing. All their moments are finite, so the same quotient argument proves the z=0 boundary. This covers all degenerate cases.

## 8. Scope, evidence and next decisions

The theorem completes the exact numerical natural-affine parameter region requested in Issue #1195, including x>2z; the region is the entire nonnegative orthant. The proof does not show coefficientwise positivity for the mild affine family or the formal q-integer family with independent ordinary-Pascal parameters. No original verified-problem count increment is proposed. Agent36 supplied the killed-walk quotient, original transform, and initial spectral crossing result. The critical scaling and compact extension are in our [earlier checkpoint](ramanujan-affine-open-extension-agent6.md). New substantive steps here are the positive phase-contour deformation, the double kernel monotonicity, the global spectral elasticity certificate and their stochastic-order combination.

Independent review should reconstruct the contour orientation/deformation, exact elasticity identity and polynomial enclosure, monotonicity at fixed y, and the formal-to-actual moment quotient. The checker has been executed locally with exact integer symbolic expansions; no Lean check is claimed. Literature priority for the new combination is not established. The principal Lambert branch and complete Bernstein function characterization are standard analytic tools, not claimed novel.
