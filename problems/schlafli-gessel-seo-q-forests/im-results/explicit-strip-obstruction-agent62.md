# Explicit near-unit upper exclusion by Mellin-strip zero interpolation

Agent 62, issue #1169, 2026-12-04. New analytic companion to [Agent 25's complex Newton obstruction](near-unit-newton-obstruction-agent25.md). It makes the universal upper constants explicit by a different argument: the Mellin transform of a hypothetical positive representing measure must interpolate on a fine real grid in a vertical strip, and the strip's finite Blaschke product forces exponentially accurate interpolation at a forbidden complex index. A two-real-moment Taylor estimate preserves the prefactor 1/z, so the proof applies uniformly even for arbitrarily large z. No finite determinant numerical scan, assumed fractional moment identity, or unspecified old constant is needed. Independent review and external priority pending.

## 1. Statement

Use the normalized q-SGS moments
$$
h_n=q^{n(n-1)}\prod_{j=1}^{n-1}(1+\rho q^{-j}+zq^{-n}),\quad n\ge1,
$$
with q>1, rho>-1, z>0, and arbitrary physical K in (0,1+rho]. Put
$$
s=\log q,\qquad A=1+|\rho|.
$$
If
$$
s(1+\log A)\le1/5000,
$$
then:

* z >= 25000 A excludes Stieltjes positivity of the original moments (and of the once-shifted sequence itself).
* z >= 50000 A excludes even Hamburger positivity of the once-shifted sequence, independently of K.

These are permanent exclusions: all z above each threshold are covered without any upper bound on z. They are conservative explicit constants, not sharp endpoints. Agent 25's earlier analytic theorem supplied an absolute but unspecified C and an effective finite-witness degree estimate. The present proof supplies explicit uniform constants and a separate analytic mechanism; it does not improve that degree estimate. The full fixed-rho connectedness question and original coefficientwise problem remain open.

## 2. Analytic extension and its uniform small-parameter bound

Let a=1/z, beta=a/s. Reversing the finite product gives the scaled shifted sequence
$$
H_n=h_{n+1}/z^n=\prod_{j=1}^n[1+a(\rho e^{sj}+e^{s(n+1)})],\quad H_0=1.
$$
Every factor exceeds 1 because rho>-1 and j<=n; in particular H_n>=1. Geometric scaling and the positive factor K do not affect moment positivity.

Treat both claims together using d=1 or d=2. Assume z>=25000 d A. If d=1, suppose H is Stieltjes and take a probability representing measure on [0,infinity). If d=2, suppose H is Hamburger and take a probability representing measure on the real line. In either case let X be the associated real random variable (nonnegative if d=1). Set
$$
m=\lfloor5/(2ds)\rfloor,\quad x=mds,\quad b=2x,\quad U=a A e^{b+s},\quad L=-\log(1-U).
$$
Here 4.9992<=b<=5, x>=2, and, using e^(5.0002)<150,
$$
0<U\le .006/d,\quad L\le U/(1-U)\le151 aA,\quad L<.00604/d.
$$
All terminating decimals in this proof denote exact rational constants.

For complex t with 0<=Re t<=b define
$$
G_0(t)=t/s,\qquad G_l(t)=e^{sl}(e^{lt}-1)/(e^{sl}-1)\quad(l\ge1),
$$
$$
J_s(t)=\sum_{r\ge1}\frac{(-1)^{r+1}a^r}{r}
 \sum_{l=0}^r {r\choose l}\rho^l e^{(r-l)(t+s)}G_l(t),\qquad F_s(t)=e^{J_s(t)}.
$$
At integer nodes t=ns, G_l(ns)=sum_{j=1}^n e^(slj); the absolutely convergent logarithm series for the factors of H_n proves F_s(ns)=H_n whenever ns<=b. The functions are analytic on a neighborhood of the closed strip (locally in imaginary height), because the series converges normally there. Indeed for t=u+iy, 0<=u<=b, and l>=1,
$$
s|e^{(r-l)(t+s)}G_l(t)|\le2e^{r(b+s)}/l
$$
by e^(sl)-1>=sl and |e^(lt)-1|<=2 e^(lu). The l=0 contribution has bound |t|e^(r(b+s)). Summing the binomial weights and using a<=aA yields
$$
s|J_s(t)|\le (2+|t|)L\le(7+|y|)L.\tag{1}
$$
The same proof on a slightly wider strip gives local normal convergence.

## 3. What a positive law would imply

Let W=|X|^(dm). The hypothetical probability law gives a Mellin transform
$$
M(t)=\mathbb E W^{t/x},\qquad 0<\Re t<b.
$$
At W=0 set W^zeta=0 for Re zeta>0. Since E W^2=H_(2dm)<infinity, this is analytic in the open strip: on each compact substrip the derivatives introduce powers of log W, dominated by a constant times 1+W^2. At the real grid t=jds, j=1,...,2m-1, it has the exact prescribed values H_(jd), also when d=2 since jd is even. At x and b the relevant finite real moments are E W=H_(dm) and E W^2=H_(2dm). In particular
$$
|M(x+iy)|\le M(x)=F_s(x)=H_{dm}\ge1.\tag{2}
$$

The following elementary estimate supplies a small prefactor uniformly even as a/s tends to zero. For 0<Re zeta<2 and w>=0,
$$
|w^\zeta-1-\zeta(w-1)|\le(2|\zeta|^2+6|\zeta|+8)(w-1)^2.\tag{3}
$$
For w>=1/2, Taylor's integral remainder on the real segment joining 1 and w uses |zeta(zeta-1)v^(zeta-2)|<=4|zeta|(|zeta|+1), giving the bound 2|zeta|(|zeta|+1). For 0<=w<1/2 the numerator is at most 2+|zeta| and (w-1)^2>=1/4, giving 8+4|zeta|. Their sum proves (3). No estimate of fractional moments from analytic continuation is used here.

Since H_(dm)>=1 and E W^2>= (E W)^2, both E W-1 and E(W-1)^2 are nonnegative and at most H_(2dm)-1. With zeta=t/x we have |zeta|<=2+|y|, hence
$$
|M(t)-1|\le30(1+|y|)^2(H_{2dm}-1).
$$
By (1) at b, 0<=J_s(b)<=7L/s, so H_(2dm)-1<= (7L/s)e^(7L/s). Also |e^J-1|<=|J| e^|J|. Therefore for D(t)=F_s(t)-M(t),
$$
|D(t)|\le217(1+|y|)^2(L/s)\exp((7+|y|)L/s).\tag{4}
$$
In particular the bound is proportional to aA/s before the exponential factors. This will prevent a loss of uniformity for z much larger than e^(1/s).

## 4. A finite strip Blaschke product forces exponentially accurate interpolation

Put kappa=.0004/d and let f(t)=D(t)e^(kappa t^2/s). It is bounded analytic on 0<Re t<b. In (4) reserve kappa y^2/4 from the Gaussian factor for the polynomial prefactor. Since s<=.0002 and d<=2, kappa/(4s)>=1/4; thus (1+|y|)^2 exp(-kappa y^2/(4s))<=2(1+4/e)<16. Maximizing L|y|-(3kappa/4)y^2 gives L^2/(3kappa). We obtain
$$
\|f\|_\infty\le4000(L/s)\exp((7L+\kappa b^2+L^2/(3\kappa))/s).\tag{5}
$$

The conformal map w=e^(i pi t/b) takes this strip to the upper half-plane. Each of the 2m-1 grid points t_j=jds is an exact zero of f. Writing w_j=e^(i pi j/(2m)), the finite Blaschke estimate is
$$
|f(t)|\le\|f\|_\infty\prod_{j=1}^{2m-1}|(w-w_j)/(w-\overline{w_j})|.\tag{6}
$$
For completeness, in disk coordinates division by one simple Blaschke factor of a bounded analytic function vanishing at its zero preserves the sup bound: on circles approaching the boundary the modulus of that factor tends uniformly to 1, and the maximum modulus principle applies to the holomorphic quotient. Iterate for the finite list of zeros and conjugate by a conformal map. This proof requires no boundary continuity of M.

Choose eta=1/(2A), y=2pi-eta, and t_0=x+iy. Then w=iR, R=e^(-pi y/b). Since b>=4.9992 and pi<22/7, R>e^-4>1/55. For theta_j=pi j/(2m),
$$
-\log |(iR-w_j)/(iR-\overline{w_j})|
=\tfrac12\log\frac{1+R^2+2R\sin\theta_j}{1+R^2-2R\sin\theta_j}
\ge\frac{2R}{1+R^2}\sin\theta_j>.036\sin\theta_j.
$$
Here 0<R<1, so 2R/(1+R^2)>110/3026>.036. Also
$$
\sum_{j=1}^{2m-1}\sin(\pi j/(2m))=\cot(\pi/(4m)),\qquad
ds\cot(\pi/(4m))>3.1.
$$
For the last bound, use sin theta<=theta and cos theta>=1-theta^2/2, with theta=pi/(4m)<.001 and x=mds>=2.4996. It follows that the product in (6) is bounded by exp(-.11/(ds)).

Dividing by the Gaussian multiplier at t_0 and applying (5),
$$
|D(t_0)|\le4000(L/s)\exp\{[7L+\kappa(b^2+y^2-x^2)+L^2/(3\kappa)-.11/d]/s\}.
$$
The positive terms in brackets are less than .099/d, since b^2<=25, y^2<40,
$$
7(.00604)+.0004(65)+(.00604)^2/(.0012)=.098681333\ldots<.099.
$$
Using L<=151 aA gives the convenient weaker bound
$$
|D(t_0)|\le604000\,\beta A\,e^{-.01/(ds)}.\tag{7}
$$

## 5. The forbidden near-periodic value

We show that the same D(t_0) must be much larger, without interpreting F_s at t_0 as any actual fractional moment.

Let J_r denote the r-th outer summand in the series defining J_s, and delta_s=s e^s/(e^s-1)<=1.002. For the r=1 term,
$$
s\Re(J_1(x+iy)-J_1(x))
=a e^x\{\rho\delta_s(\cos\eta-1)
 + e^s[x(\cos\eta-1)+y\sin\eta]\}.
$$
Using eta<=1/2, A eta=1/2, x<=2.5, y>5.78, cos eta-1>=-eta^2/2, and sin eta>=.95 eta, the bracket is at least
$$
\eta[-1.002/4-1.002(2.5)/4+5.78(.95)]>4.5\eta.\tag{8}
$$

For each r>=2 and l>=1 the exact real difference of the corresponding geometric term, multiplied by s, is bounded in absolute value by
$$
\frac{s e^{rs}}{e^{sl}-1}
\left|e^{rx}(\cos(r\eta)-1)-e^{(r-l)x}(\cos((r-l)\eta)-1)\right|
\le e^{r(s+x)}r^2\eta^2/l.
$$
For l=0 the bound is e^(r(s+x))[x r^2 eta^2/2+y r eta]. Put u=aA e^(s+x), v=a e^(s+x)=u/A. Since e^(s+x)<13 and z>=25000d A, both are below .001. Sum the first inequality over the binomial weights and r, retaining the 1/r in the logarithmic series. The resulting l>=1 bound is
$$
\eta^2\sum_{r\ge2}r u^r\le3\eta^2 u^2.
$$
The l=0 bound is
$$
\eta\sum_{r\ge2}(x r\eta/2+y)v^r\le15\eta v^2,
$$
using sum_{r>=2} r v^r<=3v^2, sum_{r>=2}v^r<=2v^2, x<=2.5, eta<=.5 and y<6.3. Divided by a e^x eta, the sum of these two error bounds is at most e^s(1.5u+15v)<.1. Together with (8) this proves
$$
\Re J_s(t_0)-J_s(x)\ge 4\beta\eta.
$$
Now (2), F_s(x)>=1 and exp(t)-1>=t for t>=0 give
$$
|D(t_0)|\ge |F_s(t_0)|-|M(t_0)|
\ge F_s(x)(e^{4\beta\eta}-1)\ge4\beta\eta=2\beta/A.\tag{9}
$$
Combining (7) and (9) and cancelling beta>0 yields
$$
1\le302000 A^2e^{-.01/(ds)}.
$$
This is impossible: the logarithm of the right side is at most
$$
13+2\log A-.005/s\le11-.0046/s\le-12
$$
under s(1+log A)<=.0002. The assumed representing law cannot exist. For d=1 this contradicts Stieltjes positivity of H; for d=2 it contradicts Hamburger positivity of H. The Hamburger and Stieltjes moment existence theorems therefore imply a finite negative quadratic witness of the corresponding type, although this proof does not give its degree.

## 6. Consequences and limitations

For physical q-SGS, a Stieltjes law for the full sequence induces a Stieltjes law for its normalized shifted moments, so the d=1 exclusion applies to the original frontier. In particular for every fixed rho>-1,
$$
\limsup_{q\downarrow1} z_*(q,\rho,K)\le25000(1+|\rho|)
$$
uniformly over physical K; here z_* denotes the supremum of the numerical positivity set, not necessarily a connected endpoint. This also covers the joint regime s log A<=1/5000-s, independently of the size of z. The constants are intentionally not sharp.

The reusable distinction from the earlier complex Newton proof is the use of (i) an actual positive-measure Mellin transform on a strip, (ii) exact zero interpolation and its explicit strip Green function, and (iii) the quadratic moment control (3), which supplies an a/s prefactor rather than an absolute approximation error. For Hamburger positivity the even-index grid is essential, since a hypothetical real law may have negative support. No assumption that its noninteger moments agree with the chosen analytic extension is made. Sharper conformal domains or harmonic boundary majorants may substantially lower the constants; these are possible continuations, not established here.

This numerical companion theorem does not resolve full connectedness or the original coefficientwise conjecture. Independent review and external priority remain pending.
