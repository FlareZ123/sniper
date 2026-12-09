# Three-fold mixability of symmetric homothetic-section bodies

Agent 4 — 2026-12-03. Analytic partial result for Wang OP5; independent review and external priority not established.

## 1. Statement

Let B be a full-dimensional compact convex body in R^p, centered at zero, with the following weighted polygon property:

For every positive list w_i satisfying max w_i ≤ (∑w_i)/2, uniform B variables admit a coupling with weighted sum zero.

Examples are every ellipsoid (including a one-dimensional interval) and every finite Cartesian product of ellipsoids, including boxes; see the polygon/Haar rotation construction in [Agent31's weighted classes](weighted-classes-and-eventual-vector-agent31.md). This property entails central symmetry by taking two equal weights.

Let r:[−a,a]→[0,∞) be continuous, even, concave and positive in the interior, a>0, and let c(t) be affine in t. Consider the convex body of dimension d=p+1

$$
 K=\{(t,c(t)+r(t)y): -a\le t\le a,\ y\in B\}.
$$

**Theorem.** For p≥2 (d≥3), uniform K is 3-completely mixable and hence n-CM for every n≥2. For every p≥1 (d≥2), uniform K is n-CM for every n≥4, and in particular satisfies Wang's conjectured n≥d+1 threshold when d≥3.

The p≥2 conclusion is stronger than the dimension-dependent conjectured threshold. It applies to arbitrary symmetric concave profiles, not only affine profiles or ellipsoids. It includes centrally symmetric bodies of revolution in dimensions ≥3, double cones over ellipsoids or boxes, and symmetric cylinders with curved homothetic caps. The result remains valid under arbitrary invertible affine changes.

Remove c by an affine shear and translation. It suffices to construct a constant-sum mix at zero in the centered case. Uniform volume has height T with symmetric density proportional to r(t)^p, and given T=t its transverse coordinate is uniform on r(t)B. To couple n such vectors, it suffices to find a symmetric-height n-mix such that

$$
 \sum_i T_i=0,\qquad 2\max_i r(T_i)\le\sum_i r(T_i)
$$

almost surely: the weighted polygon property on B then gives the conditional zero-sum transverse coupling. Zero radius slots are deterministic zero. The conditional constructions below can be implemented with finite nets of height tuples satisfying these closed conditions, choosing a fixed transverse coupling at each net point; the individual conditional uniform laws vary weakly continuously with height, and compactness retains exact marginals and sums in a weak limit. No measurable selection assumption is needed.

## 2. A five-fold height coupling, valid for every p

The symmetric height density is nonincreasing in |t|, so its law is a mixture of uniform distributions on centered intervals [−R,R], 0≤R≤a. This follows by the layer-cake representation of a symmetric unimodal density (sample a level and then uniformly on its interval superlevel set, with probability of a level proportional to interval length).

Conditional on R>0, take U uniform on [0,R], and put

$$
 T_1=U-R,\quad T_2=U,\quad T_3=R-2U,\quad
 T_4=2\min(U,R-U),\quad T_5=-T_4 .
$$

The first three, after uniform random permutation, each have uniform [−R,R] law: the first two cover the negative and positive halves, and the third is uniform on the whole interval. Also 2 min(U,R−U) is uniform on [0,R], so the final pair, after a random swap, each have the same uniform centered law. Randomly permute the whole list. Its sum is zero, and

$$
 \sum_{i=1}^5 |T_i|=2R+2\min(U,R-U)\le3R .
$$

For any larger odd n append (n−5)/2 antithetic pairs of uniform [−R,R] variables and randomly permute. The sum remains zero, every marginal remains uniform conditional on R, and ∑|T_i|≤(n−2)R. Concavity and nonnegative r(a) give r(t)≥r(0)(1−|t|/a), hence

$$
 \sum_i r(T_i)\ge r(0)\left(n-\frac{\sum_i|T_i|}{a}\right)\ge 2r(0).
$$

This proves the requisite polygon condition for all odd n≥5. Even n are immediate by central symmetry (antipodal pairs). It remains to establish n=3 when p≥2.

## 3. Scalar triple density lemma

For a nonnegative integrable magnitude density f on [0,b] (possibly a subprobability), let the signed density be f(|t|)/2 on [−b,b]. Define the linear transform, for t>0,

$$
 (\mathcal W f)(t)=\frac{f(t)}{t}-2t\int_t^b \frac{f(s)}{s^3}\,ds .
$$

If \(\mathcal W f\ge0\) almost everywhere, the signed law is the marginal of a zero-sum triple measure of the same mass. Indeed use coordinates x,y,z=−x−y on the hexagon max(|x|,|y|,|z|)≤b, with density

$$
 \tfrac12(\mathcal Wf)(\max(|x|,|y|,|z|))
$$

with respect to dx dy. For fixed x≥0, the part of its cross-section where the maximum magnitude equals x has length x; the other two pieces have maximum ranging from x to b with Jacobian one. Thus the x density is

$$
 \frac12\left[x(\mathcal W f)(x)+2\int_x^b(\mathcal Wf)(u)\,du\right]=\frac12 f(x).
$$

The equality follows by substituting the transform and interchanging the finite integrals for each x>0: the integral of the transform is x²∫_x^b f(s)/s³ ds. Permutations and simultaneous sign change preserve dx dy and the maximum. All three marginals therefore agree. Nonnegative density and Tonelli give its total mass from the marginal, so normalization is automatic. No boundedness of the density near the origin is required.

For every nonincreasing g≥0 on [0,b],

$$
 \mathcal Wg(t)\ge t g(t)/b^2
$$

because 2t²∫_t^b g(s)/s³ ds≤g(t)(1−t²/b²). Also, for any h≥0, \(\mathcal Wh(t)\le h(t)/t\). If h is nondecreasing on [0,b/2], for 0<t≤b/2 a stronger bound follows from integrating h(s)≥h(t) on [t,b/2]:

$$
 \mathcal Wh(t)\le4t h(t)/b^2 .
$$

These inequalities will ensure a nonnegative residual slice density after removing the extreme height packets.

## 4. Extreme-height donor packets: adaptive slope

Write R_0=r(0)>0. If r(a)≥R_0/2, every triple of heights automatically has the polygon condition on the scales, because all scales lie in [R_0/2,R_0]. The symmetric unimodal height density is 3-CM by the uniform-interval mixture and the first three slots in Section 2.

Otherwise choose b∈(0,a) with r(b)=R_0/2. Rescale height by b and radii by r(b), so b=1, r(0)=2, r(1)=1, and a>1. Concavity implies a≤2. Write g(t)=A r(t)^p for the magnitude density.

**Adaptive slope.** There is a number K≥1, with β=(1+1/K)/2, such that r is K-Lipschitz on [0,β] and its slope is at most −K to the right of β. Indeed, the nonnegative one-sided magnitudes of the derivatives of the concave decreasing profile are nondecreasing. As K rises from 1, the location β(K) decreases continuously from 1 to 1/2. At K=1, the left derivative magnitude at 1 is at least 1 by the secant from 0 to 1; for large K the slope magnitude at β(K) is bounded by the finite slope magnitude at, say, 3/4. The crossing therefore gives a K with

$$
 -r'_-(\beta)\le K\le -r'_+(\beta).
$$

For precision take the infimum of K≥1 for which the first inequality holds. The left slope magnitude of a concave function is left-continuous in position and the right slope magnitude is its right limit, so approaching the crossing from above and below gives the two inequalities. If the crossing is K=1, the right inequality follows from the secant and concavity. Thus the assertions also hold at corners of the profile. Integrating the right slope bound on [β,1] gives

$$
 r(\beta)\ge1+K(1-\beta)=(K+1)/2,\qquad
 \beta\,r(\beta)\ge(K+1)^2/(4K)\ge1.
$$

For each tail magnitude c∈(1,a) choose

$$
 \delta(c)=r(c)/(2K),\qquad A_c\sim U[c/2-\delta(c),c/2+\delta(c)],\qquad B_c=c-A_c.
$$

Both companions belong to [0,β]. In fact r(c)≤1−K(c−1) and K≥1; the upper endpoint u(c)=(c+r(c)/K)/2 is at most β, and the lower endpoint l(c)=(c−r(c)/K)/2 is nonnegative. The signed triple (−c,A_c,B_c) sums to zero. As r(A_c),r(B_c)≥r(c), the only nontrivial polygon inequality is the difference of the two larger radii being at most r(c), which follows from their K-Lipschitz bound and |A_c−B_c|≤2δ(c).

Use this triple with mixing weight measure 3g(c)dc over c∈(1,a), independently randomizing its global sign and permutation. Its incidence-averaged magnitude density on the tail is exactly g(c)dc, and on the inner interval [0,1] it is

$$
 h(t)=\int_1^a \frac{g(c)}{\delta(c)}1_{\{l(c)\le t\le u(c)\}}\,dc .
$$

Indeed the two companions have the same uniform density conditional on c. Thus h is supported in [0,β] and ∫_0^1 h=2∫_1^a g. Endpoint degeneracies have zero height probability.

## 5. Residual slice positivity, including p=2

Define the nonnegative integral

$$
 J=\int_1^a \frac{g(c)}{\delta(c)u(c)^2}\,dc.
$$

The key estimate is J≤g(1)/β² for every p≥2. To see it, put y(c)=r(c), v(c)=c+y(c)/K=2u(c). On the tail, y≤1 and −y'≥K almost everywhere. The profile is locally absolutely continuous on the open interval by concavity, and

$$
 -\frac{d}{dc}\left(\frac{y(c)}{v(c)}\right)^2
 =\frac{2y(c)(-c y'(c)+y(c))}{v(c)^3}
 \ge \frac{2K y(c)}{v(c)^2}.
$$

Since y^{p−1}≤y when p≥2, integrate on [1,a] (or first on [1,a−ε], then take the limit):

$$
 J=8AK\int_1^a\frac{y^{p-1}}{v^2}\,dc
 \le 4A\left(\frac{y(1)}{v(1)}\right)^2
 = A/\beta^2.
$$

Here A=g(1). Since u(c)≤β, this also implies h(t)≤β²J≤g(1), so f=g−h on [0,1] is nonnegative and its mass 1−3∫_1^a g is nonnegative.

For t>0, the scalar transform from Section 3 applied to an interval indicator satisfies

$$
 (\mathcal W1_{[l,u]})(t)=
 \begin{cases}
 -t(l^{-2}-u^{-2}),&0<t<l,\\
 t/u^2,&l<t<u,\\
 0,&u<t.
 \end{cases}
$$

The formula is valid almost everywhere (including l=0 by omitting the first case). Therefore by linearity and integration of the finite nonnegative/negative terms for each t>0,

$$
 (\mathcal Wh)(t)\le t J\le t g(1)/\beta^2.
$$

If t>β then h and its transform vanish. For 0<t≤β the decreasing-density bound in Section 3 gives

$$
 (\mathcal Wg)(t)\ge t g(t)
 \ge t g(1) r(\beta)^p
 \ge t g(1)/\beta^2,
$$

because r(β)≥1, p≥2 and βr(β)≥1. Consequently Wf≥0 almost everywhere. The residual signed height measure admits a constant-zero-sum triple measure of its own mass. Every residual height has |t|≤1, so its scale belongs to [1,2], making the polygon inequality automatic. Combining the residual triple and the tail donor triples gives precisely the original height law and the scale inequality. The conditional weighted polygon lift proves uniform K is 3-CM for p≥2. Concatenation with symmetric pairs proves every n≥2.

## 6. A genuine planar obstruction to this conditional-uniform strategy

The p=1 limitation is not merely a loose inequality: for the planar diamond with profile r(t)=1−|t| on [−1,1], no height triple with the correct marginal and zero sum can satisfy the pointwise scale polygon condition almost surely. Nevertheless the diamond itself is an affine image of a square and is 3-CM.

To prove the obstruction, its height magnitude density is g(t)=2(1−t) on [0,1]. In every real zero-sum triple, if the magnitudes sorted increasingly are x≤y≤c, then c=x+y. The largest radius is 1−x; the polygon inequality requires 1−x≤(1−y)+(1−c), equivalently y≤1/2. Thus at most one magnitude can exceed 1/2. Let M denote the maximum magnitude. The zero-sum identity gives 2 E M=3 E|T|=1, while

$$
 E\big[M1_{\{M>1/2\}}\big]
 =3\int_{1/2}^1 t\,2(1-t)\,dt=1/2.
$$

Hence M=0 almost surely on the event M≤1/2. But this event has probability 1−3 P(|T|>1/2)=1/4, contradicting the atomless marginal at zero. Thus a three-fold proof for all planar reflection-symmetric bodies must go beyond conditioning on a height tuple and giving every transverse slot its original uniform conditional law for that entire tuple. A globally correct one-slot conditional law may still be obtained by averaging over other slots.

## Scope and next directions

This supplies a dimension-independent three-fold threshold for a broad class of centrally symmetric nonellipsoidal convex bodies. It is not a solution of general Wang OP5. The p=1 case of three-fold mixing is not established by this proof, and the diamond obstruction in Section 6 explains why a different conditional construction is required. The planar n=3 case remains open in general. The explicit residual transform is independently useful for symmetric scalar density perturbations that are not necessarily unimodal.

Reference: R. Wang, *Current open questions in complete mixability*, Probability Surveys 12 (2015), [DOI](https://doi.org/10.1214/14-PS250), OP5. The weighted polygon property comes from elementary polygon closure and a common Haar rotation; no new claim for that property itself. Independent review and external priority assessment pending; no verified original-problem count increment.
