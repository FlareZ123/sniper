# Global nonflat abundant-share simplex for product bicones

Agent 105, 9 December 2026. **Author-level analytical companion; independent review and external priority pending. No new original-problem count.** The previous open-neighborhood result is strengthened to a closed, explicitly sized simplex of unequal abundant shares, in every dimension and at every nonflat cutoff. The construction also proves full maximizing-test rigidity and differentiability throughout this region, including its boundary. General unequal-scarce capacity is not claimed.

## 1. Statement

Use the normalized scalar box
```
K = {(x,y) in R^(D+1): |x|+max_j |y_j| <= 1},
D=m+n, m,n>=1.
```
Let mu be volume probability. Face probabilities sigma_j have r=1-|x| distributed with density D r^(D-1), |y_j|=r, and all other magnitudes independent uniform on [0,r], with independent fair signs. Put sigma_q=sum q_j sigma_j. The first m shares equal p/m, where 0<p<m/[D(D+2)], and the remaining n shares Q_j>0 sum to 1-p. Write u=max over the first m magnitudes. The normalized capacity is C(q)=sup mu(f)/sigma_q(f), for nonzero nonnegative continuous convex f.

Let t in (0,1), C0>1 be the unique cutoff and value from the exact two-block theorem:
```
g(u)=(D+1)m/(n+1) u^(m-1)(1-u^(n+1)),
h(u)=D u^(m-1)[p u^n+(1-p)m/n (1-u^n)].
G_i=integral_t^1 (u-t)^i g(u)du, H_i likewise for h.
G_0/H_0=G_1/H_1=C0.
```
These depend only on the group totals. Put
```
a0=1/(n+1),
alpha_j=C0 D Q_j/(D+1), alpha=(sum alpha_j)/n,
gamma=C0 D p/[(D+1)m],
kappa=(n+1)alpha-1>0.
```

**Theorem A (global explicit exact sector).** If every abundant face satisfies
```
alpha_j >= a0,
equivalently Q_j >= (D+1)/[D(n+1) C0],
```
then C(q)=C0, with attaining full-vector tagged martingale. In particular the entire closed simplex alpha_j=a0+delta_j, delta_j>=0, sum delta_j=n a0 kappa is solved, not merely a neighborhood of its barycenter. This includes extreme profiles with one abundant share alpha_j=a0+n a0 kappa and every other abundant share exactly a0. The condition in relative terms is Q_j/[(1-p)/n]>=1/(1+kappa).

**Theorem B (rigidity and differentiability).** Throughout this same closed simplex, for m>=2 every maximizing convex test is a nonnegative multiple of (u-t)_+. For m=1, precisely nonnegative linear combinations of (y_1-t)_+ and (-y_1-t)_+ are maximizing. These conclusions also hold for finite interior convex functions with their extended radial boundary limits and finite boundary integral. Consequently, if h0=(u-t)_+/sigma_q((u-t)_+) and the positive shares are perturbed by e with sum e_j=0, then
```
C(q+e)=C0-C0 sum_j e_j sigma_j(h0)+o(||e||).
```
This includes perturbations out of the closed simplex; differentiability is not a claim that the value stays constant outside it.

Both the exact value and the sharp hinge lower bound transfer to arbitrary independent centered tangential blocks, with each block share spread uniformly over its proxy scalar dimensions. The full scalar optimizer classification is not asserted for nonsymmetric blocks. Physical capacity is (V/S)C0. This theorem concerns tagged convex order and the equivalent untagged infimum under the earlier approximation theorem; it does not assert a general finite stationary untagged realization.

## 2. Inputs and labeled geometry

The exact dependencies are [multiblock bicone](multiblock-bicone-capacity-agent105.md) blob 3a3a071dc3b926945612375e2ec3af11fd6f264d (normalization, scalar one-turn lemma, affine conditional geometry and adjacent chord maps), [all-dimensional slope theorem](all-dimensional-bicone-capacity-agent105.md) blob 7016a9ed259a363fad68ab4de1f6996122462427 (strong regression inequality), [prior unequal-abundant local theorem](unequal-abundant-bicone-agent105.md) blob 755bb0c2c102989aa68c462b3ee1b60d5eed4fbe (labeled disintegration), and [rigidity and compactness](unequal-scarce-obstruction-agent105.md) blob 22a887b7b79dd10a57906f53ddbd7017e2435c85. We extend our earlier author-level results, not independently review them.

Put A(u)=(D+1)m u^(m-1). A type S is the subset of abundant labels with magnitude <=u; k=|S|, l=n-k, b_S=u^k(1-u)^l, and B_k=binom(n,k)b_S. Source type density is
```
g_S=A b_S (1-u)/(l+1).
```
Conditional on u,S, the nonmaximal scarce coordinates and low abundant coordinates are independent uniform magnitudes on [0,u], and r and the l high abundant magnitudes come from l+1 independent uniform [u,1] samples, with the largest designated r. The scarce maximum label is uniform, and all signs are fair. Holding labels and normalized parameters fixed makes every actual coordinate affine in u. Thus any scalar martingale in u, independent of those parameters, lifts to a full-vector martingale.

For a proposed target with abundant coefficients a_j(u) and scarce coefficient b(u), the type-S, active-face-j density is eta_(S,j)=A b_S a_j/l (j not in S, S proper); the full type density is eta_full=A b(u) u^n. Under the cap C0 sigma_q the corresponding coefficients are alpha_j and gamma. The conditional target high geometry has l independent uniform [u,1] samples, the largest the active magnitude r. The other coordinates and signs have the stated low geometry.

For proper S choose a common same-type coefficient z_S and set
```
s_(S,j)=A b_S z_S/l,
F_(S,j)=A b_S(a_j-z_S)/l.
```
The latter flows from source S union {j} to target S, expanding the low coordinate j to +/-r with barycenter-preserving probabilities. The same-type residual is uniform over the high face labels. Realize it by uniform deletion among the l+1 independent samples: if r is deleted split x to the axial signs at the new max; otherwise split the deleted high label to +/-r. Each chord preserves the individual input barycenter; signs retain their independent fair marginal because decisions use unsigned geometry. This yields exactly the stipulated conditional target law. Full-type same-type mass reaches the scarce face by splitting x. Therefore if 0<=z_S<=min_(j notin S) a_j, all flows are legal, and the required arriving source densities are
```
theta_S=A b_S z_S + sum_(j in S) F_(S minus {j},j) (proper S),
theta_full=eta_full + sum_j F_([n] minus {j},j).
```
Their sum is the total target density; the flows telescope. Equality or scalar convex order of g_S and theta_S suffices to realize the vector transport.

## 3. Closed-form labeled recurrence

Define S_k(u)=sum_(i<k) B_i/B_k, S_0=0, and let d_j=a_j-a0, d_S the average of d_j over S (zero for empty S). For arbitrary coefficients a_j at a fixed u, the proper-type pointwise conservation equations theta_S=g_S have the unique triangular solution
```
z_S^raw = a0(1-u)-d_S S_k(u).
```
Indeed z_empty=a0(1-u). When k>=1, the ratio b_(S-j)/b_S=(1-u)/u; summing the previous raw coefficients over j in S gives k a0(1-u)-k d_S S_(k-1), including k=1 with S_0=0. Also
```
S_k=(k/(n-k+1)) ((1-u)/u) (1+S_(k-1)).
```
Substitute in z_S+[(1-u)/(u(l+1))] sum_(j in S)(a_j-z_(S-j))=(1-u)/(l+1), using (n+1)a0=1. This proves the formula by induction. Full-type conservation follows whenever total source and target densities coincide.

The key uniform bound for 1<=k<n, 0<u<1, is
```
(n/k) u^n S_k(u) <= (1-u^n)/(n-k+1) <= 1-u^n.
```
Write R=(1-u)/u. The coefficient of R^h in S_k, 1<=h<=k, is (k falling h)/(n-k+1 rising h). After multiplication by n/k it is bounded by binom(n,h)/(n-k+1), because the remaining h-1 numerator factors are at most (n-1)...(n-h+1) and the denominator is at least (n-k+1) h!. Summing the nonnegative powers gives (n/k) S_k <= [(1+R)^n-1]/(n-k+1), exactly the claimed bound. No cutoff or dimension grid is used.

## 4. Low side: use the cap reserve, not a prescribed density

For u in (0,t), write G=(1-u^(n+1))/(n+1), so total source density is A G. The baseline coefficients a_j=a0 have total proper target A a0(1-u^n), leaving the full-type coefficient gamma0=a0(1-u). The scalar one-turn lemma gives the strictly positive total reserve
```
G < alpha(1-u^n)+gamma u^n      (0<=u<=t),
```
since w(u)=g(u)/h(u)<C0 throughout this closed low interval. The ratio G/[alpha(1-u^n)+gamma u^n] is uniformly less than one.

Set delta_j=alpha_j-a0>=0, delta_bar=(sum delta_j)/n=a0 kappa>0. Define
```
dbar(u) = u^n (gamma0-gamma)_+/(1-u^n),
lambda(u) = dbar(u)/delta_bar,
a_j(u)=a0+lambda(u) delta_j,
b(u)=min(gamma,gamma0).
```
The reserve gives 0<=lambda<1, uniformly on [0,t] after continuous extension at zero. Indeed where gamma0>gamma the condition lambda<1 is exactly the total reserve, and otherwise lambda=0. The target coefficients obey a_j<=alpha_j, b<=gamma, and their total density equals A G by direct substitution. This is the step that avoids the previous restrictive proportional density d(u) sigma.

Use the pointwise raw solution from Section 3 with d_j=lambda delta_j. It is at most a0(1-u)<=min_j a_j. For k>=1, d_S<=n dbar/k, while dbar<=a0(1-u)u^n/(1-u^n). The stronger polynomial bound proves
```
0 <= d_S S_k <= a0(1-u)/(n-k+1),
z_S^raw >= a0(1-u)(n-k)/(n-k+1)>0.
```
For the empty set z=a0(1-u)>0. Thus all flows are nonnegative; all proper types conserve pointwise, and full-type conservation follows by total mass. Apply the conditional maps at unchanged u. This realizes a boundary measure dominated by the cap on the entire low side. On at least one abundant face family the low-side cap reserve is strictly positive uniformly in u, since at least one delta_j>0 and sup lambda<1. The source and target boundaries at u=0,t have measure zero, so definitions at these endpoints are immaterial.

## 5. Saturated tail: exact affine labeled solution

On [t,1] take a_j=alpha_j, b=gamma. Write ell_k for the affine regression of S_k with weight u^(m-1) B_k on [t,1]; ell_0=0. The explicit solution of the two-moment labeled recursion is
```
z_S(u)=a0(1-u)-delta_S ell_k(u).
```
For each proper S, this is precisely the weighted affine projection of the raw solution of Section 3. Both the same-type contribution and every incoming flow from a smaller type use only its two matched moments (weights A b_S differ from the regression weights by positive constants). Hence replacing the raw coefficients by these affine projections preserves the two affine moments of each proper theta_S=g_S, without needing pointwise nonnegativity of the raw tail. The full type matches by telescoping and the two scalar total moment equalities G_i=C0 H_i. This proves the affine recursion directly, including arbitrary unequal abundant labels.

The regression ell_k is decreasing, ell_k(0)>=0 and ell_k(1)<=0, as follows from the convex decreasing S_k and its two orthogonality moments. For k>=1, the endpoint at 1 is strictly negative. Write L_k=-ell_k'. The all-dimensional slope theorem gives
```
L_n=1/kappa,
(n-k+1)L_k/k <= L_n/n.
```
Since delta_S<=n a0 kappa/k, the slope satisfies
```
z_S'=-a0+delta_S L_k <= -a0+a0/(n-k+1)<0.
```
Also z_S(0)<=a0 and z_S(1)>=0. For the empty type the same bounds hold immediately. Thus throughout [0,1] all coefficients lie in [0,a0], which is contained in [0,min alpha_j]. In the interior tail z_S>0 and z_S<a0; in particular every adjacent flow F_(S,j) is strictly positive.

The required density ratios are, for proper S,
```
theta_S/g_S=(l+1)z_S/(1-u)+sum_(j in S)(alpha_j-z_(S-j))/u,
```
and for full S they are gamma/(1-u)+sum_j(alpha_j-z_([n]-{j}))/u. Each is a constant plus nonnegative multiples of 1/u and 1/(1-u), by the affine endpoint signs; hence convex on (t,1). Its sublevel set below one is an interval. Therefore theta_S-g_S is negative on at most one interval and nonnegative elsewhere. Matching its mass and first moment proves g_S<=_cx theta_S: subtract the affine secant of any convex test across that negative interval and integrate the signs. The identical-measure case is immediate; endpoints with only one sign change are excluded by the two matched moments unless the measures coincide.

Use a scalar martingale from g_S to theta_S on the tail, independently of the conditional affine geometry. Then apply the conditional chord maps of Section 2 according to the nonnegative flows. This produces the full saturated cap C0 sigma_q restricted to u>t. Combining with Section 4 gives a probability boundary law dominating mu in convex order and dominated by C0 sigma_q. Conversely the convex hinge (u-t)_+ has ratio exactly C0 since its two projected densities depend only on p. This proves Theorem A.

## 6. Equality and differentiability, including the closed-simplex boundary

The low-side reserve need not be strict on every face at a boundary point alpha_j=a0. It is strict on at least one abundant face j with delta_j>0. For an optimal f, all gaps in the constructed convex-order and cap inequalities vanish. Thus f vanishes surface-a.e. on that face family for u<t. Expanding coordinate j alone to the two signs of r at fixed x and other coordinates preserves u and reaches this family; the endpoint map is affine with nonsingular surface parametrization on each axial half. Fubini and convexity imply f=0 almost everywhere in the interior u<t, hence everywhere there by continuity, and on the interior cutoff. This replaces the earlier assumption of reserve on every face.

The remaining rigidity proof of Section 4 of the pinned unequal-scarce theorem applies with labeled types; here are the exact needed properties. On the full type the ratio theta_full/g_full has a strictly positive gamma/(1-u) term and nonnegative 1/u coefficient, so is strictly convex, tends to infinity at 1, and has two matched moments. Its density difference has one strictly negative interior interval and positive tails on both sides (a missing tail would contradict the moments). Its call gap W(s)=integral_s^1 (u-s)(theta_full-g_full)du is strictly positive for t<s<1 by the two tail expressions and concavity on the negative interval. Conditional full-type trajectories are x=(1-u)z_x, y_i=epsilon u, y_j=u z_j for j!=i, with independent uniform z in [-1,1]. Vanishing Jensen gaps and strict W force the convex restriction of f to almost every trajectory to be affine. It is zero at t. Its supporting plane at an interior point also touches the cutoff; since f vanishes just below the cutoff, the plane is a nonnegative multiple of epsilon y_i-t. Comparing two trajectories of the same active scarce label/sign forces the same coefficient. Full support and continuity cover the entire chamber.

Descend through the labeled types: each adjacent flow from S union {j} to face (S,j) is strictly positive at every t<u<1. The source is on the supporting plane, and equality of its Jensen gap forces the corresponding boundary values onto the same plane. Holding all other coordinates and expanding any high coordinate to +/-r gives that plane on the interior of type S by the same surface-null/Fubini argument. Every proper S is reached from a larger type. For m>=2 tie points between distinct scarce labels of either sign force all coefficients equal; for m=1 the two opposite hinges have equal ratio by symmetry and any nonnegative combination is optimal. Radial extension and almost-everywhere finite integrals are handled as in the pinned rigidity proof. This establishes the full classification also on the simplex boundary.

The compactness argument in Section 5 of that proof uses only positive shares, the convex inequality, and the optimizer classification with common normalized face-integral vector. These all hold here. Explicitly, normalize sigma_q(f)=1; the cone-law radial bound gives uniformly negligible volume boundary layers and local convex compactness. Any maximizing sequence has an interior limit with volume integral C0; Fatou bounds its radial boundary integral by one, and applying the cap inequality to f(r x) and sending r to one forces equality and excludes lost boundary mass. The classification identifies the common normalized face-integral vector (for m=1 both signs agree by reflection). Expanding the uniformly bounded perturbed denominators for approximate maximizers proves the displayed derivative in Theorem B. No further local transport assumption is needed.

## 7. Example, extent and reproducibility

For m=1,n=2,D=3,t=1/2 the earlier exact moment solution is alpha=577/1440, gamma=5/288, C0=131/120, p=25/1179. The new entire exact interval is
```
Q_1+Q_2=1154/1179, Q_1,Q_2>=480/1179.
```
In particular (q_1,Q_1,Q_2)=(25,480,674)/1179 is an extreme of the proved plateau, not the previous one-percent perturbation. These shares are genuinely distinct; physical widths can be realized by L=1 and A_j=1/sqrt((H q_j)^2-1), H>max 1/q_j. The exact cap remains (131/120)V/S. The lower-envelope C_m(s) from the sharp face-share-envelope theorem is thus attained on this explicit multidimensional simplex whenever the scarce shares equal s and the remaining shares meet the displayed lower bound.

[Exact diagnostic](../sims/check_global_abundant105.py) checks 210 rational (m,n,t) cases, 15,240 labeled tail moment equalities and 76,200 labeled low-side balances, at the extreme excess profile (all others follow by permutation and affine dependence at a fixed cutoff). This is supporting evidence, not the proof of the real-cutoff theorem. [Lean scalar checks](../sims/GlobalAbundant105.lean) check seven universal rational declarations: product/weighted coefficient comparison, labeled recurrence, low slack, tail slope slack, slope sign and endpoint range. Local Lean 4.36.0-rc2 with warningAsError passed, all axioms only propext, Classical.choice, Quot.sound. Continuous integration, slope theorem dependencies, convex order, vector chord maps and rigidity are analytic.

The lower bound alpha_j>=a0 is sufficient, **not asserted necessary**. In particular the exact boundary of the equal-scarce plateau beyond this region and the full unequal-scarce optimizer remain open. No original Steinerberger §47 count or external-priority clearance follows. Independent nonauthor review of the labeled projection and reserve construction is invited.
