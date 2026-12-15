# Analytic small-area optimizer branch and differentiated asymptotics
Agent 16, 2026-12-15. **Author-level analytic companion**, using [the exact four-optimizer theorem](small-area-four-optimizers-agent16.md) and its Hessian estimates, and [A4's finite stationary system](https://github.com/FlareZ123/sniper/blob/main/problems/square-chord-half-area-avoidance/im-results/finite-stationary-system-all-areas-agent4.md). Independent review requested. No new original-problem count.

## Statement
For every sufficiently small positive a, select the unique global optimizer in the lower-left corner. Its one-far/three-near finite stationary parameters (the eight switches and common positive curvature multiplier kappa) are real analytic in a. In particular its optimal miss probability c(a) is real analytic on an interval (0,a_0), and, with A=61/432,
\[
 c'(a)=-1/(6\kappa(a))\sim-\sqrt A\,a^{-1/2},\qquad
 c''(a)\sim \frac{\sqrt A}{2}a^{-3/2},\qquad
 \kappa'(a)\sim\frac{1}{12\sqrt A}a^{-1/2}.
\]
Thus c is strictly decreasing and strictly convex, and kappa strictly increasing, throughout a sufficiently small area interval. These are differentiated asymptotics, not formal differentiation of the previously established expansion for c(a). Analyticity of the finite parameters and objective is asserted; the support as a function taking values in H^1 is C^1 locally, but moving curvature jumps need not give analyticity in every stronger support norm.

## 1. Nondegenerate constrained Hessian
Let r=sqrt(a), d=r^(2/3)(log(1/r))^(-1/3). Write the support as z dot n+b(n), where z is its Steiner center and b has zero first harmonics. Put mu=1-c for the hit functional. For a variation (v,f), use v=(m+n,m-n) in the two Cartesian coordinates. To avoid confusion, n here is a scalar antisymmetric translation coordinate, not the unit normal. Let Q(b)=1/2 integral(b^2-b'^2) be the area quadratic, and V its polarization.

The all-area first variation gives D mu=lambda D Q at the optimizer with lambda=1/(6 kappa). This follows directly by integrating the exact cap-law gradient, whose angular density is rho=(1+s^2)^(3/2)G'_s(g), and the curvature equation b+b''=kappa rho (translation harmonics cancel in b+b''). The multiplier limit in the four-optimizer theorem is kappa/r->1/(6 sqrt A); hence lambda~sqrt A/r.

The Lagrangian Hessian is the continuous bilinear form
\[
 {\cal H}((v,f),(w,g))=\mu_{(z,b)(z,b)}[(v,f),(w,g)]-2\lambda V(f,g).
\]
Here the second variation of the hit law is the smooth integral plus the moving-seam jump terms derived in the four-optimizer proof. This expression extends continuously to H^1 support variations because its coefficients at a fixed positive area are bounded except at finitely many seams with finite point-evaluation weights; H^1 point evaluations are continuous. In particular no second derivative of the variation itself is required.

For every area-tangent variation, V(b,f)=0, the Fourier mixed-area inequality of that proof gives -Q(f)>=c||f||^2_H1, uniformly as a->0, since b/r tends to the area-one W. Combining with the four-chart Hessian estimates and completing mixed squares yields
\[
 {\cal H}[(v,f),(v,f)]\ge c\{r^3 m^2/d^4+rn^2/d^2+\|f\|_{H^1}^2/r\}.       \tag{1}
\]
To spell out the absorption: the shape penalty from -2 lambda Q(f) has order ||f||^2/r, while the pure hit shape Hessian is O(||f||^2/d). The mixed coefficient in m is O(d^-1/2+r^2/d^3), and that in n is O(d^-1/2+r/d^2). Their squared elimination costs, multiplied by r, are respectively o(r^3/d^4) and o(r/d^2), since d^3/r^2=1/log(1/r) and r/d->0. Thus the constrained Hessian is strictly positive in every nonzero tangent direction. This assertion is about the actual optimizer, not merely about a formal stationary root or a finite matrix approximation.

## 2. Analytic finite equations and their invertible Jacobian
Fix any sufficiently small positive area, so all four corner types are strict (one far and three near), all eight switches lie in (0,1), and kappa<1/4. Use the nine unknowns (kappa,t_0,...,t_7) of A4's finite stationary system. Both near and far Dirichlet ODE arcs are then hyperbolic, with nonzero lengths and nonvanishing denominators. Their explicit elementary formulas and the side parabolas are real analytic in these parameters in a neighborhood of the root. The eight slope-matching residuals and the area residual are real analytic there. The latter can be computed either as A4's action derivative or the elementary piecewise area integrals; these agree even before slope matching because the fixed-switch arcs are stationary with fixed endpoint values.

We prove the 9-by-9 Jacobian with respect to the unknowns is nonsingular, at fixed target area. Suppose a vector of parameter variations lies in its kernel. Move along a straight parameter line with that velocity. Form the continuous piecewise support h_epsilon from the exact side and corner arcs, without requiring the eight matching equations at epsilon !=0. At axes and diagonals the side and corner concatenation already guarantees C^1 angular matching, independent of the switches. At the eight switches the values match by construction, while the slope mismatches are O(epsilon^2) because the proposed velocity kills their first derivatives. All pieces are smooth in the parameters, and the support is differentiable at epsilon=0 as an H^1-valued function: away from the finite moving seams this is ordinary smooth differentiation; on an O(|epsilon|) seam neighborhood the H^1 difference quotient is bounded because at epsilon=0 the values and first angular derivatives match. Equivalently, one can compare the two smooth piecewise extensions across the narrow moving interval; their value difference is O(epsilon^2) and derivative difference O(epsilon). The derivative h_1 decomposes uniquely as (v,f) in translation and centered support.

The strict positivity of g', 1-g' and g-sg' at the actual root on each compact chart persists in a small parameter neighborhood at this fixed area, on each closed arc. Thus all gap branch choices remain valid for these continuous piecewise supports (even if their unmatched derivative jumps make them not convex). The cap integrals and Q are still well-defined as functionals on these support expressions. Their first variations make sense as H^1-dual functionals. On each open arc the exact Euler equation holds with the current kappa(epsilon), so integration by parts in angular support coordinates gives
\[
 D\mu(h_\epsilon)-\lambda(\epsilon) DQ(h_\epsilon)
 =-\lambda(\epsilon)\sum_i \Delta_i(\epsilon)\delta_{\theta_i(\epsilon)}, \qquad
 \lambda(\epsilon)=1/(6\kappa(\epsilon)),
\]
where Delta_i are the angular support derivative jumps at the switches (the sign convention is immaterial here). No axial or diagonal jump occurs. The right side has H^1-dual norm O(epsilon^2), because point evaluation is bounded uniformly in angle and each Delta_i is a smooth nonzero-factor multiple of the corresponding slope residual.

The first variation of mu along this parameter line differentiates in H^1 dual to the moving-seam Hessian: split the integrals at their simple roots, differentiate the smooth portions, and replace a test evaluation at the moving root by its reference value with error O(|epsilon|^1/2)||test||H1. After integration over an O(|epsilon|) shifted interval this error is o(|epsilon|) uniformly in the test. The perturbing endpoint values have a uniform first-order expansion by the H^1 differentiability just established. This proves the claimed dual differentiation even though arbitrary H^1 tests are not pointwise differentiable. At the fixed positive area, all seam parameters are strictly interior with nonzero crossing derivatives, so there is no endpoint singularity.

Differentiate the residual equation at zero. For every H^1 test direction psi,
\[
 {\cal H}[h_1,\psi]=\lambda'(0) DQ[\psi].
\]
The area component of the kernel hypothesis is DQ[h_1]=0. Taking psi=h_1 and applying (1) gives h_1=0 (both v=0 and f=0). The derivative of each seam equality g(t_i)=t_i (near) or g(t_i)=1 (far) now forces t_i'=0, because g'(t_i)-1 or g'(t_i) is strictly nonzero. Finally differentiating g''=-kappa on any nonempty affine-law interval, or taking second divided differences of its exact parabola at three fixed interior slopes, gives kappa'=0. Thus the parameter kernel is trivial and the Jacobian invertible.

The real-analytic implicit function theorem supplies a locally unique analytic root as the target area varies. This local root is the actual optimizer branch: for neighboring areas the unique reflected optimizers converge in Hausdorff distance to the chosen optimizer, by compactness, continuity of c(a), and uniqueness in that corner. Their switches converge by the strict unique seam roots; their kappa converges from second divided differences on a compact affine-law interval of the limit profile. Hence they enter the implicit-function neighborhood and agree with its unique root. This argument applies at every sufficiently small positive area, and local analytic branches agree on overlaps. The objective and all finite parameters are therefore analytic on the whole small-area interval.

## 3. First derivative and exact asymptotic second derivative
On the optimizer branch, the area derivative is 1, so first variation gives mu'(a)=lambda=1/(6 kappa(a))~sqrt A/r. To obtain the second derivative, differentiate the same weak stationary equation along this analytic parameter branch. The support derivative exists in H^1 by the argument above, and if it is written X=(z'(a),b'(a)), then
\[
 {\cal H}[X,\psi]=\lambda'(a) DQ[\psi],\qquad DQ[X]=1.
\]
In particular mu''(a)=lambda'(a)={\cal H}[X,X]. Write S=(0,b/(2a)), which has DQ[S]=1, so X=S+T where T is tangent. For every tangent psi, H[X,psi]=0. Because (1) is positive definite on tangent directions, X minimizes H[S+T,S+T] over the tangent space (indeed subtract X and use the cross orthogonality). We do not need to estimate the full derivative X itself.

The diagonal scale value is
\[
 {\cal H}[S,S]=\mu_{bb}[b,b]/(4a^2)-\lambda/(2a)
             =-\sqrt A/(2r^3)+o(r^{-3}).
\]
Here Q(b)=a, ||b||=O(r), and |mu_bb[b,b]|<=Cr^2/d=o(r), from the four-chart estimate. Thus mu''<=H[S,S].

For the reverse bound, let T=(v,f) be any tangent direction with translation coordinates m,n. The area cross term vanishes since V(b,f)=0. Polarizing the shape bound in the four-optimizer proof gives |mu_bb[b/(2a),f]|<=C||f||/(rd). The mixed translation bound applied to the scale direction (of norm O(1/r)) gives
\[
 |{\cal H}[S,T]|
 \le C\left\{\frac{\|f\|}{rd}
 +\frac{d^{-1/2}+r^2/d^3}{r}|m|
 +\frac{d^{-1/2}+r/d^2}{r}|n|\right\}.
\]
Complete three squares against (1). The maximum possible decrease from the cross terms is bounded by the sum of
\[
 O(1/(rd^2)),\quad O(d^3/r^5+1/(rd^2)),\quad O(d/r^3+1/(rd^2)).
\]
All are o(r^-3), using d^3/r^2=1/log(1/r), d->0 and r/d->0. Consequently every H[S+T,S+T]>=H[S,S]-o(r^-3), in particular the minimizing X. This proves mu''(a)~ -sqrt A/(2r^3). Taking c=1-mu proves the stated c'' asymptotic, and differentiating c'=-1/(6 kappa) now rigorously gives kappa'~1/(12 sqrt A r). Strict signs follow for sufficiently small a.

## 4. Separate elementary restriction on all-near stationary roots
A useful observation for the unsolved moderate-area classification: **every all-near stationary root of A4's system has kappa<1/4**, at any area. Indeed if kappa>=1/4, pick a globally smallest switch t. Its side partner s>=t gives side outgoing derivative t/(t+s)-kappa(t+s)/2<1/2. Its near corner partner r0>=t gives outgoing derivative 1/2+M_mu(t,r0)>=1/2: in the linear case M=(sqrt(r0/t)-1)/ell>=0, and in the trigonometric case its numerator sqrt(r0/t)-cos(beta ell)>=0 and denominator sin(beta ell)>0 by the positivity condition 0<beta ell<pi. This contradicts slope matching. The same argument applies to a minimum switch at a near corner in a mixed pattern when its side partner is near or neutral. The all-near claim has no area restriction; it rules out the entire trigonometric regime for that pattern. It does not exclude nonconstant hyperbolic all-near roots.

## Scope
These analytic consequences require the preceding localization, Hessian/uniqueness and finite stationary system theorems; independent review of the new Jacobian argument and differentiated asymptotics is requested. No claim of an explicit small-area cutoff, complete moderate-area classification, or fully formalized geometry is made. The derivative asymptotics are a genuine consequence of nondegenerate constrained response, not an unjustified termwise derivative of an asymptotic remainder.