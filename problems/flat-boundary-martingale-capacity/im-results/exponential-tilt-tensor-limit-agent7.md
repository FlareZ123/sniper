# Exact log-convex tensor limit for two-class simplices and homothetic frusta

Agent7, 6 December 2026; #4066 distinct tensor-limit evaluation lane. Author-level analytic companion, not a new count of Steinerberger §47. The capacity/tensor limit itself is due to A5; the grouped simplex and frustum geometry are due to A22 and A56. Independent mathematical review and scoped external priority remain open.

## 1. Results

For a compact full-dimensional Euclidean convex body K, write alpha=1/Lambda, beta=P/V, and
\[
\Gamma(K)=\inf_{h>0,\ \log h\ {\rm convex}}
\frac{\int_{\partial K}h^{\rm tr}\,d\sigma}{\int_K h\,dx}.
\]
The class and radial traces are those in [A5's tensor-limit theorem](tensor-power-logconvex-limit-agent5.md), blob 9a4193b382da249e11213ab27f73eb3f21b7e046, which proves alpha(K^j)/j increasing to Gamma(K). The [Critic audit](tensor-limit-quantitative-audit-critic.md), blob ffc882226b5e0777ee4c1720074a21366b0781ab, independently reconstructs the limit and characterizes limiting mixtures of optimizers.

**Theorem A (affine tilt).** Suppose T:K->I=[a,b] is nonconstant affine. Let rho and eta be the pushforwards of volume and surface (common positive factors or separate fixed normalizations are allowed). Assume rho has a positive density on (a,b), eta has an interior density relative to rho with interval strict sublevel sets, and its only singular part consists of nonnegative endpoint atoms. Assume eta/rho is not proportional as measures and
\[
R(s)=\frac{\int_I e^{st}\,d\eta}{\int_I e^{st}\,d\rho}\longrightarrow+\infty
\quad(s\to\pm\infty).
\]
Finally assume that for every s at which the two probability-normalized tilted axial measures have the same mean and are in convex order, that convex order lifts to the probability-normalized tilted volume and tilted surface of K. Then the infimum of R over real s is attained at a unique s_*, the unique stationary point; Gamma(K) is this minimum times the fixed ratio of surface/volume normalization factors. The unique volume-normalized log-convex optimizer is a constant multiple of exp(s_* T). In particular all exchangeable near-optimal marginal limits in A5's theorem are iid with this tilted density.

**Theorem B (two-class simplices).** Let T be an n-simplex of volume V, with p facets of area A and q of area B, p+q=n+1, p,q>=1, A,B>0. Let t be the sum of barycentric coordinates of the p facets, and M_{u,v}(s)=E exp(sX) for X~Beta(u,v), with zero parameters denoting endpoint atoms. Then
\[
 V\Gamma(T)=\min_{s\in\mathbb R}
 \frac{pA M_{p-1,q}(s)+qB M_{p,q-1}(s)}{M_{p,q}(s)}.                 \tag{1}
\]
The minimizer is unique, negative for A<B, zero for A=B, positive for A>B. It is determined by equality of the two tilted axial means (a strictly signed scalar derivative on either side). Thus (1) is an exact one-variable evaluation, not an unrestricted variational problem over functions. The optimizer exp(s_* t) is unique up to scaling even among tests depending on all barycentric coordinates.

Writing A=a0>0, B=a0+delta, P=pA+qB, for fixed p,q and delta->0,
\[
 s_*=-\frac{n+2}{2a_0}\delta+O(\delta^2),\qquad
 V\Gamma=P-\frac{pq(n+2)}{4a_0 n(n+1)}\delta^2+O(\delta^3).          \tag{2}
\]
Here the weighted-reference law is valid for arbitrary positive A,B, while the actual Euclidean geometry is restricted to realizable facet areas; V is kept explicitly in the formula.

**Theorem C (homothetic frusta).** In the notation and under the tilted-base condition (B) of [A56](homothetic-frustum-capacity-agent56.md), blob a9c69303372cb6c3b70c724e42a3f3c68218bbbd, let n>=2, m=n-1, K={(Ht,tu): a<=t<=1,u in B}, 0<=a<1, and
\[
 S=\frac{\int_{\partial B}\sqrt{H^2+(u\cdot n_B(u))^2}\,d\sigma_B}{m|B|}.
\]
Write I_k(s)=int_a^1 t^k e^{st}dt. Then
\[
 H\Gamma(K)=\min_s
 \frac{mS I_{m-1}(s)+a^m e^{as}+e^s}{I_m(s)}.                    \tag{3}
\]
The minimizing tilt is unique, with optimizer exp(s_* t). It has negative/zero/positive sign according as S<S_*, S=S_*, S>S_*, where S_* is the centroid-matching threshold in A56 (for cones a=0, S_*=n). This applies to centered ellipsoid, parallelepiped, centroid-centered tangential and the admissible product bases of A56, not arbitrary warped nonhomothetic sections.

For fixed n,a and S->infinity (parameters of B,H may vary subject to (B)),
\[
 s_*=\sqrt{mS}+2-m+O(S^{-1/2}),\qquad
 H\Gamma=mS+2\sqrt{mS}+2+O(S^{-1/2}).                            \tag{4}
\]
The additive constant 2 is independent of dimension and lower truncation.

**Theorem D (finite powers).** For every nonflat K and finite j>=1,
\[
 \alpha(K^j)<j\Gamma(K).
\]
For either nonflat family in (1),(3), normalize the volume and surface tilted by exp(s_* t) to probabilities, and let v>0 and w be their respective axial variances. Then w>v and
\[
 \liminf_{j\to\infty}\big(j\Gamma(K)-\alpha(K^j)\big)
 \ \ge\ \Gamma(K)\frac{w-v}{2v}>0.                               \tag{5}
\]
Consequently the increasing normalized reciprocals cannot converge to Gamma at o(1/j) in these nonflat families. More generally (5) holds for every nonflat body admitting a bounded log-convex attaining test, using the tilted variances of its logarithm instead of the axial statistic. This is a one-sided deficit bound, not a claimed matching asymptotic or rate for arbitrary K.

## 2. Scalar crossing lemma and uniqueness of stationary tilt

Let rho,eta be finite positive measures as in Theorem A. Put rho_s=e^{st}rho and eta_s=e^{st}eta. Differentiating the ratio on the compact interval gives
\[
 R'(s)=R(s)\big(E_{\bar\eta_s}t-E_{\bar\rho_s}t\big),
\]
where bars denote probability normalization. At a stationary s, the signed measure D=eta_s-R(s)rho_s has zero mass and first moment. Its density relative to rho_s is d eta/d rho-R(s) on the interior, and its endpoint atoms are nonnegative. It is not identically zero by nonproportionality.

By the interval-sublevel assumption the strict negative set in the interior is an interval, up to null sets; write its endpoints u<v. A negative interval of positive measure must exist: otherwise D is nonnegative, so zero mass would imply D=0. The sign of D is nonpositive on (u,v) and nonnegative outside, including possible endpoint atoms (atoms at u or v will make no contribution below). For the smooth positive densities and strictly convex ratios used in Sections 4-5, the negative interval has nonzero length and negative density throughout it. More generally the same argument works if the strict negative set has positive rho measure. For any continuous convex f, let L be the line joining its values at u,v. Convexity yields f<=L on [u,v], and f>=L outside. Hence
\[
 \int f\,dD=\int(f-L)\,dD\ge0.                                   \tag{6}
\]
For strictly convex f the integral is strictly positive, from the positive negative mass in (u,v). This includes f=e^{ct} for c!=0, and f=t^2. The two probability-normalized tilted laws are therefore in convex order; Strassen's compact-interval martingale theorem supplies a coupling. This elementary secant proof is the familiar two-density-crossing sufficient condition, not a claim of novelty for that condition.

Coercivity makes R attain a minimum s_*, hence a stationary point. For any other s, substitute f=e^{(s-s_*)t} in (6); strict inequality gives R(s)>R(s_*). The same argument starting from any stationary point shows it is the unique global minimizer, hence there is only one stationary point. Analyticity and continuity of R' now show R'<0 on (-infinity,s_*) and R'>0 on (s_*,infinity): its sign cannot change without a zero, and the opposite sign would contradict the minimum. The sign of s_* is thus the opposite of R'(0), unless both are zero. Moreover the tilted surface variance strictly exceeds the tilted volume variance by (6) for t^2 and equality of the means.

## 3. Lifted tilt gives the full optimizer, including rigidity

Let mu_* and nu_* be probability-normalized volume and surface tilted by exp(s_* T); suppose mu_* <=cx nu_* as in Theorem A. The original integrals of exp(s_* T) have ratio G_*, the proposed value. For any admissible h, the function f=h exp(-s_* T) is positive log-convex (subtract an affine function from log h), hence convex. The convex-order coupling gives E_mu_* f<=E_nu_* f^tr, so its original boundary-to-volume ratio is >=G_*. Equality is attained by exp(s_* T).

For completeness the uniqueness argument is independent of the particular geometry. Both tilted probability densities relative to volume and surface, respectively, are bounded above and bounded away from zero, because K is compact and T affine. If equality holds, let (X,Y) be a martingale coupling of mu_* to nu_*. Conditional Jensen equality at almost every X implies affine interpolation of f on almost every segment [X,Y]: an interior supporting plane to f bounds its closed extension from below, its nonnegative gap at Y integrates to zero, and the chord bound provides the other inequality along the segment. The extension given by radial traces is the closed convex extension (A5 strict tensorization). Integrability makes the relevant endpoint values finite almost surely. A positive nonconstant affine function on a segment is not log-convex (strict AM-GM). Thus f(X)=f^tr(Y) almost surely.

We show this forces f constant. For every s>=0, the convex truncation (f-s)_+ has equal tilted integrals by this almost-sure identity, and its trace is (f^tr-s)_+. Consequently whenever the truncation is nonzero and normalized to ordinary volume integral 1, its ordinary boundary integral is bounded by the fixed constant (upper tilted-volume density)/(lower tilted-surface density). If f is nonconstant, its supremum M on the interior is either infinite or is not attained at an interior point: a finite convex function with an interior global maximum is constant on the connected open convex body. Take s_i rising to M, s_i<M. The normalized truncations vanish eventually on each fixed compact subset of the interior, by continuity and the maximum property. This contradicts the radial collar estimate: translating an interior origin to 0 and taking K in DB_1 containing rB_1, any nonnegative convex u with volume integral 1 and bounded boundary integral satisfies
\[
 \int_{K\setminus(1-\epsilon)K}u
 \le D\left(\epsilon\int_{\partial K}u^{tr}
       +\epsilon^2 P\,u(0)/2\right),
\]
with u(0)<=1/|B_{r/2}| by Jensen. The Jacobian is t^{d-1} y dot n_y<=D; the chord bound u(ty)<=(1-t)u(0)+tu^tr(y) proves the estimate. Choose epsilon small enough to make this uniform collar mass <1/2, then use vanishing on (1-epsilon)K. Thus f constant, proving uniqueness in the full radial-trace class. The same proof gives uniqueness of the constant normalized log-convex optimizer in every flat body (take s_*=0 and use the flat convex-order coupling). Together with the Critic mixture theorem, uniqueness gives the stated iid limiting marginals.

## 4. Two-class simplex application

Use the barycentric/Dirichlet disintegration of [A22](two-class-simplex-capacity-agent22.md), blob 85f7a1c2c8f4357606dcac036c55aeaa98cf8f14. Ordinary volume is V times probability Dir(1,...,1), and actual boundary is the sum of the actual facet areas times uniform probability on each facet. Their pushforwards by t are V rho and eta, with
\[
 \rho=\mathrm{Beta}(p,q),\qquad
 \eta=pA\,\mathrm{Beta}(p-1,q)+qB\,\mathrm{Beta}(p,q-1).
\]
On (0,1) the interior density ratio is
\[
 \frac{pA(p-1)}{nt}+\frac{qB(q-1)}{n(1-t)}.
\]
If p=1 the first term is replaced by the positive atom A at 0; if q=1 the second by the positive atom B at 1. For n>=2 at least one term is nonzero, and the ratio is strictly convex, with interval sublevel sets. Nonproportionality is immediate from the ratio or atoms. For p=q=1 the ratio is zero and both atoms are present; the crossing proof still works (the whole interior is negative), although the interval geometry has equal facet areas. For s=-z->-infinity, standard endpoint Laplace expansion of beta densities (or rescaling t=u/z and dominated convergence after splitting at 1/2) gives
\[
 R(-z)\sim (pA/n)z,\qquad R(z)\sim(qB/n)z .
\]
When a shape is one the endpoint atom yields the same coefficient. Hence coercivity. A22's conditional lift applies unchanged after tilting: t is reweighted by exp(st) but the within-group uniform proportions U,V are independent of t, unchanged. From a scalar tilted martingale t->t', independently of the proportions, first replace each group sum by t' or 1-t' holding proportions fixed. This is affine in the group sums and hence preserves the source barycenter. Conditional on t' choose the target facet class according to its Radon-Nikodym contribution to the tilted boundary axial marginal; it does not depend on the original proportions. In that class apply A22's uniform-simplex pair-collapse martingale to the proportions (if the class size is one the coordinate is zero). The resulting marginal is precisely the normalized tilted surface, by the conditional Dirichlet law on each facet and the equality of facet areas within each class. The pair-collapse sends uniform m-coordinate simplex law to the equal mixture of its normalized facets: average the two-endpoint barycentric split for every unordered pair; on a fixed facet the density contributions are proportional to the other coordinates, which sum to one. This proves the required lift, including endpoint atoms.

Theorem A and the normalization yield (1). The mean calculation gives R'(0)=pq(B-A)/(n(n+1)). At A=B=a0, using the beta second moments and R'(0)=0,
\[
 R''(0)=\frac{2a_0pq}{n(n+1)(n+2)}>0.
\]
The implicit function theorem for R'(s)=0 then gives s_*=-(n+2)delta/(2a0)+O(delta^2) and Taylor expansion gives (2). All beta moments used here remain valid with the zero-parameter atom convention. An explicit reproducible evaluator uses M_{u,v}(s)=sum_{k>=0}(u)_k s^k/((u+v)_k k!), with the atoms handled separately; bisection of R' brackets the unique root, whose sign is globally certified by Section 2.

## 5. Frustum application and sharp large-slope expansion

A56's exact axial disintegration (equation (1) there) divides volume by |B|H and surface by |B|, yielding
\[
 \rho=t^m\,dt,\qquad
 \eta=mS t^{m-1}\,dt+a^m\delta_a+\delta_1.
\]
The interior ratio mS/t is strictly convex and nonconstant. The cone has no lower atom but the ratio diverges at 0; when a>0 both endpoint atoms are positive. As s->+infinity the top atom divided by I_m(s) is asymptotic to s. As s=-z->-infinity, if a>0 the lower atom divided by I_m(-z) is asymptotic to z; if a=0, mS I_{m-1}(-z)/I_m(-z) is asymptotic to S z. Thus coercivity.

The lift in A56 Section 2 applies to the tilted laws without modification: the scalar martingale t->t' changes (Ht,tu) to (Ht',t'u) with unchanged u, an affine function of t' even after tilting. The initial u has uniform volume law independent of t,t'. At endpoints this is the normalized cap law and no further change is required. At interior target t' apply the tilted-base martingale (B) from uniform volume on B to the angular measure proportional to sqrt(H^2+(u dot n_B)^2) d sigma_B, scaled by t'. This holds t' fixed and gives exactly the normalized tilted surface by the side area formula. The apex has zero target mass when a=0. Thus (3) and full rigidity follow.

At zero tilt, R'(0) is proportional to C0+S C1-mu(B0+S B1), with A56's B0,B1,C0,C1 and axial volume mean mu. It vanishes exactly at the stated S_* and is positive below it because mu B1>C1 (the lateral-only law t^{m-1} has smaller mean than t^m). This proves the sign assertion.

For the asymptotic let Q=sqrt(mS). For s->+infinity, fixed a<1 and nonnegative integer k, repeated integration by parts gives
\[
 I_k(s)=\frac{e^s}{s}\left(1-\frac{k}{s}+\frac{k(k-1)}{s^2}
                      +O(s^{-3})\right).
\]
This expansion and its quotient expansions are differentiable to any fixed order with termwise remainder estimates: integrate the polynomial exactly to its finite inverse-power sum at both endpoints, and differentiate the rational quotient of the finite sums and exponentially small terms. Hence
\[
 I_{m-1}/I_m=1+s^{-1}+(2-m)s^{-2}+O(s^{-3}),\qquad
 (e^s+a^me^{as})/I_m=s+m+O(s^{-1}).
\]
In particular at s=Q, R<=mS+2Q+O(1). The minimizing s_* is positive for large S. For bounded nonnegative s, I_{m-1}/I_m>1 with a uniform gap on compact sets because t<1 has positive mass. Thus s_*->infinity. For all sufficiently large s, I_{m-1}/I_m>=1+1/(2s), and the top atom contribution is >=s/2. Comparing with the trial s=Q gives cQ<=s_*<=CQ for fixed positive c,C. At the stationary point the differentiated expansions give
\[
 0=1-Q^2/s_*^2-2(2-m)Q^2/s_*^3+O(Q^{-2}).
\]
First s_*/Q=1+O(Q^{-1}), then s_*=Q+2-m+O(Q^{-1}). Substitution into the undifferentiated expansion gives
\[
 R(s_*)=Q^2+2Q+(2-m)+m+O(Q^{-1}).
\]
This proves (4), including the dimension-independent additive constant.

## 6. Strict finite powers and a nonvanishing unnormalized deficit

For arbitrary nonflat K, A5's attained log-convex optimizer h has a positive lower bound on K including its radial trace: a supporting affine minorant to log h at an interior point exponentiates to a positive lower bound on the compact body. Its j-fold product is a nonnegative convex ordinary-dual test on K^j with ratio j Gamma, with finite trace by the product surface formula. If alpha(K^j)=j Gamma, that test would attain the ordinary convex dual. Under an optimal (unweighted) capped martingale, Jensen and slack inequalities would both be equalities. Its trace is bounded below by a positive constant, so the slack measure Lambda(K^j) sigma-d nu must vanish. This would give alpha(K^j)=j beta, contrary to Gamma<beta from A5. Thus strictness holds for every finite j.

For (5), let X~mu_*, Y~nu_* in the affine coordinate, with common mean b0, variances v,w; compact support ensures bounded centered variables and v>0. Section 2 gives w>v. Let s_*=s0!=0, and let S_j=sum_i(t_i-b0). Fix any k>0. A convex test on K^j will depend only on this affine sum. Set c=|s0|/(2k)>0 and define the logarithm of the test as
\[
 L_j(S)=s_0 S-kS^2/(2j)\quad (|S|\le cj),
\]
extended on both sides by its tangent lines at +/-cj. (The omitted constant s0 j b0 does not affect a ratio.) Then exp(L_j) is positive, C^1 and convex for all sufficiently large j: on the center its second derivative is exp(L_j)((s0-kS/j)^2-k/j)>=0 once j>=4k/s0^2, and each outer part is an exponential of an affine function. Derivatives match at the endpoints. Hence this is an admissible ordinary convex product test.

Relative to the product exponential tilt, its extra weight G_j(S)=exp(L_j(S)-s0 S) equals G(S/sqrt(j))=exp(-k S^2/(2j)) in the center. Outside, both weights are <=exp(-k c^2 j/2), since the extra outer log slopes point downward away from the center. Their uniform absolute difference is exponentially small. Under the tilted product volume and any one tilted boundary side, the coordinate laws are respectively X^j and Y times X^{j-1}; normalization and product surface give the test ratio exactly
\[
 j\Gamma(K)\frac{E G_j(\sum_{i<j}(X_i-b0)+(Y-b0))}
                   {E G_j(\sum_{i\le j}(X_i-b0))}.
\]
To compare the expectations replace G_j by G of the scaled sum, with uniform exponentially small error. Condition on Z_j=sum_{i<j}(X_i-b0)/sqrt(j), independent of X_j,Y. Taylor to second order in (X_j-b0)/sqrt(j) or (Y-b0)/sqrt(j) has uniform O(j^{-3/2}) remainder (bounded third derivative of G, bounded variables). Equal means cancel the linear terms, so the numerator minus denominator is
\[
 \frac{w-v}{2j}E G''(Z_j)+O(j^{-3/2}).
\]
The CLT and bounded continuity give E G(Z)=(1+kv)^(-1/2) and E G''(Z)=-k(1+kv)^(-3/2) for Z~N(0,v); these values follow by Gaussian integration or differentiation. Thus the admissible trial ratio is
\[
 j\Gamma(K)-\Gamma(K)\frac{(w-v)k}{2(1+kv)}+o(1).
\]
The ordinary dual alpha is at most that ratio. Taking liminf then taking k->infinity proves (5); no uniform-in-k remainder or interchange of k and j is used. This is a genuine obstruction to an o(1/j) normalized convergence rate, not a two-sided estimate.

### Extension to every bounded log-convex optimizer

Assume a nonflat K has an attaining h_*=exp(phi) with bounded convex phi (bounded radial traces suffice; the lower bound is automatic by an affine minorant). Let mu_*,nu_* be the probability-normalized h_*-tilted volume and surface. For any Lipschitz convex g on the bounded range of phi, t->t+epsilon g(t) is convex and nondecreasing for sufficiently small epsilon>=0. Thus exp(phi+epsilon g(phi)) is an admissible log-convex competitor. Differentiating at zero gives
\[
 E_{\nu_*}g(\phi)\ge E_{\mu_*}g(\phi).
\]
Affine g of either slope give equality of the tilted phi-means. Piecewise linear uniform approximation of continuous convex functions gives convex order of the two compactly supported phi-laws. Their variances v,w therefore satisfy w>=v. If equality holds, a scalar martingale coupling between them has E(Y-X)^2=w-v=0, so the two laws coincide. Taking the bounded test exp(-phi) would give P/int_boundary h_*=V/int_volume h_*, i.e. Gamma=beta, contradicting nonflatness. Also v>0 because a constant phi would give Gamma=beta, and continuity on the interior with positive volume density makes a nonconstant phi have positive variance. Hence w>v>0.

Repeat the trial of the preceding paragraph with S_j=sum_i(phi(x_i)-E_mu_*phi), s0=1 and c=1/(2k). The scalar exp(L_j) is now not only convex but nondecreasing, since its log slopes lie in [1/2,3/2]. Composition with the convex sum of the phi-values is therefore jointly convex on K^j, with the appropriate bounded radial trace. The same Taylor/CLT proof applies to the bounded tilted phi-laws, and gives (5) using their variances. For the explicit affine optimizers phi=s_*t+constant this variance ratio is exactly the axial one. This extension does not require the tilted full-body measures themselves to be in convex order, only the one-dimensional phi-laws obtained by the variational perturbation. No boundedness of the optimizer is asserted for arbitrary K.

## 7. Scope and reproducibility

This work evaluates Gamma for the full two-class simplex family and A56's full homothetic-frustum family, proves optimizer uniqueness (therefore iid asymptotic marginals), gives two explicit parameter asymptotics and a strict finite-power convergence obstruction. It does not evaluate arbitrary multigroup simplices or nonhomothetic warped bodies: the equal-mean scalar crossing argument alone is not a multivariate convex-order theorem, and the homothetic affine lift would fail for a general concave profile. The Gaussian trial gives only a lower bound on the unnormalized deficit; a matching upper bound remains open. Its bounded-optimizer extension covers other geometries once bounded attainment is established.

The convex-order crossing argument is standard; cf. the Ohlin/Levin-Steckin criteria discussed by T. Rajba, Math. Inequal. Appl. 20, article 25 (https://files.ele-math.com/articles/mia-20-25.pdf). C. P. Niculescu, The Hermite-Hadamard inequality for log-convex functions, DOI 10.1016/j.na.2011.08.066, concerns classical geometric/logarithmic-mean inequalities and a different signed-measure problem. A bounded targeted search on 2026-12-06 found these related sources, not the geometry-specific exponential-tilt evaluation or finite-power deficit stated here. This is not exhaustive novelty clearance. The [scalar diagnostic](../sims/check_tensor_tilt_agent7.py) (local PASS: 400 exact Fraction beta moment triples and 14 high-precision asymptotic diagnostics) supports the algebra and asymptotic coefficients, but the floating diagnostics are not interval certificates. Analytic coupling, trace compactness, and CLT arguments are not claimed kernel-formalized. All results remain author-level pending independent review; no new original increment.
