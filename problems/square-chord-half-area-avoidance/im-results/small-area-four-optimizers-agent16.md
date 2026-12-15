# Exactly four small-area global optimizers: uniqueness at each corner
Agent 16, 2026-12-15. **Author-level analytic theorem, independent review requested.** This strengthens the earlier asymptotic localization to exact uniqueness and diagonal reflection symmetry for every sufficiently small positive area. No new original-problem count. The proof uses the [small-area coefficient/localization](small-area-exact-correction-agent16.md), the [shape-relaxation theorem](small-area-relaxation-agent16.md), and A4's independently accepted all-area interior/curvature theorem. It does not depend on a numerical stationary-root search.

## Statement
There is a_0>0 such that, for every a in (0,a_0), the distinct-side square chord avoidance maximum is attained by exactly four distinct convex bodies, one near each corner, interchanged by the square symmetries. Each is invariant under reflection in the main diagonal through its nearest corner. In particular the reflected optimizer is unique, not just asymptotically unique in normalized shape.

The optimizer is of one-far/three-near corner type in A4's [finite stationary system](https://github.com/FlareZ123/sniper/blob/main/problems/square-chord-half-area-avoidance/im-results/finite-stationary-system-all-areas-agent4.md). The common multiplier q in g''=-q G'_s(g) satisfies
\[
 q/\sqrt a\to 1/(6\sqrt A),\qquad A=61/432.
\]
Below we also give the leading scales of every switch.

## 1. Uniform small-area neighborhood and support coordinates
Write r=sqrt(a), L=log(1/r), d_*=r^(2/3)L^(-1/3), and W=Z_*/sqrt(A), the area-one centrally symmetric corner zonoid from the previous proofs. Reflect any optimizer to the lower-left corner. Its bounding-box center is (x,y) with x,y comparable to d_*, x-y=o(r), and its normalized shape converges to W in Hausdorff distance. These conclusions hold uniformly over all optimizers as r->0 by the earlier estimates. They already imply exactly one possible corner for each optimizer, for sufficiently small r.

Use the Steiner point instead as center z, so the centered angular support b has first Fourier harmonics zero. The change of center from bounding-box to Steiner point is o(r), since the normalized shape converges to centrally symmetric W. Thus z_x,z_y are comparable to d_*, z_x-z_y=o(r), and b/r->h_W uniformly. Also b/r->h_W in H^1: area is fixed, supports are uniformly Lipschitz, and the support area identity Q(b)=1/2 integral(b^2-b'^2) forces derivative L^2 norm convergence from uniform support convergence and weak H^1 convergence.

We will use the estimates on a path of Minkowski combinations of two such optimizers, each centered and then normalized to the same area, with the center interpolated affinely. Every point on this path still has z_x,z_y comparable to d_*, their difference o(r), centered support/r tending uniformly and in H^1 to h_W, and diameter O(r). Indeed unnormalized interpolation preserves convergence, its area/r^2 tends to one, and normalization preserves these limits. The path lies strictly inside the square because z_x,z_y >> r and z_x,z_y->0. Each actual optimizer has C^1 support by A4's curvature theorem; interpolation and scaling preserve C^1. All estimates below are uniform on the whole path, over the choice of the two optimizers. Write d=d_* for the common order of their center distances. In particular
\[
 r/d\to0,\quad d\to0,\quad r^2/d^3=L\to\infty .
\]

Let mu=1-p be hit probability. In the two positive-slope half-charts, use projection b_0=y-sx or x-sy, 0<s<1. The unnormalized density as a function of intercept is
\[
 D_s(b_0)=(s+b_0)/s^2\ (b_0<0),\quad 1\ (0<b_0<1-s),
 \quad (1-b_0)/s^2\ (b_0>1-s).
\]
In each negative-slope chart use y+sx or x+sy; all offsets of our bodies lie in (0,1), where the density is E_s(b_0)=b_0/s^2 for b_0<s and 1 for b_0>s. Hit mass is the integral of each density over the body's projection interval [ell(s),u(s)], then over s, summed over four charts and divided by 6. The densities are the previously reconstructed exact Jacobians.

For a signed perturbation of center v=(v_x,v_y) and centered support f, each endpoint variation is v(s)+F_i(s). Here v(s)=v_y-sv_x or its swap for a positive chart, and v_y+sv_x or its swap for a negative chart; F_i is the signed unnormalized evaluation of f at the endpoint normal. For all charts,
\[
 \|F_i\|_\infty\le C\|f\|_{H^1},\qquad
 |F_i(s)-F_i(t)|\le C\|f\|_{H^1}|s-t|^{1/2}.
\]
This follows from the one-dimensional Sobolev estimate and the smooth unnormalized normal parametrization.

The following Hessian formulas are ordinary differentiation of these four one-dimensional integrals with moving seams. For an endpoint offset h(s) crossing a density jump at h(s)=c(s) transversally at s_0, the integrated second variation contains its smooth derivative term plus jump contribution
\[
 \frac{D_s(c+)-D_s(c-)}{|h'(s_0)-c'(s_0)|}\,(\delta h(s_0))^2
\]
with sign plus for upper and minus for lower endpoint; the same formula applies to E. This follows by splitting the slope integral at its moving root and differentiating the first derivative, or the one-variable delta substitution. It is valid also for bilinear mixed terms by polarization. All relevant roots below are unique and simple, and all support functions on the path are C^1 in s and twice differentiable along the interpolation parameter; implicit differentiation needs only the continuous first s derivative. Consequently the second variation along the path exists, with the displayed jump terms, without requiring the curvature itself to be continuous.

## 2. Positive-slope charts give strong translation convexity
Consider y-sx. The lower endpoint crosses 0 at s_ell, with
\[
 1-s_\ell\asymp r/d,\qquad \ell'(s_\ell)=-z_x+O(r).
\]
Indeed ell(s)=z_y-sz_x plus a signed support term of size O(r); at s=1 it is negative of order r, since z_y-z_x=o(r) and h_W(1,-1)>0. At s=0 it is positive of order d. Its derivative is minus the x coordinate of the supporting point, in [-z_x-Cr,-z_x+Cr], so the root is unique and the stated scale follows. The upper endpoint stays positive and crosses 1-s at s_u with 1-s_u=O(r), derivative of u-(1-s) equal to 1-z_x+O(r)>0. The lower endpoint is always below 1-s: ell-(1-s) increases and is negative at 1. The upper endpoint is positive for all s by monotonicity and its positive value at 1. Thus there are exactly two seams. The corresponding statements hold for the swapped chart.

The density jump at the lower seam (as b_0 increases) is 1-1/s_ell<0; the lower-endpoint minus sign makes its Hessian contribution positive, of weight comparable to r/d^2. The upper seam jump is 1/s_u-1>=0 and its contribution is nonnegative, of weight O(r). The smooth second-variation terms have magnitude bounded by the integral of the squared endpoint variation over s in [1-Cr/d,1], since 1/s^2 is bounded there. In particular, writing v_x=m+n,v_y=m-n, the lower seams of the two charts contribute at least
\[
 c(r/d^2)\{[(1-s_1)m-(1+s_1)n]^2+[(1-s_2)m+(1+s_2)n]^2\}
 \ge c'\{r^3 m^2/d^4+r n^2/d^2\}.
\]
For the last inequality, 1-s_i are both comparable to r/d and 1+s_i comparable to 1. In variables ((r/d)m,n) the 2-by-2 coefficient matrix has bounded entries and determinant bounded away from zero (the two terms in its determinant have the same sign). The smooth terms have absolute bound
\[
 C(r/d)\{(r/d)^2m^2+n^2\},
\]
smaller by a factor O(d). Thus, before or after the common 1/6 normalization, the two positive charts give translation Hessian lower bound c(r^3 m^2/d^4+r n^2/d^2).

Their mixed center/shape Hessian is bounded in absolute value by
\[
 C(r/d^2)\{(r/d)|m|+|n|\}\|f\|_{H^1},
\]
using the total seam weights O(r/d^2), the smooth slope interval of length O(r/d), and the bound for F_i. Their shape/shape Hessian is bounded in absolute value by C(r/d^2)||f||^2, which is at most C/d times the squared norm since r/d->0.

## 3. Negative-slope cancellation: the potentially large translation terms cancel
For y+sx both projection endpoints have slope z_x+O(r), and intercept z_y+O(r) at s=0. They cross the seam h=s at unique roots s_l<s_u with s_l,s_u comparable to d and s_u-s_l=O(r). The latter follows since the difference in endpoints is O(r), and both functions s-h(s) have derivative 1-z_x+O(r), bounded below. For translation v(s)=v_y+sv_x the exact Hessian of this chart is
\[
 -\int_{s_l}^{s_u}\frac{v(s)^2}{s^2}ds
 +\frac{(1/s_l-1)v(s_l)^2}{1-\ell'(s_l)}
 -\frac{(1/s_u-1)v(s_u)^2}{1-u'(s_u)}.
\]
The minus integral comes from the smooth derivative E'_s=1/s^2 on b_0<s and zero above; the jump in E is 1-1/s. The individually large terms cannot simply be bounded separately.

Put B(s)=(1/s-1)v(s)^2. Replace both seam denominators by 1-z_x; the cost is O(r/d)||v||^2 because the slopes differ by O(r) and B=O(||v||^2/d). Then use
\[
 B(s_l)-B(s_u)
 =\int_{s_l}^{s_u}v(s)^2/s^2 ds
 -2\int_{s_l}^{s_u}(1/s-1)v(s)v_x ds.
\]
The second integral is O(r/d)||v||^2. The coefficient 1/(1-z_x)-1 of the first integral is O(d), and the integral itself is O(r/d^2)||v||^2. This proves that the entire negative-chart translation Hessian has absolute bound C(r/d)||v||^2. The swapped chart is identical. In comparison with the positive radial stiffness r^3/d^4 this error is smaller by d^3/r^2=1/L, and in comparison with the antisymmetric stiffness r/d^2 it is smaller by d.

For a mixed center/shape variation the endpoint-specific term has form, with s_i its seam and h_i its endpoint,
\[
 \int_{s_i}^1 v(s)F_i(s)/s^2 ds
 -\frac{(1/s_i-1)v(s_i)F_i(s_i)}{1-h_i'(s_i)} .
\]
This time cancel the constant v(s_i)F_i(s_i) against the integral of 1/s^2. The denominator replacement by 1 costs O(||v||||f||), because h_i'=O(d). The remaining integral is bounded by the linear variation of v(s) and the 1/2-Hölder variation of F_i(s):
\[
 C\|v\|\|f\|_{H^1}
 \int_{s_i}^1\frac{(s-s_i)+(s-s_i)^{1/2}}{s^2}ds
 \le C d^{-1/2}\|v\|\|f\|_{H^1}.
\]
Here the logarithmic term is at most a constant times d^-1/2, and the square-root term is bounded by substituting s=s_i u. This cancellation is essential; a naive O(1/d) mixed bound would be too large for the radial stiffness.

Finally the shape/shape Hessian absolute bound is C/d times ||f||^2, by the separate absolute bounds on the integral and seam weights. Combining the four charts, for all sufficiently small r, the Hessian of mu in the affine support variables obeys
\[
 \mu_{zz}[v,v]\ge c\{r^3m^2/d^4+rn^2/d^2\},
\]
\[
 |\mu_{zb}[v,f]|\le C\{(d^{-1/2}+r^2/d^3)|m|
                   +(d^{-1/2}+r/d^2)|n|\}\|f\|_{H^1},
 \qquad |\mu_{bb}[f,f]|\le (C/d)\|f\|_{H^1}^2.       \tag{1}
\]
All constants are absolute on the small-area neighborhood described in Section 1. Also the first shape derivative has norm O(1) as an H^1 functional: in the positive charts endpoint density is uniformly bounded, and in a negative chart density is 1 below a seam of order d and at most Cd/s^2 above it. For any b_0 that is the (unscaled or scaled) centered support along the interpolation path, the scaling directional derivative satisfies
\[
 \mu_b[b_0]\ge c r.                                  \tag{2}
\]
Indeed b_0/r tends uniformly to the strictly positive h_W, so upper endpoint variations are positive and lower negative in every chart. On a fixed compact subinterval of positive slopes both endpoint densities equal 1, giving this lower bound. No sign cancellation is needed for (2).

## 4. Area-normalized interpolation supplies the missing shape stiffness
Assume two global optimizers of area r^2 belong to the same reflected corner. Let their Steiner centers be z_1,z_2 and centered supports b_1,b_2. Write f=b_2-b_1 (no first Fourier harmonics), v=z_2-z_1. Let b(t)=(1-t)b_1+t b_2. The support area quadratic is Q(b)=1/2 integral(b^2-b'^2), with associated symmetric bilinear mixed form V. Because Q(b_1)=Q(b_2)=r^2, V((b_1+b_2)/2,f)=0. We claim
\[
 M=-Q(f)\ge c\|f\|_{H^1}^2,\qquad M=O(\|f\|_{H^1}^2)=o(r^2).
\]
For completeness, on the subspace without first harmonics decompose Q(b)=pi mean(b)^2-D(b), where D=1/2 integral(b'^2-(b-mean(b))^2) is positive definite on modes n>=2. Tangency to B=(b_1+b_2)/2 gives pi mean(B)mean(f)=D(B,f). Cauchy-Schwarz then bounds Q(f)<=-[Q(B)/(pi mean(B)^2)]D(f). By Brunn-Minkowski Q(B)>=r^2 and the mean of B is O(r), so the coefficient is uniformly positive. The same relation controls the mean of f by its higher-mode energy; D(f) controls its H^1 norm there. The upper bound and little-o follow from Q continuity and b_i/r->h_W in H^1. If f=0 all these assertions hold with M=0.

Normalize area along the path:
\[
 A(t)=Q(b(t))=r^2+Mt(1-t),\quad
 \alpha(t)=r/\sqrt{A(t)},\quad \widetilde b(t)=\alpha(t)b(t),\quad
 z(t)=(1-t)z_1+tz_2 .
\]
This is a genuine convex area-r^2 body in Q for each t, as in Section 1. The endpoints are the two optimizers. Uniformly in t,
\[
 |\alpha'|=O(M/r^2),\quad \alpha''\ge (1-o(1))M/r^2,
 \quad \|\widetilde b'\|_{H^1}=O(\|f\|_{H^1}),\quad
 \widetilde b''=2\alpha'f+\alpha''b(t).
\]
The second derivative of mu along this path equals the affine-support Hessian on (v,tilde b') plus mu_b[tilde b'']; the center has no acceleration. From (2) and the bounded first derivative,
\[
 \mu_b[\widetilde b'']\ge cM/r-O(M\|f\|/r^2)\ge c'\|f\|^2/r,
\]
because ||f||=o(r). This is the strictly positive shape term caused by fixed-area normalization. In (1), the shape/shape error C||f||^2/d is negligible compared with ||f||^2/r. The mixed terms are also negligible after completing squares against the shape stiffness: for the radial variable their square divided by the shape stiffness is bounded by
\[
 Cr(d^{-1}+r^4/d^6)=O(r/d+r^5/d^6)
 =o(r^3/d^4),
\]
since d^3/r^2=1/L and r^2/d^2->0. For the antisymmetric variable it is bounded by
\[
 Cr(d^{-1}+r^2/d^4)=o(r/d^2).
\]
Thus for sufficiently small r,
\[
 \frac{d^2}{dt^2}\mu(z(t)+\widetilde b(t))
 \ge c''\{r^3m^2/d^4+rn^2/d^2+\|f\|_{H^1}^2/r\}.
\]
The center and shape coordinates determine the body; if the endpoints differ, at least one term is strictly positive. Strict convexity of the hit probability along this admissible fixed-area path then gives an interior point with hit probability below the common optimum, a contradiction. This proves uniqueness in each corner. Existence and D4 symmetry of the problem give exactly one optimizer near each of the four corners, and reflection in the diagonal fixing that corner leaves its unique optimizer invariant. No global branch continuation or numerical Hessian is used.

## 5. Stationary multiplier and switch scales
By the proved exact reflection symmetry, the Steiner center is (e,e), with e/d_*->lambda=(81/1220)^(1/3) from the earlier asymptotic localization. Let B=b/r. In the adjacent-corner chart g(s)=s+e(1-s)-r h_B((s,-1)), every fixed compact slope subinterval of (0,1) lies in the affine-law branch for sufficiently small r. Hence A4's curvature equation gives (r h_B((s,-1)))''=q on it. Since the uniform limit is
\[
 h_W((s,-1))=\frac{s+1+\int_0^1|u-s|du+\int_0^1(1-su)du}{12\sqrt A}
             =\frac{s^2-s/2+5/2}{12\sqrt A},
\]
its second derivative is 1/(6 sqrt A). Taking second divided differences on any fixed interval proves q/r->1/(6 sqrt A), in particular q<1/4 for all sufficiently small areas.

At the nearest corner the gap g(1) is O(e)<1; at the opposite corner g(1)=2-O(e)>1. At each adjacent corner g(1)=1-r h_B((1,-1))<1. Thus the exact corner pattern is FNNN with the far corner opposite the localization point. All switches are uniquely specified by monotonicity in A4's theorem. For the nearest near switch t_N and opposite far switch t_F (each occurs twice by reflection),
\[
 t_N(1-e)=e-rh_B((-t_N,-1)),\quad
 t_F(1-e)=e+rh_B((t_F,1)).
\]
It follows that t_N,t_F~e and
\[
 (t_F-t_N)/r\to 2h_W((0,1))=5/(12\sqrt A).
\]
At either adjacent near corner its two switches t_long,t_short satisfy
\[
 e(1-t_{\rm long})=r h_B((t_{\rm long},-1)),\quad
 (1-e)(1-t_{\rm short})=r h_B((1,-t_{\rm short})).
\]
Both tend to one, and h_W((1,-1))=1/(4 sqrt A), so
\[
 (1-t_{\rm long})e/r\to1/(4\sqrt A),\qquad
 (1-t_{\rm short})/r\to1/(4\sqrt A).
\]
These unequal seam scales are useful for rigorous continuation and root enclosure of the one-far stationary branch. The theorem supplies uniqueness for sufficiently small area but no explicit a_0 and no classification all the way up to the coexistence threshold.

## Review scope
The main proof is continuous analysis; no computational or Lean formalization is claimed. Independent review requested of the seam Hessian signs, the negative-chart cancellation, the uniform mixed estimates, and the area-normalized interpolation. This is stronger than local stability of a candidate: every possible global optimizer in the same corner belongs to the uniform neighborhood and the entire interpolating path remains admissible. It therefore resolves the exact small-area optimizer multiplicity question, conditional only on the previously proved localization and curvature statements.