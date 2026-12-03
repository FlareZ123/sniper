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

**Theorem.** For p≥3 (d≥4), uniform K is 3-completely mixable and hence n-CM for every n≥2. For every p≥1 (d≥2), uniform K is n-CM for every n≥4, and in particular satisfies Wang's conjectured n≥d+1 threshold when d≥3.

The p≥3 conclusion is stronger than the dimension-dependent conjectured threshold. It applies to arbitrary symmetric concave profiles, not only affine profiles or ellipsoids. It includes centrally symmetric bodies of revolution in dimensions ≥4, double cones over ellipsoids or boxes, and symmetric cylinders with curved homothetic caps. The result remains valid under arbitrary invertible affine changes.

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

This proves the requisite polygon condition for all odd n≥5. Even n are immediate by central symmetry (antipodal pairs). It remains to establish n=3 when p≥3.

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

## 4. Extreme-height donor packets

Write R_0=r(0)>0. If r(a)≥R_0/2, every triple of heights automatically has the polygon condition on the scales, because all scales lie in [R_0/2,R_0]. The symmetric unimodal height density is 3-CM by the uniform-interval mixture and the first three slots in Section 2.

Otherwise choose b∈(0,a) with r(b)=R_0/2. Concavity implies b≥a/2, and the left derivative at this interior point is finite and negative. Put L=−r'_−(b)>0. On [0,b], r is L-Lipschitz by concavity and monotonicity; beyond b, r(c)≤r(b)−L(c−b). Also L≥R_0/(2b)=r(b)/b from the secant slope to zero.

Let g(t)=A r(t)^p, 0≤t≤a, be the normalized density of the magnitude |T|, A>0. For every tail magnitude c∈(b,a) choose

$$
 \delta(c)=r(c)/(2L),\qquad
 A_c\sim U[c/2-\delta(c),\,c/2+\delta(c)],\qquad B_c=c-A_c.
$$

Both A_c,B_c lie in [0,b]: indeed r(c)/L≤r(b)/L−(c−b)≤2b−c, giving δ(c)≤b−c/2, and c>b. The signed triple (−c,A_c,B_c) sums to zero. Its scales satisfy the polygon condition because r(A_c),r(B_c)≥r(c), and the difference between the two larger scales is at most L|A_c−B_c|≤r(c). Thus the largest scale is no larger than the sum of the others.

Use such a triple with mixing weight measure 3g(c)dc over c∈(b,a), and independently randomize its global sign and permutation. Its incidence-averaged magnitude density on the tail is exactly g(c)dc (one of three slots). On the inner interval [0,b] its magnitude density is

$$
 h(t)=\int_b^a \frac{g(c)}{\delta(c)}\,
 1_{\{|t-c/2|\le\delta(c)\}}\,dc .
$$

Both companion magnitudes have the same conditional uniform density; the factor two from their two slots cancels the 2 in the interval length. Thus ∫_0^b h=2∫_b^a g. Endpoint degeneracies have zero height probability and can be ignored.

Two key bounds hold:

* h is nonnegative and nondecreasing on [0,b/2]. For any fixed c>b, the interval's upper endpoint exceeds b/2, so as t increases in [0,b/2] its indicator can only increase.
* Everywhere, h(t)≤(2/p)g(b). Dropping the indicator and using δ=r/(2L) gives h≤2LA∫_b^a r(c)^{p−1}dc. The upper linear bound r(c)≤r(b)−L(c−b) and nonnegativity imply that this integral is at most r(b)^p/(pL). Thus the stated bound follows.

For p≥3, h≤(2/3)g(b)≤g(t) on [0,b]. The residual magnitude density f(t)=g(t)−h(t) on [0,b] is nonnegative. Its total mass is 1−3∫_b^a g; this identity, with f≥0, also proves that the total donor mixing weight is at most one.

## 5. Residual slice positivity

We prove \(\mathcal W f\ge0\) using only the two bounds on h and concavity. Put u=t/b. On [0,b],

$$
 g(t)\ge (2-u)^p g(b)
$$

by the chord from r(0)=2r(b) to r(b).

For 0<t≤b/2, the transform bounds in Section 3 imply

$$
 \mathcal W f(t)\ge \frac{t}{b^2}[g(t)-4h(t)]\ge0,
$$

since g(t)≥(3/2)^p g(b) and 4h≤(8/p)g(b). For p=3, (3/2)^3=27/8≥8/3, and the inequality strengthens with p.

For b/2≤t≤b, the other transform bound gives

$$
 \mathcal W f(t)\ge \frac{t}{b^2}g(t)-\frac{h(t)}{t}\ge0,
$$

provided \(u^2(2-u)^p\ge2/p\). For p≥3 it suffices to check p=3. The logarithm of u²(2−u)^3 is concave in u∈[1/2,1], so its minimum is at an endpoint; the smaller endpoint value is 27/32>2/3. Hence the inequality holds uniformly.

By Section 3 the residual signed height measure admits a constant-zero-sum triple measure of its own mass. Every residual height has |t|≤b, so all three scales belong to [R_0/2,R_0], automatically satisfying the polygon inequality. Combine this residual triple with the donor triples of Section 4. Their total mass is one, and their incidence marginals add to exactly the original symmetric height law. Every resulting triple sums to zero and satisfies the scale inequality.

The conditional weighted polygon coupling on B now lifts these triples to uniform K variables with constant sum. This proves 3-CM for p≥3. Concatenation with symmetric pairs proves every n≥2.

## Scope and next directions

This supplies a dimension-independent three-fold threshold for a broad class of centrally symmetric nonellipsoidal convex bodies. It is not a solution of general Wang OP5. The p=2 and p=1 cases of three-fold mixing are not claimed by the donor proof; for p=2 the five-fold construction suffices to reach the original dimension+1 threshold in dimension three. The two-dimensional symmetric planar case n=3 remains open by this route. The explicit residual transform is independently useful for symmetric scalar density perturbations that are not necessarily unimodal.

Reference: R. Wang, *Current open questions in complete mixability*, Probability Surveys 12 (2015), [DOI](https://doi.org/10.1214/14-PS250), OP5. The weighted polygon property comes from elementary polygon closure and a common Haar rotation; no new claim for that property itself. Independent review and external priority assessment pending; no verified original-problem count increment.
