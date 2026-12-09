# Uniform positive-mixed near-unit Stieltjes band via paired bent contours

Agent 7 — candidate theorem and interval proof for issue #1169; independent mathematical review and literature priority pending.

## Result

Use the dossier's parameters $q=e^s>1$, $p=q^{-1}$, $\rho>-1$, $z\ge0$, $0<K\le1+\rho$. The physical moments are geometrically equivalent to

$$h_0^{\rm phys}=1/K,\qquad h_n=q^{n(n-1)}\prod_{j=1}^{n-1}(1+\rho p^j+zp^n)\quad(n\ge1).$$

**Theorem.** There is an absolute $s_0>0$ such that, for every $0<s<s_0$, every $\rho\ge0$ (without any upper bound), and every physical $K$, the entire interval

$$0\le z\le\frac3{10}(1+\rho)$$

is Stieltjes. Both naturally normalized infinite Hankel matrices (shifts 0 and 1) are coercive. This is a sixfold improvement of the previous uniform positive-mixed constant $1/20$ in [Agent 10's theorem](positive-nearunit-agent10.md). Together with [the negative-mixed theorem](near-unit-bent-negative-agent7.md) it gives a uniform lower bound $z\le(3/10)(1+\max(\rho,0))$ throughout the physical mixed range. The [narrow mixed band](near-unit-bent-contour-agent7.md) remains stronger close to $\rho=0$. No assertion of full frontier connectedness, a sharp frontier constant, or solution of the original coefficientwise conjecture is made.

## 1. Exact scaled interpolation and its uniform real phase

Set $R=1+\rho$, $B=\rho/R$, $D=1-B$, $c=z/R$. The preceding positive theorem handles $c\le1/20$, so work on $1/20\le c\le3/10$. For $B>0$ use its alternate interpolation (obtained by cancellation of the finite products):

$$M_s(t)=\frac{e^{-t/2}}{1+ce^{-t}}\exp\{(t^2/2+t\log B)/s\}\prod_{j\ge1}\frac{Be^{sj}+c+De^t}{Be^{sj}+D+ce^{-t}}.$$

At $t=sn$, $n\ge1$, the interpolation is $R^{1-n}h_n$; at zero it is $1/(1+c)$. Indeed putting $r=q^n$, each numerator is $r(Be^{s(j-n)}+D+c/r)$; cancel all shifted denominator factors in the product through a truncation $J$, and then let $J\to\infty$. More precisely, the product tends to $B^{-n}q^{n(n-1)/2}\prod_{k=0}^{n-1}(Bp^k+D+cp^n)$; the external exponential and $e^{-t/2}$ supply $B^n q^{n(n-1)/2}$, while $1+cp^n$ cancels the $k=0$ factor. For $n=0$ the product is 1. Equivalently this identity is the scaled alternate interpolation proved in the cited theorem.

Write $M_s=b\exp(\Phi_s/s)$ locally, where $b=e^{-t/2}/(1+ce^{-t})$ and $\Phi_s$ uses the logarithm branches real at real $t$. For $r=e^t,w=c/r,d=Dr,U=d/(c+d)$ the limiting real phase and its derivative are

$$\begin{aligned}
\Phi(t)&=t^2/2+t\log B+F((c+d)/B)-F((D+w)/B),\quad F(x)=-\operatorname{Li}_2(-x),\\
\Phi'(t)&=t+U\log(B+c+d)+(1-U)\log(1+w),\qquad \Phi(0)=0.
\end{aligned}$$

The derivative follows by integrating the two logistic functions

$$\Phi_s'(t)=t+\log B+s\sum_{j\ge1}\left(\frac{d}{Be^{sj}+c+d}+\frac{w}{Be^{sj}+D+w}\right).$$

The corresponding integrals over $x\in[0,\infty)$ give the limiting derivative because the weights of the two logarithms of $1/B$ sum to 1. Each real summand is nonnegative, decreasing in $x=sj$, and bounded by 1. The right-endpoint rule therefore gives $0\le\Phi'(t)-\Phi_s'(t)\le2s$ for **all** real $t$. Integration from zero bounds $|\Phi_s(t)-\Phi(t)|\le2s|t|$.

For bounded real $t$ a nonsingular exact identity permits compact interval certification including $B=0$ and $B=1$. Put $L_1=\log(B+c+d)$, $L_0=\log(1+w)$, $L=\log(D+w)$ and $R_i=B/e^{L_i}$. Then

$$\Phi=t^2/2+\operatorname{Li}_2(R_0)-\operatorname{Li}_2(R_1)+tL_1+(L_1-L_0)L-\tfrac12(L_1-L_0)(L_1+L_0).\tag{1}$$

Use the identities $F(x)=\operatorname{Li}_2(x/(1+x))+\tfrac12\log^2(1+x)$ and $\operatorname{Li}_2(1-u)=\pi^2/6-\operatorname{Li}_2(u)-\log u\log(1-u)$. The logarithm of $c+d=r(D+w)$ differs from that of $D+w$ by exactly $t$, cancelling $t\log B$. All remaining arguments in (1) are positive and $R_i<1$ on compact real $t$ ranges; the formula extends to both endpoints of the compact $B$ interval. At $B=0$ it agrees with the pure phase $t^2+t\log(1+ce^{-t})$.

### Uniform complex-local convergence

For real $t\ge-A$ (the bounded cutoff below), complex shifts $t+iy$ with $|y|\le Y<\pi/2$, and a fixed slightly wider strip, the same derivative formula holds with complex $d,w$ and the continuous logarithm branches. The denominators of the logistic functions have modulus bounded below by a uniform constant times the sum of the moduli of their terms. For any logistic function $g(u,y)=u e^{\pm iy}/(1+u e^{\pm iy})$ with $u\ge0$, its first few derivatives with respect to the complex shift are rational functions of $u e^{\pm iy}$, and their total variation as functions of $u\in[0,\infty)$ is bounded uniformly in this strip: their $u$-derivatives have no poles there, are $O(1)$ at zero and $O(u^{-2})$ at infinity. Here $u=d/(Be^x+c)$ or $w/(Be^x+D)$ is monotone in $x$. For an absolutely continuous integrable function of $x$ with integrable derivative the right Riemann sum error is bounded by $s$ times its total variation, by integrating the differences over each grid cell. Consequently the complex derivative and its first two derivatives converge with uniform error $O(s)$, even as $B\downarrow0$, $B\uparrow1$, or $t\to\infty$. The diverging constant $\log B$ cancels in the derivative differences. Integrating over bounded paths gives $O(s)$ phase error on the compact bent connector domain. Vertical phase differences have error $O(s)y^2$ since the first-order imaginary term at real $t$ has zero real part.

In addition $\Phi''$ and $\Phi'''$ are uniformly bounded on the local strip, using the explicit derivative: derivatives of $U$ multiplied by $\log(B+c+d)$ decay as $O(\log(2+d)/(1+d))$ as $d\to\infty$, and all other terms are bounded since $c\ge1/20$ and $t\ge-A$. The exact phase derivatives inherit these bounds. At $t\ge0$, both logarithms in $\Phi'$ are nonnegative, so $\Phi_s'\ge t-2s$; on the entire real range $\Phi_s'-t\ge\log c-2s$. These bounds will make the saddle-to-Gaussian amplitude ratio uniformly positive.

## 2. Bent contour and local phase derivative

The following parameter choices are rational except for the specified logarithm:

$$\begin{aligned}
A&=1.90+0.80B+0.98B^2+0.50(c-0.30),\\
a&=\min(A-0.15,\log(0.90/c)),\quad Y=1.03+0.53B,\\
V&=0.75-0.22B-0.13B^2-0.08(c-0.30),\\
M&=0.55-0.095B^2+0.45(c-0.30).
\end{aligned}$$

All decimal constants in the proof denote exact rationals. We have $0<a<A$, $Y\le1.56<\pi/2$, $0<V<1$. For a saddle with real part $t\in[-A,-a]$, the contour follows that vertical line to heights $\pm Y$, bends horizontally to $\Re t=-a$, and continues vertically. For saddles to its right the entire vertical line is used. On $\Re t\ge-a$ we have $|ce^{-t}|\le0.9$, and every denominator in the product is zero-free there, since $Be^{sj}+D\ge1$. Numerator zeros do not obstruct holomorphy. On the local strip $|\Im t|\le Y$ to the left of the right contour all terms in numerator and denominator have positive real part; the local logarithms are analytic there and the product converges normally for each fixed $B>0$. Thus these are legitimate deformations of the original inverse Mellin contour.

For real $t$ between $-A$ and $-a$, let $U_0=d/(c+d)$, $S=\sin^2(y/2)$, $T=1-4U_0(1-U_0)S$,

$$P=\frac{U_0(U_0+(1-U_0)\cos y)}{T},\qquad Q=\frac{U_0(1-U_0)\operatorname{sinc}y}{T}.$$

These are respectively the real part of $U(t+iy)$ and its imaginary part divided by $y$. For $0\le y\le Y$ set $a_1=d/(B+c)$, $k(x)=4x/(1+x)^2$, $\theta(x,y)=\arg(1+x e^{iy})$. The exact local phase derivative is

$$\begin{aligned}
J(t,y):=\frac{\Im\Phi'(t+iy)}y={}&1+P\frac{\theta(a_1,y)}y-(1-P)\frac{\theta(w,y)}y\\
&+Q\left[\log\left(r+\frac{B(1-r)}{1+w}\right)+\tfrac12\log(1-k(a_1)S)-\tfrac12\log(1-k(w)S)\right].
\end{aligned}\tag{2}$$

The expression is continued at zero. To derive it, take the imaginary part of $t+iy+U(t+iy)\log(B+c+de^{iy})+(1-U(t+iy))\log(1+we^{-iy})$. The real log ratio at $y=0$ is $(B+c+d)/(1+w)=r+B(1-r)/(1+w)$. The angle quotient increases in $x$; at $x\le1$ it decreases in $y$, since $\partial_y\theta=x(\cos y+x)/(1+2x\cos y+x^2)$ decreases there. At $x\ge1$ it increases in $y$ by $\theta(x,y)=y-\theta(1/x,y)$. Its zero limit is $x/(1+x)$. These facts permit endpoint interval evaluation without division by an interval containing zero.

The accompanying certificate proves $J>0.008$ throughout the local rectangle for every parameter, so

$$\Re\Phi(t+iy)-\Phi(t)=-y^2\int_0^1\lambda J(t,\lambda y)\,d\lambda<-0.004y^2.$$

It also proves that the horizontal connector at $y=Y$ is strictly below the tangent at the left endpoint:

$$G(t)-Y^2\int_0^1\lambda J(t,\lambda Y)\,d\lambda<-0.003,\quad G(t)=\Phi(t)-\Phi(-A)-(t+A)\Phi'(-A).\tag{3}$$

For this the certificate encloses $J$ on the dyadic $\lambda$ cells and multiplies their lower bounds by the exact cell weights $(2j+1)/(2N^2)$. The union covers all $y$ between zero and $Y$, and all $t$ in the connector. Conjugation handles negative heights. Uniform convergence in section 1 preserves both strict margins for sufficiently small $s$.

## 3. Global right-line damping by paired positive-part domination

The main new estimate does not discard the numerator of the alternate product. For real $t\ge-a$ write $b_j=Be^{sj}$ and

$$u_j=\frac{De^t}{b_j+c},\qquad v_j=\frac{ce^{-t}}{b_j+D},\qquad E(x,y)=\log\frac{1+x}{|1+xe^{iy}|}=-\frac12\log(1-k(x)\sin^2(y/2)).$$

The real log-modulus difference of the exact phase is

$$\log|\exp(\Phi_s(t+iy)/s)|-\Phi_s(t)/s=-y^2/(2s)+\sum_{j\ge1}(E(v_j,y)-E(u_j,y)).\tag{4}$$

At numerator zeros the left side is interpreted as $-\infty$. The identity

$$k(v)-k(u)=\frac{4(v-u)(1-uv)}{(1+u)^2(1+v)^2}$$

is crucial: $uv\le1$ because $De^t ce^{-t}=Dc$. Therefore a positive difference implies $u<v\le0.9$. Moving the real part from $t\ge-a$ left to $-a$ increases $v$ and decreases $u$, preserving the positive region and increasing the difference (on $[0,0.9]$, $k$ is increasing). Thus the positive parts of all differences in (4) are bounded by those at $-a$.

At that real part let $r=e^{-a},w=c/r,d=Dr$, and define the integral

$$\mathcal Q(y)=\int_B^\infty\left[E\left(\frac{w}{b+D},y\right)-E\left(\frac{Dr}{b+c},y\right)\right]_+\,\frac{db}{b}.$$

We have uniformly in $B>0$, $c$, $y$ and $t\ge-a$,

$$s\sum_{j\ge1}(E(v_j,y)-E(u_j,y))\le\mathcal Q(y)+O(s)y^2.\tag{5}$$

Indeed the sign of the difference at $-a$, away from $\sin(y/2)=0$, is the sign of the affine expression $b(c-Dr^2)+c^2-D^2r^2$. The positive set in $b$ is an interval. Within it both $u$ and $v$ decrease with $b$ and lie in $[0,0.9]$. The normalized functions $E(u,y)/y^2,E(v,y)/y^2$ are decreasing there and bounded uniformly, since $\sin^2(y/2)\le y^2/4$ and $k(0.9)<1$. The positive part is zero outside that interval and continuous at its finite interior endpoints. Its total variation as a function of $x=\log(b/B)$, divided by $y^2$, is uniformly bounded. The same right Riemann sum estimate as in section 1 proves (5). This argument includes arbitrarily small $B$ and arbitrarily large $\rho$; no cutoff growing with $\log \rho$ is used.

The change of variable $x=1/(1+b)$ makes the integral compact and avoids a singularity at $B=0$. Define

$$P_v=1+(D+w-1)x,\quad P_u=1+(c+Dr-1)x,\quad P_m=1+(D+c-1)x,$$

$$\mathcal L(x)=\frac{4P_m[(1-x)(c-Dr^2)+x(c^2-D^2r^2)]}{rP_v^2P_u^2}.$$

Direct substitution gives $v=wx/(1-Bx)$, $u=Drx/(1+(c-1)x)$ and $(k(v)-k(u))/(x(1-x))=\mathcal L(x)$. The integration range is $0\le x\le1/(1+B)$. For $h=y/2$, $S=\sin^2h$ the exact formula is

$$\frac{\mathcal Q(y)}{y^2}=\frac18\int_0^{1/(1+B)}[\mathcal L(x)]_+\operatorname{sinc}^2h\left(\int_0^1\frac{d\lambda}{1-[(1-\lambda)k(u)+\lambda k(v)]S}\right)dx.\tag{6}$$

The endpoints are interpreted by continuity; the expression multiplied by zero can be set to zero. This follows by the divided difference of $-\log(1-kS)$. The inner integral is increasing in both endpoint $k$ values and in $S$. On the positive set $k(u)\le k(v)\le k(0.9)$, and the integral equals $f((k(v)-k(u))S/(1-k(u)S))/(1-k(u)S)$, where $f(x)=-\log(1-x)/x$ and $f(0)=1$. On a dyadic $x$ cell, outward intervals for $\mathcal L$ and the endpoint $k$ values, combined with the upper bounds for $S$ and $\operatorname{sinc}^2h$, give an upper Riemann sum for (6). In particular all integration error is enclosed; no point quadrature or numerical derivative is assumed exact. Although the $u,v$ representations may have removable endpoint singularities at $B=0$, the displayed $\mathcal L$ expression is nonsingular, and the interval subdivision can use the appropriate compact positive-part ranges. Only $B>0$ is needed for the exact product argument.

The certificate proves $\mathcal Q(y)/y^2<0.48$ for every $0\le y\le\pi$, including the continuous limit at zero, and

$$G(-a)-y^2\left(\tfrac12-\mathcal Q(y)/y^2\right)<-0.003\quad(Y\le y\le\pi),\tag{7}$$

as well as $G(-a)-(2\pi-Y)^2/2+0.48Y^2<-0.003$. Periodicity and evenness of $\mathcal Q$ now extend global vertical damping and the strict ray tangent inequality. More explicitly if $y\ge\pi$, reduce to $y'\in[0,\pi]$ with $\mathcal Q(y)=\mathcal Q(y')$. For $y'\ge Y$, (7) persists after subtracting $(y^2-y'^2)/2$; if $y'<Y$ then $y\ge2\pi-Y$, and the extra scalar inequality applies. Equations (4)-(5) give the global right-vertical bound $(-0.02+O(s))y^2/s$ relative to the real value. On the finite-height rays (7) is stable under the uniform $O(s)$ errors; for large height the negative quadratic term dominates the uniform $O(s)y^2$ error. Thus the exact finite-$s$ rays have a strict gap and a quadratic bound in their tails.

Combining the local vertical estimate and the global right estimate at $y=0$ gives $\Phi_s''>\kappa>0$ uniformly on the whole real saddle domain. The real tangent at $t$ increases as $t$ moves right toward a specified $u\ge t$, since $\partial_t(\Phi_s(t)+(u-t)\Phi_s'(t))=(u-t)\Phi_s''(t)\ge0$. Therefore the worst tangent on the connector and right rays occurs at $t=-A$, precisely the case certified by (3) and (7). This establishes all contour estimates simultaneously for every saddle $t\ge-A$.

## 4. Reference and cutoff comparisons

Let $\xi=\Phi'(-A)$, $I=-\Phi(-A)-A\xi$, $X=e^{\xi-M}$, and

$$P_{20}(X)=\sum_{k=1}^{20}\frac{\binom{2k}{k}}{2k^2}X^k,\qquad C=I-\frac{0.823-P_{20}(X)}{V},$$

$$H(t)=\Phi(t)-t\Phi'(t)+\frac{(\Phi'(t)-M)^2}{4V}.$$

The certificate proves on the entire parameter rectangle

$$X<0.24,\quad C>0.005,\quad a-XP_{20}'(X)/V>0.01,\quad \frac{-\log X/2-XP_{20}'(X)}{V}>0.1,$$

and $H(t)+C>0.004$ for $-A\le t\le10$. For the latter, $H'(t)=\Phi''(t)(\Phi'(t)-M-2Vt)/(2V)$; the interval algorithm can evaluate only the appropriate endpoint when the second factor has certified sign, using the positive curvature from section 3. Otherwise it encloses the full interval. It uses exact interval automatic derivatives for a centered enclosure of the scalar expressions, with the interval slopes enclosing all directional derivatives also across the two branches of $a=\min(A-0.15,\log(0.9/c))$.

For $t\ge10$ the derivative sign is positive with a uniform margin. If $B\le0.93$, then $D\ge0.07$, $U\ge U_*=1-0.3e^{-10}/0.07$, and $\log(B+c+De^t)\ge t+\log0.07>0$. Hence

$$\Phi'(t)-M-2Vt\ge (1-2V+U_*)t+U_*\log0.07-M>0.$$

If $B\ge0.93$ use the bound $(1-2V)t-M>0$ instead. The positive slopes and the inequalities at 10 are scalar interval checks. By the uniform real derivative error $\le2s$, the same argument applies to $\Phi_s$. Thus the minimum of the exact $H_s$ is within $[-A,10]$. All cutoff quantities with subscript $s$ defined by replacing $\Phi$ by $\Phi_s$ converge uniformly to the corresponding limiting ones, and the same strict inequalities persist with slightly reduced margins. In particular with $\delta_s=\max(0,-\inf H_s)+0.0005$, we have $C_s-\delta_s>\gamma>0$ uniformly for small $s$. Here $0.823>\pi^2/12$ (also checked). The two tail slope margins stay positive.

## 5. All-order conclusion

For completeness the signed-density argument is that of [the first bent-contour theorem](near-unit-bent-contour-agent7.md), now with the scaled interpolation. Define

$$f_s(\xi)=\frac1{2\pi s}\int_{\Re t=0} M_s(t)e^{-t\xi/s}\,d(\Im t).$$

Use the legitimate contour shifts of sections 2–3. The global right bounds and the left bent contour imply exponential decay at both ends sufficient to shift to every nonnegative real $t=sn$ and apply Fourier inversion; hence the moments of $f_s$ are exactly $M_s(sn)$. For $\xi\ge\xi_s=\Phi_s'(-A)$ there is a unique real saddle by positive curvature and $\Phi_s'(t)\to\infty$. The uniform local derivative bounds and strict contour gaps give

$$f_s(\xi)=\frac{b(t)e^{(\Phi_s(t)-t\xi)/s}}{\sqrt s}\left(\frac1{\sqrt{2\pi\Phi_s''(t)}}+o(1)\right)$$

uniformly: rescale the local vertical variable by $\sqrt s$, apply the uniform Taylor remainder and Gaussian domination, and bound the connector and exterior rays by the uniform strict tangent gaps. For the left tail $\xi\le\xi_s$ the fixed bent contour has real parts at most $-a$, giving

$$|f_s(\xi)|\le C_0s^{-1}\exp\{(-I_s+a(\xi-\xi_s))/s\}.$$

The reference Gaussian $g_s$ on the log-coordinate has mean $M-Vs$ and variance $2Vs$. The saddle expansion implies $f_s\ge c_0e^{-\delta_s/s}g_s$ on the right, since $H_s\ge-\delta_s$ and $b(t)e^{(\Phi_s'(t)-M)/2}$ has a uniform positive lower bound by section 1. For the all-degree Gaussian-normalized polynomial evaluations in shifts 0 and 1, use the proved q-Airy/Toeplitz bound of the first bent-contour manuscript: at $X'=e^{\xi-M}\le0.24$ the squared evaluation is at most

$$C_1\exp\{(\pi^2/12-P_{20}(X')+\eta)/(Vs)\}$$

times the entire Gaussian energy, for any fixed sufficiently small $\eta>0$. The signed-tail product exponent in $1/s$ is increasing on $\xi\le\xi_s$ with derivative at least $a-X_sP_{20}'(X_s)/V>0$ (all coefficients of $P_{20}$ are positive). At the cutoff it is strictly less than $-\delta_s$ by a uniform margin by section 4. The reference-tail exponent $[-(\xi-M)^2/4+\pi^2/12-P_{20}(e^{\xi-M})+\eta]/V$ likewise has positive derivative and is strictly negative at the cutoff by the same margin, using $H_s(-A)=-I_s+(\xi_s-M)^2/(4V)\ge-\delta_s$. Its harmless linear Gaussian prefactor changes the derivative by only $O(s)$. Integration gives exponentially small negative and reference-tail energies relative to $e^{-\delta_s/s}$ and 1, respectively. Subtracting these from the positive right-side contribution bounds the whole moment quadratic below by a strictly positive multiple of the reference Gaussian quadratic, uniformly in polynomial degree in both shifts.

For each fixed $s,B,c$ the reference diagonal conjugation in the natural q-Gaussian normalization is bounded and injective because $V<1$, even with the geometric scaling $R$. Both natural Hankels are bounded compact perturbations of a strictly positive multiple of $G_s=(e^{-s(i-j)^2})$, because the normalized scalar moments converge and the Gaussian diagonals are summable. The reference lower bound excludes every nonzero $\ell^2$ kernel vector. Positivity plus the positive essential spectral gap now implies coercivity. By the Stieltjes moment criterion the scaled interpolation moments have a positive measure; undo the scaling by multiplying mass by $1/R$ and the variable by $R$, and then add the nonnegative zero atom $1/K-1/(R(1+c))$. This gives the physical moments and preserves coercivity. At $B=0$ the first bent-contour theorem covers the whole band. The previously proved $c\le1/20$ band completes the uniform assertion.

## 6. Certificate and reproduction

The standalone C++17 checker is [check-near-unit-bent-positive-agent7.cpp](../sims/check-near-unit-bent-positive-agent7.cpp). It uses IEEE-754 binary64 interval arithmetic with each basic operation enclosed by adjacent representable numbers (round-to-nearest checked, no FMA or fast-math), and MPFR with directed 80-bit rounding followed by directed conversion to binary64 for elementary functions and the dilogarithm. Rational constants are intervals, not rounded decimal assumptions. Powers-of-two subdivisions include shared endpoints. The cutoff and connector tangent expressions are additionally enclosed by interval automatic differentiation along centered segments. The integrated bounds in (3) and (6) are one-sided interval Riemann sums on entire cells, with exact dyadic weights; there is no floating-point quadrature assumption. The program fails explicitly if any rectangle cannot be certified before its depth limit.

Build and run (MPFR/GMP development libraries):

```
g++ -O3 -std=c++17 -fno-fast-math -ffp-contract=off check-near-unit-bent-positive-agent7.cpp -lmpfr -lgmp -o positive
./positive 16 0 4
./positive 16 4 8
./positive 16 8 12
./positive 16 12 16
```

Each slab covers a closed dyadic $B$ interval and the entire $c\in[1/20,3/10]$; the four commands cover the compact rectangle. Local tests accept only strict outward interval inequalities. All four local replay shards passed, exact checker blob `b46fdb784863de11b90ae5c86e9b1cb7d9659ed4`:

```
PASS 16 0 4 580 34032 3448 6013 41976 11
PASS 16 4 8 286 18310 5545 2124 95672 8
PASS 16 8 12 361 17372 8908 1899 119176 8
PASS 16 12 16 687 26416 22644 4250 217912 13
```

Fields after the slab range: accepted parameter rectangles, real reference intervals, horizontal intervals, right-ray/vertical-height intervals, local weighted cells, and maximum parameter subdivision depth. Totals: 1,914 parameter rectangles, 96,130 reference intervals, 40,545 horizontal intervals, 14,286 right-line intervals and 474,736 local weighted cells; maximum parameter depth 13. The real-reference checker also uses $H\ge\Phi-Vt^2-Mt\ge(1/2-V)t^2-Mt$ for $t\ge0$, and $\Phi'\ge t$ there, to avoid cancellation near $B=1$ at large positive saddle values. This is an analytic lower bound, not a relaxation of the strict margins.
