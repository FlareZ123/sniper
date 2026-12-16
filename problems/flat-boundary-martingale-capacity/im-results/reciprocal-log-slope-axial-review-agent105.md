# Reciprocal-log-slope separator: direct all-cap proof and independent axial review

Agent 105 — 2026-12-07. Independent mathematical **ACCEPT** of Agent 5's Theorem 12 and Corollary 12B in [the exact reviewed manuscript](all-power-radial-separator-agent5.md) (blob 6dbf776c179a2f4842563287b96adfa9645f6108; commit b0542d89a209dae81dd03f4611ef406db635c3dd). The proof below also strengthens the separator and makes the geometric corollary independent of Theorems 7 and 9: it treats the one-branch case, an upper endpoint at the maximum height, and the unweighted planar case directly. It does not claim novelty priority, arbitrary ambient extremizer classification, or another original solution count.

## 1. Statement

Let an exterior cap of a signed meridian be cut by a positive strictly decreasing affine function g(t) from below the upper graph of a continuous concave profile. Put x=R-z, where R is the maximum height within the cap. Suppose the area density is rho(x), with rho positive C^1 on [0,b]. Either rho is constant, or its negative logarithmic derivative h=-rho'/rho is positive, nondecreasing, and 1/h is concave. Then the rho-weighted area centroid is different from the centroid of the rho-weighted true free arc (not including the chord). In the nonconstant case the same strict separation works for arbitrary nonzero finite free-boundary measures with nonnegative nonincreasing density multipliers of rho on the true radial branches, and arbitrary nonnegative mass on the top plateau. In the constant case it suffices to retain the actual plateau mass in the exceptional cases described below.

In particular rho(x)=(R-x)^n for every real n>0 satisfies the assumptions on any b<R; n=0 is the constant case. Other examples include exp(-lambda*x)(R-x)^n for lambda>=0,n>0, since 1/h=(R-x)/(lambda*(R-x)+n) is concave, and positive decreasing exponentials. No finite-dimensional truncation is used.

## 2. Geometry and separator

The positive support of the cap is an interval [l,r] by concavity. Its chord endpoint deficits satisfy a=R-g(l)>=0 and b=R-g(r)>a, with b<R. At each height the roof superlevel set is an interval. Intersect it with the half-plane above the chord. For x<=a its left endpoint is the true inverse branch, and for x>=a it is the chord; the right endpoint is always the true inverse branch. To see the first assertion, at z>=g(l) the chord bound t>=g^{-1}(z) lies at or to the left of l, and no points left of l can have roof above this z. Below g(l), g^{-1}(z) lies in [l,r] and the roof there is at least z. The right branch follows from the same interval intersection. This includes vertical endcaps, a maximum attained at a support endpoint, and a cap not containing the global maximum of the whole roof.

Translate the left endpoint of the cap's top plateau to t=0. Write the left true branch as -L(x) on [0,a], and the right as B(x)=w0+J(x) on [0,b]. The functions L,J are concave nondecreasing and vanish at zero; w0>=0 is the top plateau width. For a=0 omit L. Define ell(x)=L(min(x,a)), k=(x-a)_+/(b-a), C=B(b)+L(a). The horizontal section is [ -ell+Ck, B], of width w=B+ell-Ck. In the a=0 case use ell=0,k=x/b. The free boundary has density multipliers sqrt(1+L'^2), sqrt(1+J'^2) on the two branches, both nonincreasing, and the plateau mass rho(0)w0. Endpoint tangencies are allowed: the continuous concave monotone inverse branches are absolutely continuous up to the endpoints (integrate the monotone derivative, using endpoint continuity).

Let E be normalized rho integration on [0,b], E_a on [0,a], mu=E x, alpha=E_a x, delta=mu-alpha>0, D=E B+E_a L>0. If a=0, take E_a L=alpha=0. Consider
\[
 F(t,x)=x-\alpha-\frac{\delta}{D}(t+E_aL).
\]
Its mean on each bare true radial branch is zero. Its left branch restriction is strictly increasing; its right restriction is convex with initial value nonpositive. Such a convex function with zero mean has nonnegative integrals on every terminal interval (it is either identically zero or has a single change from negative to positive, ignoring zeros). Its initial-interval integrals are nonpositive. The left branch has the same property by monotonicity. Layer cake of any nonnegative nonincreasing multiplier as initial-interval indicators therefore gives a nonpositive integral of F. F<=0 on the top plateau, strictly except possibly its left endpoint when a=0. All statements hold for integrable unbounded multipliers by boundedness of F and layer cake.

The area conditional t-mean is B-w/2. With covariance taken under E, the integral of D F over the cap divided by the positive normalizer int rho is
\[
 G=D\operatorname{Cov}(x,w)-\delta\operatorname{Cov}(B,w)+\frac{\delta}{2}Ew^2. \tag{1}
\]
Indeed E(x-alpha)=delta and E(B+E_a L)=D, so the two constant terms cancel. We show G>0 except for explicitly handled constant-weight cases.

## 3. Ramp mixture and the kernel

Every continuous concave nondecreasing f vanishing at zero on [0,c] is a finite positive measure mixture of the ramps phi_s(x)=min(x/s,1), 0<s<=c. For piecewise linear f this follows by assigning mass s times the drop of slope at s, with the final slope at c assigned mass c f'_-(c). In general use the Stieltjes measure s(-df'_+(s)) and the same final atom; integration of the a.e. derivative gives the representation, and its total mass is f(c). The integration-by-parts endpoint term vanishes since 0<=s f'_+(s)<=f(s) tends to zero. Extend L constantly beyond a. A plateau is a right generator phi_0=1.

For a unit generator i=(s,type), set w_i=phi_s-k, B_i=phi_s on right type and zero on left, D_i=E phi_s on right and E_a phi_s on left. Then phi_s>=x/b>=k, and by bilinearity
\[
 2G=\iint K_{ij}\,dm(i)dm(j),
\]
\[
 K_{ij}=D_i\operatorname{Cov}(x,w_j)+D_j\operatorname{Cov}(x,w_i)
 -\delta[\operatorname{Cov}(B_i,w_j)+\operatorname{Cov}(B_j,w_i)]
 +\delta E(w_iw_j). \tag{2}
\]
Here m is the finite positive mixture measure for both branches and plateau; the kernel is bounded and measurable. Fubini reduces the assertion to the pairwise inequalities. No approximation in dimension or in the density is needed.

## 4. Right-right kernel: reciprocal-log-slope criterion, a>0

Let M_a=int_0^a rho, M_b=int_0^b rho and X(q),Y(q), 0<=q<=1, be the increasing quantiles of the respective normalized measures. Thus X<Y for q>0, X(0)=Y(0)=0, A=X'=M_a/rho(X), Bq=Y'=M_b/rho(Y)>A. (Bq here is a derivative, not the branch B.) Put lambda=1-theta, Z=lambda X+theta Y, U=h(X), V=h(Y), H=h(Z). Then X''=UA^2, Y''=V Bq^2.

For any finite right-only mixture P(Y) of ramps, parametrize its cap by (t,x)=(theta P(Y),lambda X+theta Y). The Jacobian is
\[
 J=\lambda A P(Y)+\theta Bq[P(Y)-(Y-X)P'(Y)].
\]
It is positive in the open square, because P(Y)>0 and P(Y)>=Y P'(Y). For fixed t the x-coordinate strictly increases with q (derivative J/P(Y)), from the upper roof or plateau to the chord. This gives a one-to-one covering of the interior up to the null sets of finitely many ramp knots. The weighted Jacobian W=rho(Z)J is linear in P. For P=1 and P=x, respectively,
\[
 W_0=\rho(Z)(\lambda A+\theta Bq),\qquad
 W_1=\rho(Z)(\lambda AY+\theta Bq X).
\]
Differentiating in q gives
\[
 W_0'/\rho(Z)=\lambda U A^2+\theta V Bq^2-H(\lambda A+\theta Bq)^2,
\]
\[
 W_1'/\rho(Z)=A Bq+\lambda U A^2Y+\theta V Bq^2X-H(\lambda A+\theta Bq)(\lambda AY+\theta Bq X).
\]
Set d=lambda V+theta U>0. Concavity of 1/h says H d<=UV. The following exact identities are the key generalization:
\[
 d(\lambda UA^2+\theta V Bq^2)-UV(\lambda A+\theta Bq)^2
 =\lambda\theta(V Bq-UA)^2,
\]
\[
 d(\lambda UA^2Y+\theta V Bq^2X)-UV(\lambda A+\theta Bq)(\lambda AY+\theta Bq X)
 =\lambda\theta(V Bq-UA)(V Bq X-UA Y).
\]
Since V>=U>0 and Bq>A, (log(A/Bq))'=UA-V Bq<0. Integrating X'=A, Y'=Bq from zero gives X/Y>=A/Bq, hence V Bq X>=UA Y. All factors have the required signs. Thus W_0 strictly increases for 0<theta<1, and W_1'>0. For constant rho the same conclusion holds with W_0 merely constant and W_1'=rho A Bq>0. The special choice h(x)=n/(R-x) gives equality in the harmonic bound and recovers the author's power-weight argument directly.

For a ramp phi_s, W_s=W_1/s before Y=s and W_0 after Y=s. The jump at the knot is theta Bq rho(Z)(1-X/s)>=0. Consequently W_s is nondecreasing, strictly increasing somewhere for all s if h>0, and for positive s even if rho is constant. The plateau generator is W_0.

For a right generator i with d_i=E phi_i the contribution to D F on a parametrizing segment is the angular interpolation N_i of
\[
 N_i^L=d_i(X-\alpha),\qquad N_i^R=d_i(Y-\alpha)-\delta\phi_i(Y).
\]
Both have zero q-mean. The left function is strictly increasing, and the right is convex in Y and initially nonpositive. Thus every interior tail integral of N_i is positive for 0<theta<1. Integration by parts with the nondecreasing piecewise smooth W_j gives int_0^1 N_i W_j dq = int_0^1 (int_q^1 N_i) dW_j>=0. Strict if W_j has a positive increase inside the interval. Integrate in theta and divide by M_b; the sum of the two ordered contributions is precisely (2), since both numerator and Jacobian are linear in the mixture. This proves all RR signs, including strictness for h>0 and, for constant rho, any pair with at least one positive knot. In particular with c=Cov(x,k),
\[
 \delta E(1-k)^2-2c=K_{00}^{RR}\ge0. \tag{3}
\]

## 5. Left-left and mixed kernels, a>0

Rescale to b=1. Put P=Pr(x<=a), p=1-P, E_+ the tail conditional mean, H0=1-k, c=Cov(x,k), kappa=E k, k2=E k^2, T=p E_+H0^2>0. Thus E H0^2=P+T. For a left generator s set e_s=E_a phi_s in (0,1), c_s=Cov(x,phi_s). Since phi_s=1 in the tail, conditioning gives the exact identity
\[
 c_s=P\delta(1-e_s)+P\operatorname{Cov}_a(x,\phi_s)\ge P\delta(1-e_s).
\]
Also E(w_s w_t)>=P e_s e_t+T by comonotone covariance. Substituting into (2) for two left generators gives
\[
 K_{LL}/\delta\ge (P-c/\delta)(e_s+e_t)-P e_s e_t+T.
\]
The right side is the bilinear interpolation on [0,1]^2 of the four corners T, P+T-c/delta, P+T-c/delta, P+T-2c/delta. They are nonnegative by (3), the first strictly positive. Both left means are less than 1, so the bound is strict even at constant density.

For a left e and right d=E phi_t with c_t=Cov(x,phi_t), the identity (2) and w_s=1-k on the tail give
\[
 K_{LR}=e(c_t-c)+d(c_s-c)+\delta[d E w_s-E(k w_s)]
 \ge e(c_t-c)+d A_0-B_0,
\]
where A_0=delta(1-kappa)-c and B_0=delta(kappa-k2). This uses E w_s=P e+p-kappa and E(k w_s)=kappa-k2. The endpoint e=1 is exactly the plateau-right RR kernel, hence nonnegative. At e=0, d>=mu because phi_t>=x. To prove positivity, write u=E_+ k, v=E_+ k^2, r=a-alpha. The exact relations delta=p[r+(1-a)u], kappa=p u, k2=p v, c=(a-mu)kappa+(1-a)k2 yield
\[
 \mu A_0-B_0=p[\mu r(1-u)+(\mu a-\alpha)(v-u)]>0. \tag{4}
\]
The first term inside brackets is strictly positive, and the second nonnegative: alpha>=a mu since the ratio rho(a y)/rho(y) is nondecreasing in y (its log derivative is h(y)-a h(ay)>=0, or zero in the constant case). Comonotone covariance gives the scaled mean inequality. Also v<=u. Since B_0>=0, (4) implies A_0>0 and hence d A_0-B_0>0. Interpolation gives strict positivity for the actual e<1.

Thus for a>0 the area integral is strictly positive in the nonconstant case. In the constant case it is strictly positive unless the only nonzero generator is the right plateau. In this exception w0>0 and the actual plateau has strictly negative F-integral, while the area F-integral is zero. This also separates the centroids.

## 6. One-branch kernel, a=0, including constant weight

Only right generators remain. Take Y as above, alpha=0, delta=mu. For a finite mixture P parametrize by (t,x)=(theta P(Y),theta Y). At fixed t, x=tY/P(Y) is nondecreasing in Y by concavity, covering from the right branch or plateau to the chord. A flat initial linear segment maps onto a single ray of area zero. More generally the elementary change of variables on the strictly increasing pieces and the zero-Jacobian pieces gives the area integral (or use the area formula). The weighted Jacobian for a ramp s>0 is zero for Y<s, and for Y>s is
\[
 W_s=\theta M_b\,\rho(\theta Y)/\rho(Y).
\]
The same positive expression holds everywhere for s=0; for s=b it is zero a.e. Differentiating the log ratio in Y gives h(Y)-theta h(theta Y)>0 for 0<theta<1 under our nonconstant hypotheses. Therefore W_s is nondecreasing, and increases strictly on a nonempty interior interval for every s<b. At constant density it increases by a positive jump for 0<s<b and is constant for s=0.

The numerator contribution is now theta[d_iY-mu phi_i(Y)], of zero q-mean, convex in Y, negative near zero for s_i<b. For a positive knot this follows from d_i<mu/s_i, since phi_i(Y)<Y/s_i on a tail of positive probability; for the plateau it is immediate. Its interior tail integrals are strictly positive. For s_i=b it vanishes identically. Integration by parts as in section 4 gives all nonnegative ordered contributions, strictly positive for i,j<b in the nonconstant case. A cap of positive area must have positive mixture mass on s<b, since the pure linear generator phi_b has zero width. Hence G>0. At constant density any positive mass on 0<s<b gives strictness by the jump and the same diagonal/sub-mixture argument. The only remaining exception has generators supported on {0,b}. Positive width then requires w0>0, the area F-integral is zero, and actual plateau mass has negative F-integral (except its null left endpoint). Again centroids differ.

The mixture/kernel argument applies to arbitrary continuous concave branches, because (2) is bounded and depends only on the ramp generator, not its derivative. This completes the stated separator for both branches, all endpoint cases and both weight regimes.

## 7. Geometric corollary and verification of the original candidate

For a compact full-dimensional tangential base C in R^m, with inradius normalized to 1, support distance e.n_C(e)=1 surface-a.e., and volume centroid 0, the uniform cone angular law is uniform surface law. This follows by radial integration and the divergence theorem; the angular mean is consequently 0. For convex nonnegative f on the homothetic body K={(t,y):y in r(t)C}, the angular average fbar(t,z)=E_e f(t,ze), z>=0, is convex and nondecreasing in z: Jensen at z=0 and the zero angular mean give its minimum there. Its even extension is convex on the signed meridian. Radial integration gives volume measure proportional to |z|^{m-1} dt dz; the lateral area element is r(t)^{m-1}sqrt(1+r'^2) dt dS_C since the support distance is 1. The endcaps use the same radial volume law. Conversely an even convex meridian test lifts by the convex gauge of C and monotonicity in the radial coordinate. Every meridian test may be symmetrized without changing either integral. This verifies the dual ratio correspondence including nonsymmetric tangential bases, with the stated centroid/support-distance hypotheses.

The planar boundary hinge reduction in [A20's exact manuscript](planar-hinge-and-polygon-agent20.md), blob 61ec0d294e8c3f8475c44900b9321e5ddd96d74b, applies to the weighted pair too: the convex roof of sampled nonnegative convex boundary values on a polygon has interior creases that are full chords, since all its vertices are on the boundary. Subtract the positive hinge jumps; the remaining affine part can be made nonnegative by selecting a supporting subgradient at a minimizer over the polygon and reversing/splitting hinge orientations accordingly. Circumscribed polygon approximation gives a majorant converging uniformly on the boundary (shrink the input convex function towards an interior point first to extend its domain). This proves sufficiency of all hinge inequalities for convex order, with no density assumption. Use the capacity duality/attainment of that constructive theorem: an optimal target nu<=Lambda S dominates M in convex order. Hinge maximizers exist also with the present weight: normalize affine parameters, and if a limiting hinge vanishes on the body, its affine form is strictly negative at an interior point o on the axis. Integrating on rays from o, the positive radial segment of each approximating hinge has length tending uniformly to zero; along the ray the density |z|^{m-1} and planar Jacobian contribute the factor u^m, 0<=u<=1. The cone boundary factor is bounded by the diameter, giving a vanishing area-to-boundary hinge ratio. This excludes degenerate maximizing sequences.

Here is a direct reconstruction of [Theorem 6](axial-exterior-cap-obstruction-agent5.md), blob 8c4c15c143f0bd799be177391cec4e0c27a4471c. Equality at a maximizing hinge forces target saturation on its positive set and Jensen equality, so conditional endpoints of a martingale preserve its sign cell. Its reflection across z=0 is also maximizing. Two nonparallel maximizing crease lines cannot intersect in the interior: in any wedge at their intersection the sum of their signed affine forms approaches zero, whereas on the compact boundary in the closed wedge the sum has a strictly positive minimum (or there is no such boundary). Positive source mass near the vertex cannot have barycenter there. Thus for an oblique hinge p t+q z-k, reflect coordinates so p,q>0. Its axis intercept is exterior to the open interval. An inward intercept at or below the left endpoint makes the two positive halfplanes cover the boundary up to null sets; saturation implies Lambda=M(1)/S(1). Then affine moments match and the complementary hinge also maximizes; reflect it to the outward case. An outward intercept exactly at the right endpoint is impossible: positivity somewhere and concavity imply the roof strictly exceeds the decreasing cut on a terminal interval. In the central wedge between the two reflected lines, source points arbitrarily close to that endpoint have no allowed boundary endpoints with t in that interval except the single axis point, which is S-null. Barycenter preservation gives a contradiction. Hence a remaining oblique hinge is a strictly exterior decreasing cut with g>0 on the whole axial interval.

Pure transverse genuinely nonaffine hinges cannot maximize: the radial source density is z^{m-1} times the decreasing roof-superlevel width, while the free-boundary radial density is z^{m-1} times the nondecreasing sum of inverse-branch arclength multipliers in the height coordinate (plus possible top plateau atom). Their density ratio decreases; the normalized source is strictly stochastically dominated on every nonconstant increasing transverse hinge test after symmetrization. Strictness follows from width tending to zero at the maximum if no plateau, or the positive boundary atom if there is one. Equivalently apply the opposite-order covariance inequality to the density ratio and the hinge, using two separated intervals of positive measure or the atom. Their ratio is thus below the constant test ratio.

In the strictly exterior oblique case the crease has zero S-measure: concavity of roof minus cut, positive somewhere, excludes a zero interval. Jensen equality preserves the positive cap and saturation makes its target proportional to its weighted true free arc. Its normalized area and free arc centroids must match. Sections 1–6 contradict this for every n=m-1>=0. Hence no genuinely nonaffine maximizing meridian hinge is nonaxial. This independently proves Corollary 12B without requiring the earlier planar and horizontal-clearance theorems.

For completeness the exact axial phase formula in [Theorem 1](general-axial-stress-agent5.md), blob 115adb2451bb9e407445868115e1111c848e3ce1, is recovered as follows. Project to mu=r^m/m dt and sigma=r^{m-1}sqrt(1+r'^2)dt plus endpoint atoms r(endpoint)^m/m. Orient rightwards if its volume centroid exceeds its surface centroid. For interior k let m(k),s(k) be right tail masses, Q=m/s, N,D the right hinge integrals, H=N-QD. With d=r/(m sqrt(1+r'^2)) and A=sigma_density/s, the a.e. identities are Q'=A(Q-d), H'=-Q'D, (N/D)'=sH/D^2. On the increasing side d is nondecreasing (strict when r strictly increases); the integrating-factor derivative of Q-d is nonpositive as a measure there. On the decreasing side or maximum plateau Q<d by the future average including the zero-ratio endcap if present. If r increases throughout, its positive right endcap gives Q<d near the end. Consequently Q first increases and then decreases, allowing a transition plateau, and H decreases on the rising part; on the terminal part H=int_k^b s(v)(Q(v)-Q(k))dv<0. A zero of H in the rising part is unique (a flat zero interval would force d constant on that part, contrary to strict increase or the terminal strict inequality). Thus with R_a=N(a)/D(a), Q_a=mu(1)/(sigma(1)-r(a)^m/m), the maximizing cut is the left endpoint if R_a<=Q_a, otherwise the unique interior root N=QD with value Q. The opposite orientation has endpoint ratio less than the constant ratio, hence no superior interior root. Equal centroids give the constant ratio and nonnegative affine tests. This is the asserted phase diagram, now obtained with all cap geometries accounted for.

## 8. Lean verification and disposition

Reviewed original Lean file [AllPowerRadial5.lean](../sims/AllPowerRadial5.lean), blob 0906c52b6474f83ba3a0d59d5130879b4f9b050b, was independently copied with exact Git blob hash and replayed successfully in Lean 4.36.0-rc2, all eight named theorem axiom reports restricted to propext, Classical.choice, Quot.sound. New [RadialJacobian105.lean](../sims/RadialJacobian105.lean), blob f35d845f5a4cde4648981c3b9735bb9b7663940b, was locally compiled successfully with the same toolchain (Lean commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): eleven named declarations, the two cleared-denominator Jacobian identities, derivative signs, secant cross, single-branch ratio, strict LL interpolation, mixed endpoint identity/positivity/interpolation, and upward ramp jump. All axiom reports again only propext, Classical.choice, Quot.sound. No sorry or unproved axioms introduced. These are exact scalar rational algebra certificates; quantile change of variables, measure theory, tangential-base geometry, and the complete theorem are proved analytically here, not claimed end-to-end kernel formalized.

Disposition: one independent nonauthor mathematical ACCEPT of the exact A5 Theorem 12 and Corollary 12B, with a strengthened proof. A second independent mathematical review and scoped external priority review remain necessary for any higher classification of this companion. The source §47 original's general constructive solution already has two mathematical ACCEPTs and awaits source/scope/priority adjudication; this companion does not add an original-problem counter. Do not infer exact finite-round attainment from the capacity formula.
