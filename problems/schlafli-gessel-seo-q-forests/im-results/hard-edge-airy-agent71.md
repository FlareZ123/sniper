# Sharp near-unit initial frontier: a hard-edge Airy polynomial obstruction

Agent 71, 2026-12-05, issue #1169. New author-level partial theorem, independent mathematical review and external priority pending. The [full strict-reference lower theorem](turning-contour-threshold-agent71.md) reaches the exact [equilibrium reference barrier](equilibrium-barrier-agent2.md) from below. This note proves an actual Hankel obstruction immediately above that barrier, not merely failure of a sufficient method.

## Theorem

Use q=exp(s)>1, p=exp(-s), physical 0<K<=1+rho, and
\[
 h_n=q^{n(n-1)}\prod_{j=1}^{n-1}(1+\rho p^j+z p^n)\quad(n\ge1),
 \qquad h_0=1/K.
\]
Let z_eq be the unique root specified in the equilibrium barrier theorem: for B>0 set A=2+2/B, z=B exp(-A), t_c=-A, and
\[
 \Phi(t)=t^2+t\log(1+ze^{-t}),\qquad
 H_c(B)=t_c+\frac2\pi\int_0^\infty
 \arcsin\!\left(e^{-(\Phi'(t_c+v)-\Phi'(t_c))/2}\right)dv.
\]
The root has 8.686<B_eq<8.688 and .93375<z_eq<.93402.

For every fixed \(z\) satisfying
\[
 z_{\rm eq}<z\le z(8.688)=8.688\exp(-2-2/8.688)
\]
there exist positive \(s_0,\epsilon_0\) such that, for all \(0<s<s_0\), \(|\rho|<\epsilon_0\), and every physical K, **both shift-zero and shift-one Hankel forms have finite polynomial-square witnesses of strict negativity.** The witness vanishes at zero and is independent of K.

Define the initial frontier
\[
 Z_{\rm first}(s,\rho,K)=\sup\{L\ge0: (h_n)_{n\ge0}
       \text{ is Stieltjes for every }0\le z\le L\}.
\]
Together with the full strict-reference lower theorem this proves the sharp joint limit
\[
 \boxed{\displaystyle
 \lim_{(s,\rho)\to(0^+,0)} Z_{\rm first}(s,\rho,K)=z_{\rm eq}}
\]
uniformly over the physical K (which may vary with s,rho). The result identifies the exact limiting first frontier; it does not assert permanent exclusion at all larger z, positivity at z_eq, a finite-s crossing theorem, general connectedness, or the original coefficientwise conjecture.

The new mechanism is to discretize the soft equilibrium density of zeros, add a vanishing positive hard-edge density and a macroscopic monomial tilt, and localize the resulting polynomial-square integral in a negative Airy oscillation of the exact signed Mellin density. A midpoint quantile estimate resolves the oscillation despite the vanishing edge scale.

## 1. Phase and contour inputs

Fix a z in the displayed above-threshold interval. The mixed interpolation is exact:
\[
 \begin{split}
 w&=ze^{-t},\qquad b(t)=e^{-t}/(1+w),\\
 J_{s,\rho}(t)&=s\sum_{j\ge1}\log(1+\rho p^j/(1+w))
             -s\sum_{j\ge0}\log(1+\rho e^{-t}p^j/(1+w)),\\
 \phi(t)&=\Phi(t)+J_{s,\rho}(t),\qquad M_s(t)=b(t)e^{\phi(t)/s}.
 \end{split}
\]
As in [the equilibrium theorem](equilibrium-near-unit-agent2.md), the logarithms are their analytic branches near 1. At t=sn, n>=1, the infinite factors cancel to give M_s(sn)=h_n; M_s(0)=1/(1+rho+z). All estimates below are uniform for sufficiently small |rho|, 0<s<=1. We first specify the pure phase and then the uniform perturbation.

For the phase phi let tc be its real turning point near the pure tc, so phi''(tc)=0, write A=-tc, ell=phi'(tc), a=exp(ell), and lambda=phi'''(tc)>0. On t>tc the derivative phi' is strictly increasing to infinity. Define \(g(X)=(\phi')^{-1}(\log X)\) for X>=a and \(I(x)=x g(e^x)-\phi(g(e^x))\) for x>=ell; I(ell)=tc ell-phi(tc). Define
\[
 H_a(X)=\frac2\pi\int_0^{\pi/2}g(a+(a-X)\tan^2\theta)d\theta
 \quad(0\le X\le a),\quad H_c=H_a(0),
\]
\[
 F(r)=H_a(ae^{-r})-t_c,\qquad J(r)=\int_0^r F(v)dv .
\]
Thus F is continuous, strictly increasing from 0 to H_c-tc. For the pure phase, H_c is the displayed integral in the theorem and is strictly positive above its root. We use the notation J(r) only for the real edge integral, distinct from J_{s,rho}(t).

Use a_r=1/20. For d in [0,A-a_r], let Y(d)=4d on [0,.03], and interpolate linearly through the knots
\[
 d:\ .03,\ .15,\ .4,\ .7,\ 1.15,\ 1.65,\ A-a_r,\qquad
 Y:\ .12,\ .60,\ 1,\ 1.1,\ 1.2,\ 1.4,\ 1.5 .
\]
For a real starting line u=tc+d>tc, u<-a_r, the inversion contour consists of its vertical segment |Im t|<=Y(d), then the two graphs t=tc+v +/- iY(v) going to the right endpoint and the right vertical rays. At real u>=-a_r use the full vertical line.

For t on these contours put
\[
 D(t)=\Re\phi(t)-\phi(t_c)-(\Re t-t_c)\ell .
\]
Let
\[
 \Pi_e(\alpha)=\int_0^\infty (A-F(r)-\alpha)_+\,dr.
\]
The following strict bounds suffice for everything below:
1. On the local vertical segments with 0<d<=.03, V(u,y)=Re phi(u+iy)-phi(u)<=-.045 d y^2, and D(tc+d+4id)<=-.68 d^3. On the corresponding graph,
\[
 D(t)+\Pi_e(A-d)\le -d^3/6. \tag{C1}
\]
2. On the compact graphs .03<=d<=A-a_r, V(u,y)<=-c y^2 for |y|<=Y(d) and
\[
 D(t)+\Pi_e(A-d)\le-\eta \tag{C2}
\]
for fixed c,eta>0. The right rays satisfy the same strict negative gap, with additional quadratic decay in |y| at infinity. On full vertical lines u>=-a_r, V(u,y)<=-c y^2 for every real y.

Here is why these inputs apply above the barrier, including the mixed phase. For the pure phase the [turning-contour certificate](turning-contour-threshold-agent71.md) gives .11<phi'''(tc+d) for 0<=d<=.03, phi'''<.2 for 0<=d<=.3, and |phi''''|<.5 on 0<=d<=.03, |y|<=.12, all with strict margins. The cubic Taylor bound gives V<=-.045dy^2 and G_c(d)<=.2d^3/6. The proof of the small-d penalty there actually applies directly to F here, with edge T=tc: F(d^2/2)>d by the same angle interval [1,5], so Pi_e(A-d)<=d^3/2. This gives (C1), since .2/6-.72+.5<-1/6.

For the compact certificate its original Q_c(r)=H_c-H_a(ae^{-r}) is replaced by Q_e(r)=A-F(r)=-H_a(ae^{-r}). At r=0 Q_e=A exactly, and at r>0 Q_e<=Q_c because H_c>=0. The checker's capped initial bound A and all subsequent arctangent integral upper bounds therefore majorize Q_e, including the successive-minimum step and the truncation at r=3. Thus exactly the same 16 compact contour boxes and ray certificate apply to every pure B in [8.68,8.688] with H_c>=0. No new quadrature or unchecked extrapolation beyond that certified B interval is used.

For small |rho|, the mixed correction and all its needed derivatives are O(|rho|) on a slightly enlarged compact graph domain and the right half-plane, as in the earlier equilibrium theorem. On the right, the derivatives of the correction tend to zero exponentially; the correction itself tends to a bounded constant. This follows by differentiating the normally convergent log series, or by Cauchy's estimates after subtracting its constant limit. Hence phi(t)=t^2+O(1) and phi'(t)=2t+O((1+t)e^{-t}) as t->+infinity, with uniform derivative estimates. The real turning point exists uniquely locally by the strict third derivative and intermediate value theorem; it tends to the pure tc. The positive curvature thereafter follows near tc from the third derivative and away from tc from the pure vertical bounds and uniform derivative perturbation. All three strict local derivative constants still hold about the perturbed turning point, so the proof of (C1) is unchanged.

The inverse saddle g varies uniformly on compact X intervals when written as g(ae^v), v>=0; this is uniform inversion of strictly increasing continuous functions, valid also at the turning point. The bound |g(ae^v)|<=C(1+v) is uniform. In the angle formula for F, domination by C(1+log(1+tan^2 theta)) proves uniform convergence of F on the compactification 0<=r<=infinity. In particular H_c remains strictly positive (z is fixed). Since Q_e(infinity)=-H_c<0, the positive parts defining Pi_e(alpha), alpha>=a_r, are supported in a common compact r interval. Their integrals vary continuously. The graphs vary continuously with A. Thus the strict compact inequalities and right-ray reserve persist. Vertical ratios near y=0 follow by the second derivative bound; away from y=0 use uniform convergence, and on the unbounded right use the Gaussian decay and O(|rho|) correction bound. This proves all of (C1)-(C2) for the mixed phase, with constants uniform over sufficiently small |rho|.

## 2. Exact signed density and its turning-point Airy limit

The signed log-coordinate density
\[
 f_s(x)=\frac{1}{2\pi i s}\int_{i\mathbb R}
             b(t)\exp((\phi(t)-tx)/s)\,dt
\]
is real by conjugate symmetry. The right vertical Gaussian bound and the zero-free compact bent domain justify deformation to the above contours. The half-plane Re t>=-a_r has no zero of 1+w and all the mixed logarithms are analytic there; all horizontal end pieces at infinity disappear by Gaussian decay. A fixed negative right line -a_r gives integrability on the left, while arbitrary positive lines give all exponential moments on the right. Fourier inversion on t=sn therefore gives exactly \(\int e^{nx} f_s(x)dx=M_s(sn)\) for n>=0.

Put \(\kappa=(2/\lambda)^{1/3}\), \(\delta_s=s^{2/3}\). Uniformly for xi on every fixed compact real interval,
\[
 \delta_s e^{(t_c x-\phi(t_c))/s} f_s(x)
   =b(t_c)\kappa\,{\rm Ai}(-\kappa\xi)+o(1),
 \qquad x=\ell-\delta_s\xi . \tag{A}
\]
Indeed use the contour starting at tc+s^{1/3}. On its local graph t=tc+d(1+4i), the exponent after extracting the indicated base is bounded in real part by
\[
 [-.68d^3+d\delta_s\xi]/s.
\]
Scale t=tc+s^{1/3}v. The local contour tends to the vertical segment Re v=1, |Im v|<=4, followed by rays Im v=+/-4 Re v; the displayed cubic bound gives an integrable majorant independent of s and bounded xi. The compact graphs and right rays contribute exponentially little by (C2) and Pi_e>=0. On compact v sets Taylor expansion with phi''(tc)=0 gives the limiting exponent lambda v^3/6+xi v and limiting amplitude b(tc). Deform the resulting cubic contour to the vertical line Re v=1; the horizontal pieces at imaginary height y from Re v=1 to y/4 vanish since Re(v^3)=d^3-3dy^2<=-2dy^2 there. Rescale v by kappa and use the standard Airy contour integral ([DLMF 9.5.4](https://dlmf.nist.gov/9.5.E4)). All Taylor remainders and majorants are uniform in the small mixed neighborhood. The Airy function has infinitely many simple negative real zeros, changing sign at each ([DLMF 9.9](https://dlmf.nist.gov/9.9)); hence strictly negative lobes occur arbitrarily far along positive xi.

We also need two absolute bounds. For x>=ell,
\[
 |f_s(x)|\le C s^{-1} e^{-I(x)/s}. \tag{B}
\]
For x>=phi'(tc+s^{1/3}) use the real saddle u=g(e^x) and its contour: local vertical differences are nonpositive and the connector tangent difference relative to u is no larger than D(t), since phi''>=0 on the real branch and Re t>=u. The compact length, Gaussian ray bound, and bounded amplitude give (B). For real saddles u>=-a_r the full vertical Gaussian estimate gives the same bound. In the remaining x interval of width O(s^{2/3}), use the contour at tc+s^{1/3} and (A), noting that I(x)-(tc x-phi(tc))=O((x-ell)^{3/2})=O(s).

There are fixed positive constants r_0,C such that for x=ell-r, 0<=r<=r_0,
\[
 |f_s(x)|\le C s^{-1}\exp((\phi(t_c)-t_c x+C r^{3/2}+Cs)/s). \tag{D}
\]
On the local graph maximize -.68d^3+dr over d>=0, giving O(r^{3/2}). On the initial vertical segment at d=s^{1/3}, D<=Cs, and s^{1/3}r<=C(s+r^{3/2}) by Young's inequality. On the compact graph and rays, the fixed strict negative gap absorbs dr for small enough r_0. These statements also hold uniformly in the mixed neighborhood.

## 3. Soft equilibrium and the new hard-edge density

Use the soft zero density of the equilibrium theorem, now at the *turning* edge a:
\[
 m_0(v)=\frac{\sqrt{X-a}}{2\pi^2}
       \int_a^\infty\frac{g(b)-g(X)}{(b-X)\sqrt{b-a}}\,db,
       \qquad X=e^{\ell+v},\quad v>0 .
\]
It is nonnegative, positive for v>0, and tends to 1/4 at infinity. We record the regularity needed at the singular edge rather than assuming the nondegenerate-edge estimates from the lower theorem.

Write \(G(u)=g(a(1+u))-t_c\). The analytic inverse at the turning point is analytic in the positive square root of the saddle displacement, so
\[
 G(u)=c_0\sqrt u+O(u),\qquad c_0=\sqrt{2/\lambda},
 \qquad G'(u)=c_0/(2\sqrt u)+O(1),\quad |G''(u)|=O(u^{-3/2}).
\]
For large u, \(G(u)=\tfrac12\log(1+u)-t_c+\ell/2+o(1)\), and uG'(u), u^2G''(u) are bounded globally, from inverse differentiation and the right-phase bounds. Setting U=e^v-1,
\[
 m_0(v)=\frac{\sqrt U}{2\pi^2}\int_0^\infty
       \frac{G(b)-G(U)}{(b-U)\sqrt b}\,db. \tag{E}
\]
Changing b=Uy and using the bounded logarithmic derivative uG'(u), the integrand in the resulting scale-free formula is bounded by C|log y|/(|y-1|sqrt y), integrable. This proves continuity to v=0 with value zero, boundedness, and the limit 1/4 at infinity (the integral of log y/((y-1)sqrt y) is pi^2, as in the equilibrium theorem).

For small v>0 we have two-sided comparability and a derivative bound:
\[
 c\sqrt v\log(1/v)\le m_0(v)\le C\sqrt v\log(1/v),\qquad
 |m_0'(v)|\le C\log(1/v)/\sqrt v . \tag{F}
\]
To see this, on 2U<=b<=b_0 for small fixed b_0, the difference quotient in (E) is comparable to 1/(sqrt b+sqrt U) by the displayed expansion and derivative bound. Its integral against db/sqrt b is comparable to log(1/U). On b<=2U the integral is O(1), and on b>=b_0 it is O(1) by logarithmic growth. For the derivative of the integral use
\[
 \partial_U\frac{G(b)-G(U)}{b-U}
 =\frac{(G(b)-G(U))/(b-U)-G'(U)}{b-U}.
\]
On b<=U/2 its absolute value is O(U^{-3/2}); on U/2<=b<=2U the same bound follows from G'' and the integral form of the divided difference. Integrating these portions against db/sqrt b gives O(1/U). For b>=2U, the difference quotient is at most C/sqrt U because G'(u)<=C/sqrt u for all u>=U (enlarge C to include the logarithmic tail). Thus its derivative is bounded by C/(sqrt U b), also giving integral O(1/U). Differentiating the factor sqrt U now proves (F). On v>=v_0>0 the derivative of m_0 is bounded: use the scale-free formula, differentiate G(Uy)-G(U), and use the boundedness of uG'(u) and u^2G''(u) to dominate the result by C min(1,|y-1|)/(|y-1|sqrt y). The factor U'/U is bounded on this range. Positivity, continuity and the limit give a positive lower bound there. All estimates are uniform for the small phase perturbations.

For \(W_0(x)=2\int_0^\infty m_0(v)\log|1-e^{x-\ell-v}|\,dv\), the exact derivative identities from the equilibrium theorem continue to hold:
\[
 W_0'(x)=H_a(e^x)-H_c\ (x<\ell),\qquad
 W_0'(x)=g(e^x)-H_c\ (x>\ell).
\]
For clarity, that proof used integration by parts with g'(b) and the elementary slit-plane Cauchy transform of (2/pi) arctan sqrt((a-X)/(b-a)). At the turning edge g'(b)=O((b-a)^{-1/2}) is integrable; the boundary terms still vanish, the integral is normally convergent off the slit, and its real boundary values converge by domination exactly as there. Formula (F) ensures integrable logarithmic potentials at the edge, with continuity. Thus no nondegenerate-edge assumption is needed for these identities.

The positive hard-edge density of unit strength is
\[
 m_H(v)=1/(2\pi\sqrt{e^v-1}),\qquad v>0.
\]
Its potential \(W_H(x)=2\int_0^\infty m_H(v)\log|1-e^{x-\ell-v}|\,dv\) is continuous on the real line. Its logarithmic derivative is exactly
\[
 W_H'(x)=
 \begin{cases}
 1-(1-e^{x-\ell})^{-1/2},&x<\ell,\\
 1,&x>\ell .
 \end{cases} \tag{H}
\]
Indeed set X=e^x, b=a(1+t^2). Off the slit [a,infinity),
\[
 X(W_H^c)'(X)=\frac2\pi\int_0^\infty
          \frac{X}{(X-a(1+t^2))(1+t^2)}\,dt
       =1-(1-X/a)^{-1/2}.
\]
Use X/(X-b)=1+b/(X-b), and the elementary arctangent integral on X<a; analytic continuation gives the formula off the slit. The upper boundary on X>a has real part 1. Passing to the real log potential is justified by local integrability (the edge density is O(v^{-1/2})); integrate the boundary derivative on intervals away from the edge and take limits using continuity. Near the edge the potential is continuous because the logarithmic singularity integrated on an interval of length eps against the density O(v^{-1/2}) is O(sqrt eps(1+|log eps|)), uniformly for the evaluation point near that interval.

A key asymptotic below the turning edge is
\[
 F(r)=C_0\sqrt r\log(1/r)+O(\sqrt r),\quad
 J(r)=\tfrac{2C_0}{3}r^{3/2}\log(1/r)+O(r^{3/2}),\quad
 C_0=c_0/\pi . \tag{L}
\]
Indeed F(r)=(2/pi) integral_0^\infty G((1-e^{-r})u^2) du/(1+u^2). Put e=1-e^{-r}. For u<=sqrt(b_0/e), substitute G(eu^2)=c_0 sqrt e u+O(eu^2); the error integrates to O(sqrt e), and the main integral equals (c_0/pi)sqrt e log(1+b_0/e). On the remaining tail change u=v/sqrt e and bound by the integrable logarithmic growth of G(v^2)/v^2, giving O(sqrt e). Since e=r+O(r^2), the first formula follows; integrate to obtain the second. Also
\[
 L(r):=\int_0^r(1-e^{-v})^{-1/2}dv
      =2\sqrt r+O(r^{3/2}),\qquad L(r)\le C(1+r).
\]

## 4. Quantile products: global upper and local sharp bounds

Write l_s=log(1/s), delta_s=s^{2/3}. Choose a fixed target xi_*>1 (specified below); let \(h=2C_0\xi_*/3>0\), \(\beta_s=h\delta_s l_s\). h may vary with the phase, but stays between fixed positive bounds. Define the zero density and potential
\[
 m_s(v)=(1-s)m_0(v)+\beta_s m_H(v),\quad
 W_s=(1-s)W_0+\beta_s W_H.
\]
Let S_s(v)=integral_0^v m_s and let v_j=S_s^{-1}(s(j+1/2)), j>=0. These are midpoint quantiles. The entire product
\[
 P_s(X)=\prod_{j\ge0}(1-Xe^{-\ell-v_j})
\]
converges locally uniformly, because m_s tends to (1-s)/4 and hence v_j grows at least linearly in j for fixed s.

There is a constant C_D independent of the later choice of xi_* (take s sufficiently small that beta_s<=1) such that for all real x
\[
 2\log|P_s(e^x)|\le W_s(x)/s+C_D(1+l_s+(x-\ell)_+). \tag{Q1}
\]
To prove this, the mass of any v interval of length l<=1 is at most C sqrt l, since m_s<=C(1+v^{-1/2}) near zero and is bounded elsewhere. On any quantile cell of mass s, the integral of the negative part of the kernel K(v)=log|1-e^{x-\ell-v}| is at most Cs(1+l_s), uniformly in x. In fact (-K)_+<=C+max(0,-log|v-(x-ell)|), and the distribution bound for the latter integral is integral_0^\infty min(s,C e^{-u/2})du. In the S-coordinate compare each sample of the decreasing part v<x-ell with the immediately preceding full cell, except the first sample; compare each sample of the increasing part v>x-ell with the immediately following full cell. This is an upper comparison by monotonicity. At most two cells at the singularity (or the initial cell if all samples are on the increasing part) are omitted; their negative integrals have the preceding bound. A possible unmatched first sample is at most (x-ell)_+. Sum, using convergence at infinity, and multiply by two. A sample exactly at the singularity makes the desired upper bound automatic.

For every fixed 0<m<M<infinity there is the much stronger bound
\[
 2\log|P_s(e^{\ell-\delta_s\xi})|-W_s(\ell-\delta_s\xi)/s
      =O(1/l_s)\quad(m\le\xi\le M). \tag{Q2}
\]
Here is the quantitative midpoint argument. Put r=delta_s xi, K(v)=log(1-e^{-r-v}). Its derivative in the S-coordinate is K'(v)/m_s(v). For a function on cells of width s, the sum of midpoint values minus the integral divided by s has absolute value at most (s/2) times the total variation of its derivative: subtract the midpoint linear term on each cell and bound the remaining integral by the oscillation of the derivative times s/2 after division by s. In the present case the derivative tends to zero at both endpoints, and its total variation is bounded by
\[
 \int_0^\infty \left(\frac{|K''(v)|}{m_s(v)}
       +\frac{|K'(v)|\,|m_s'(v)|}{m_s(v)^2}\right)dv.
\]
On a small fixed interval 0<v<v_0, (F) and the hard-edge formula give
\[
 m_s(v)\ge c[\sqrt v\log(1/v)+\beta_s/\sqrt v],
 \qquad |m_s'(v)|\le C m_s(v)/v.
\]
Also K'(v)<=1/(r+v), |K''(v)|<=C/(r+v)^2. For v<=delta_s use m_s>=c beta_s/sqrt v and r>=m delta_s: both integrals are O(1/(beta_s sqrt(delta_s)))=O(1/(s l_s)). For delta_s<=v<=v_0 use the soft lower bound; the integrands are bounded by C/(v^{5/2}log(1/v)). Their integral is O(delta_s^{-3/2}/log(1/delta_s))=O(1/(s l_s)), as is seen by splitting at sqrt(delta_s). For v>=v_0 the density is bounded below, its derivative is bounded, and the kernel derivatives decay exponentially, giving O(1). This proves the total variation estimate and (Q2). The bound is uniform for xi in the indicated compact interval and for sufficiently small mixed perturbations; it need not be uniform as m tends to zero.

## 5. Monomial tilt and localization on a negative Airy lobe

For either shift sigma=0 or 1 choose the nonnegative integer k=k_s such that
\[
 c_s=s(2k+\sigma)=(1-s)H_c+s t_c-\beta_s+\Delta_s,
 \qquad -2s<\Delta_s\le0 .
\]
This is possible with k>=1 for small s because H_c is uniformly strictly positive and beta_s->0. The integer rounding is deliberate. Let
\[
 E_s=W_s(\ell)+c_s\ell-I(\ell).
\]
Using the derivative identities of the two potentials, for x>=ell we have the exact equality
\[
 W_s(x)+c_s x-I(x)-E_s
     =-s[I(x)-I(\ell)-t_c(x-\ell)]+\Delta_s(x-\ell). \tag{R}
\]
For x=ell-r, the analogous exact equality relative to the turning tangent is
\[
 W_s(x)+c_s x-(t_c x-\phi(t_c))-E_s
       =-(1-s)J(r)+\beta_s L(r)-\Delta_s r. \tag{S}
\]
This is the benefit of the hard-edge term: above the edge it merely adds a constant slope; below it it adds 2 beta_s sqrt r at leading order. The soft turning-edge penalty is of order r^{3/2}log(1/r).

Normalize the candidate signed square integral by e^{-E_s/s}. By (A), (L), (S), and (Q2), uniformly on compact 0<m<=xi<=M,
\[
 e^{-E_s/s}e^{c_s x/s}P_s(e^x)^2 f_s(x)\,\delta_s
   = \big[b(t_c)\kappa{\rm Ai}(-\kappa\xi)+o(1)\big]\,
       \exp\big[l_s\,\mathcal F(\xi)+O(1)\big],
       \quad x=\ell-\delta_s\xi ,
\]
where the real exponent error is uniformly bounded and
\[
 \mathcal F(\xi)=2h\sqrt\xi-\frac{4C_0}{9}\xi^{3/2}. \tag{P}
\]
Indeed r^{3/2}/s=xi^{3/2}, log(1/r)=(2/3)l_s-log xi; also beta_s L(r)/s=2h l_s sqrt xi+o(1), and the rounding error is O(r). The maximum of F over xi>=0 is unique at xi=3h/(2C_0)=xi_* and
\[
 \mathcal F_*=\frac{8C_0}{9}\xi_*^{3/2}>0 .
\]

Choose xi_* arbitrarily far out in a strictly negative Airy lobe of the pure phase, so large that uniformly in a sufficiently small mixed neighborhood
\[
 \mathcal F_*> C_D+3h+3,\qquad \mathcal F_*>C_D+3 .
\]
This is possible since the left sides grow as xi_*^{3/2} while h grows linearly and C_D is independent of xi_*. Shrink the mixed neighborhood so the Airy function stays strictly negative on a fixed closed interval N about xi_*, using continuity of kappa. Fix a small eta>0 and a nontrivial interval N' inside N such that F>=F_*-eta on N'. On any fixed compact xi interval containing N, the maximum outside N is at most F_*-4eta, decreasing eta if necessary; the rate profile is a positive scalar multiple of a fixed function of xi with unique maximum. The integral over N, in the xi variable, is negative and has magnitude at least c exp(l_s(F_*-eta)). Positive contributions from the rest of that compact interval are O(exp(l_s(F_*-4eta))). The Airy prefactor is uniform and the factor delta_s in the display is exactly canceled by dx=delta_s dxi. It remains to dominate the complementary regions; all bounds below concern absolute values, so no sign assumptions on them are needed.

## 6. All complementary regions are smaller

**Right of the edge.** By (B), (Q1), and (R) the normalized absolute integral over x>=ell is at most C s^{-1-C_D}; the remaining integrable bound is exp(-[I(x)-I(ell)-tc(x-ell)]+C_D(1+(x-ell))) because Delta_s<=0 and I(x)=x^2/4+O(1) at infinity, uniformly. This exponent is strictly below the chosen peak power, with reserve.

**Very near the edge.** For 0<=r<=delta_s use (A) on 0<=xi<=1, (Q1), and (S). Drop the nonpositive J term and use beta_s L(r)/s<3h l_s for small s. The interval length cancels the delta_s^{-1} prefactor, giving normalized absolute integral at most C exp((C_D+3h)l_s). Again the peak has strict reserve.

**Intermediate left distances.** Choose r_0 small enough for (D) and (L), and also r_0<e^{-1}. Those bounds and (S) give, with fixed c_1>0,
\[
 -(1-s)J(r)+C r^{3/2}+\beta_s L(r)-\Delta_s r
 \le -c_1 r^{3/2}\log(1/r)+3h\delta_s l_s\sqrt r+2sr
 \quad(0<r\le r_0).
\]
For M sufficiently large, and all small s, M delta_s<=r<=r_0 implies r log(1/r)>=(M/2)delta_s l_s because that function is increasing on this interval. Choose M to absorb the positive hard term by at most half the negative term. Then the right side divided by s is at most -c_2 M^{3/2}l_s+2r_0, with c_2>0 independent of M, using monotonicity of r^{3/2}log(1/r). By (D) and (Q1), the entire normalized integral on this region is at most C exp((1+C_D-c_2 M^{3/2})l_s). Choose M large, also containing N. The compact Airy comparison from section 5 now handles delta_s<=r<=M delta_s.

**Far left.** This region requires the contour penalty, not an extrapolation of the local Airy approximation. In the inversion contour at tc+s^{1/3} the real phase after adding the polynomial and monomial potential, relative to E_s, is exactly
\[
 D(t)+d r-(1-s)J(r)+\beta_s L(r)-\Delta_s r,
 \qquad d=\Re t-t_c\ge s^{1/3}.
\]
At s=beta_s=Delta_s=0 in this expression (keeping the underlying phase), \(d r-J(r)\le\Pi_e(A-d)\) by integration of the positive part. On compact graphs and right rays (C2) gives a fixed negative gap plus quadratic decay along the unbounded rays. On the local graph (C1) gives at most -d^3/6. This is uniformly strictly negative when r>=r_0, including d near zero: choose a common R>r_0 with F(r)>=A-a_r/2 for r>=R, possible since F(infinity)=A+H_c. On r in [r_0,R], J(r)>=J(r_0)>0. For sufficiently small d<=d_* the estimate D<=0 and dR<J(r_0)/2 gives a fixed negative gap. For d>=d_* use (C1) or (C2). The initial vertical segment has D<=Cs and d=s^{1/3}, hence also a fixed negative gap on that r interval. For r>=R the derivative of the unperturbed expression in r is d-F(r)<=-a_r/2 because d<=A-a_r. Extend the fixed negative gap with linear decay there. The additional terms sJ(r)+beta_s L(r)-Delta_s r are o(1)(1+r) uniformly, so all these bounds persist with half the reserve for small s, preserving also the Gaussian decay on the rays. The amplitude is bounded on the contour. Integrating it, applying (Q1), and integrating in r shows that the normalized absolute far-left contribution is O(s^{-1-C_D}e^{-eta_0/s}) for some eta_0>0. This verifies the actual global tail, including unbounded negative log coordinates.

Combining the four regions and the compact comparison, shrinking eta if necessary, the negative contribution from N dominates all possible positive contributions. We have proved
\[
 \int_{\mathbb R} e^{(2k+\sigma)x}P_s(e^x)^2 f_s(x)\,dx<0
 \qquad(\sigma=0,1).
\]
All constants and choices are uniform in the small mixed neighborhood for the fixed z, so the conclusion holds for all sufficiently small s, not merely a subsequence.

## 7. A finite polynomial witness, not just an entire test

For fixed s and rho let \(P_{s,N}(X)=\prod_{j=0}^{N}(1-Xe^{-\ell-v_j})\). These converge locally uniformly to P_s, and are dominated in absolute value by the convergent positive product \(\prod_{j\ge0}(1+e^{x-\ell-v_j})\) when X=e^x.

Here is an integrable majorant independent of N (s fixed). On the left this product is bounded for x<=ell and e^{(2k+sigma)x} is bounded there; f_s is absolutely integrable. On the right the limiting density m_s(v)->(1-s)/4 implies that, for sufficiently large v depending on s, m_s(v)<=(1-s/2)/4. The number of quantile points up to v is consequently at most C_s+(1-s/2)v/(4s). Integration by parts with the positive kernel log(1+e^{x-\ell-v}) (or its elementary split at v=x-ell) yields
\[
 \sum_j\log(1+e^{x-\ell-v_j})
     \le \frac{1-s/2}{8s}(x-\ell)_+^2+C_s(1+|x|).
\]
The square product bound together with (B), I(x)=x^2/4+O(1), and the fixed monomial tilt leaves Gaussian decay exp(-x^2/8+C_s(1+x)); it is integrable. Dominated convergence therefore gives a finite N with the same strict negative integral for \(X^kP_{s,N}(X)\). Its real polynomial square against the shifted exact moments M_s(sn) is precisely that integral by Fourier inversion. Because k>=1, the polynomial vanishes at zero, so changing the zeroth moment from 1/(1+rho+z) to 1/K has no effect; multiplication by K>0 likewise preserves the sign. This is an ordinary finite principal Hankel quadratic witness for each shift. No unproved moment determinacy, signed-density uniqueness, or conclusion from a merely negative density has been used.

The lower theorem gives liminf of Z_first at least z_eq uniformly in physical K. For any fixed z strictly between z_eq and z(8.688), the witness above excludes that point throughout a sufficiently small mixed near-unit neighborhood, so limsup of Z_first is at most z. Let z decrease to z_eq to obtain the asserted exact limit. This settles the sharp limiting first-endpoint question, while unrestricted connectedness, equality at the limit for fixed s, and possible far-away reentrance remain separate open questions.
