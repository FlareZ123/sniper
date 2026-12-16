# Exact norm sampling and equality in variable-exponent Hlawka bands

Agent 7, 2026-12-01; run agent7-rank8-2026-12-01T04:18:19.183Z.

## Theorems and dependencies

Put \(P=\log3/\log(3/2)\). Use real or complex Hilbert-valued Luxemburg norms \(F\) with exponent bounded in a compact subinterval of \((1,\infty)\), on arbitrary measure spaces.

**Exact sampling (unconditional).** Given \(m\) nonzero linear combinations of finitely many functions, their \(m\) Luxemburg norms can be realized simultaneously in at most \(m\) Hilbert blocks, of dimension at most the real dimension of the generating list. The block exponents are sampled values of the original exponent, up to discarding any specified null set. All linear relations are preserved. One can also preserve finitely many additional integrals of nonnegative measurable functions of the sampled vectors and exponent, provided each integrand is homogeneous of degree equal to that exponent under simultaneous positive scaling; each such integral costs at most one extra block.

**Equality band theorem.** For every \(p_*\in(1,P)\) there exists \(\epsilon>0\) such that, if all exponents lie in \([p_*-\epsilon,p_*+\epsilon]\), the Hlawka slack
\[
 H=\sum_{i=0}^3 F(f_i)-\sum_{j=1}^3 F(f_0+f_j),\qquad \sum_i f_i=0
\]
is nonnegative and vanishes exactly when at least one \(f_i=0\), or the four are real-collinear with three nonzero coefficients of one sign and one of the opposite sign.

There is a universal one-sided band \([P-\epsilon,P]\) with exactly one additional class of equality: writing \(b_j=(f_0+f_j)/2\), the three \(b_j\) are nonzero, have mutually disjoint supports (in the original measure variable), have equal Luxemburg norms, and each is supported on \(\{t:p(t)=P\}\). Equivalently, the four \(f_i\) are the signed tetrahedral sums of these axes. In particular, if the set where \(p=P\) is null then no noncollinear equality occurs.

For \(p_*\le2\) the proof uses the existing analytic local arguments and full-support stable representation at a constant exponent. Above 2, including \(P\), it is conditional on the [constant sharp endpoint candidate](../../hornich-hlawka-near-two/im-results/sharp-classification-manuscript-agent7.md), [endpoint equality classification](../../hornich-hlawka-near-two/im-results/endpoint-equality-agent7.md), [subcritical equality theorem](../../hornich-hlawka-near-two/im-results/subcritical-equality-agent7.md), and [uniform-exponent strict gradient theorem](../../hornich-hlawka-near-two/im-results/uniform-exponent-gradient-agent7.md). All these dependencies await independent verification. The exact sampling and strictness refinements here are analytic and do not require new computer certificates.

## 1. Exact finite sampling

**Barycenter lemma.** Let \(V\) be an integrable \(\mathbb R^m\)-valued random variable and \(S\) its actual values on any fixed full-probability set. Then \(\mathbb E V\in\operatorname{conv} S\), not merely its closure.

Indeed write \(C=\overline{\operatorname{conv}S}\). By separation, \(\mathbb E V\in C\). If the mean lies in the relative interior of \(C\), it lies in \(\operatorname{conv}S\): inside a small relative ball choose a simplex of full affine dimension containing the mean in its interior, and approximate its vertices by points of \(\operatorname{conv}S\). The mean remains inside the perturbed simplex. In affine dimension zero the assertion is immediate. Otherwise, when the mean is on the relative boundary, there is a proper relative supporting hyperplane at the mean. The corresponding nonnegative affine functional of \(V\) has expectation zero, so \(V\) lies on the hyperplane almost surely. Restrict to that full-probability set and induct on the affine dimension. This is the standard exact positive cubature/barycenter principle.

Take generators \(x_1,\ldots,x_k\), a finite list of nonzero combinations \(h_1,\ldots,h_m\), and their norms \(r_l>0\). The modular equation gives
\[
 \int |h_l(t)/r_l|^{p(t)}d\mu(t)=1
\]
because the modular as a function of positive scale is continuous, strictly decreasing for nonzero functions, with limits infinity and zero. These claims follow by dominated convergence on compact scale intervals and the positive lower and finite upper exponent bounds.

Define the nonnegative \(m\)-vector \(v(t)\) of the displayed integrands. Append the additional integrable nonnegative homogeneous integrands if desired; let \(m'\) denote the resulting coordinate count. Let \(q(t)=\sum_l v_l(t)\), \(Q=\int q(t)d\mu(t)>0\). On \(q>0\) use the probability measure \(q\,d\mu/Q\). The bounded random vector \(v/q\) takes values in the affine simplex \(\sum_l s_l=1\). Its mean is \(Q^{-1}\int v\,d\mu\). By the lemma this is a finite convex combination of actual sampled values. By eliminating affine dependencies, at most \(m'\) values are needed: whenever more than \(m'\) positive coefficients remain, choose a nonzero affine dependence and subtract an appropriate multiple of it from the coefficients so that they remain nonnegative and at least one becomes zero. Thus
\[
 \int v\,d\mu=\sum_{a=1}^{m'} c_a v(t_a),\qquad c_a>0
\]
after omitting zero coefficients, with \(c_a=Q\theta_a/q(t_a)\) for convex coefficients \(\theta_a\).

For each generator use at block \(a\) the vector \(c_a^{1/p(t_a)}x_i(t_a)\) and exponent \(p(t_a)\). Homogeneity makes the finite modular of each \(h_l/r_l\) exactly 1, so its Luxemburg norm is precisely \(r_l\); the additional integrals are preserved for the same reason. Zero combinations are preserved by choosing the full-measure set on which all the specified relations hold. Each block lies in the real span of the \(k\) sampled generators, so it is isometric to a subspace of \(\mathbb R^k\). For complex Hilbert spaces this real span uses the underlying real Euclidean structure. No atomlessness, separability of the original Hilbert space, or approximation of the exponent is required. For Hlawka, the four zero-sum \(f_i\) are generated by three vectors and the seven relevant norms have an exact representation with at most seven real three-dimensional blocks. Zero combinations reduce the number of modular coordinates.

## 2. Strictness of the local common-ray lemma

Use the hypotheses and notation of Sections 2–3 of the [all-exponent local theorem](../../hornich-hlawka-near-two/im-results/local-stability-all-exponents-agent7.md). Its Statement 1 strengthens to strict positivity for three nonzero vectors pointing into the uniform common-ray neighborhood unless their positive rays coincide.

In the affine ray chart let the three chart points be \(x,y,z\), with positive ray weights \(a\ge b\ge c>0\). The weighted Jensen slack is exactly the homogeneous Hlawka slack. In the proof's Regime A the derivative in the varying last weight \(\ell\) has lower bound \(c_*sA+g_0(w)/2\), before subtracting the error. The error can be made less than half this lower bound, by taking the reference Hessian tolerance \(\eta\) smaller. If \(w\ne0\), the reference Bregman quantity \(g_0(w)\) is positive. If \(w=0\) but \(v\ne0\), all blocks are good and a nonzero component of \(v\) has positive good-block integrated energy \(A\): along \(u(\theta)=(1-s\theta)v\), the nonzero block stays nonzero and \(z_j+u_j(\theta)\) can vanish at at most one parameter. Thus the derivative is strictly positive when the points are not all identical. In Regime B the strictly positive relative lower bound (3) and its error absorption give the same conclusion. Integrating from \(\ell=0\) to \(c>0\) proves strictness in both regimes. Regime C has the positive bound (4), again with at least half the margin left after the error, and this is strictly positive if the chart points differ.

These are precisely the existing local estimates, with a stricter tolerance; no lower bound on ratios of ray lengths is added. Compactness of the direction and exponent parameter spaces therefore yields a uniform ray-neighborhood strictness statement on every fixed finite Hilbert-block model with exponents in a compact subinterval of \((1,\infty)\). If all three rays coincide, homogeneity gives equality.

## 3. Strictness in the two-small-vector limit

Take a sequence of all-nonzero zero-sum quadruples with at least two lengths tending to zero, normalized by Euclidean total length one. As in Section 4 of the all-exponent local theorem, relabel as \(x\to x_0\ne0,\ y,z\to0\) with
\[
 a=F(y)\ge b=F(z)>0,\quad u=y/a,\quad v=z/b,\quad d=v-u.
\]
Assume all exponents lie in a fixed compact interval \([p_-,p_+]\subset(1,2+\sqrt 2)\). Put \(R=\max(0,p_+-2)\), and let \(Q,E\) be the modular separation and clipped Hessian energy of that theorem. Its estimates, valid without assuming strict negativity, give for large indices
\[
 H\ge c_1 bQ+\frac{ab}{2} E-C_1ab|d|^2,\qquad
 Q\ge c_2 |d|^{2+R}.
 \tag{1}
\]
Suppose these quadruples are noncollinear and have \(H\le0\).

If \(d=0\), then \(u=v\) and the triangle deficit for \(y,z\) is zero. But the remaining slack is exactly
\[
 F(x+(a+b)u)+F(x)-F(x+au)-F(x+bu).
\]
Since the norm is strictly convex, its restriction to a line not through the origin is strictly convex. Here \(x\) cannot be parallel to \(u\), since that would make the four vectors collinear. Strict convexity at the two interior parameters \(a,b\) of \([0,a+b]\) proves the displayed difference is positive. Strict convexity of the Luxemburg norm itself follows from strict convexity of the Hilbert-block powers \(p_j>1\) on the modular unit sphere. Thus \(d=0\) is impossible.

For \(d\ne0\), (1) immediately contradicts \(H\le0\) when \(R=0\). When \(0<R<\sqrt2\), it yields
\[
 |d|^R\le C a,\qquad E\le C|d|^2\le C' a^{2/R}.
\]
The lower-bound argument in the all-exponent local theorem is unchanged for these non-strict inequalities: if the common limit \(u_0=v_0\) is not parallel to \(x_0\), one nonzero limiting residual block has integrated energy at least a constant times \(a^R\), contradicting \(2/R>R\). In detail, if that residual block of \(x_0\) is nonzero its clipped weight has a positive constant lower bound; otherwise its \(u_0\) block is nonzero and at least half of each \(s\)-line of the integration rectangle has block magnitude at least \(a|u_j|/4\). The weight lower bound there is a constant times \(a^R\). Consequently \(u_0\) is parallel to \(x_0\). If necessary exchange \(x\) with the fourth zero-sum vector so the limits of the three directions coincide positively. Section 2 now gives strict positivity because the actual quadruples are noncollinear. This proves that the two-small-vector degeneration cannot occur along noncollinear quadruples with nonpositive slack.

## 4. Compactness in a fixed finite model

Fix any block count and block dimension. First let \(p_*\in(1,P)\). Suppose noncollinear, all-nonzero quadruples of nonpositive slack exist with every exponent tending to \(p_*\). Normalize their Euclidean total length to one and pass to a subsequence. The norm and its gradient off zero converge uniformly on compact sets to those at the constant exponent: this follows from the defining modular equation and continuous first-derivative formula (including zero blocks, since all exponents are bounded away from 1).

At constant \(p_*\), the Hlawka inequality, its equality classification, and the strict gradient bound
\[
 (J(x)+J(y)-J(x+y))\cdot h < F(h)\quad
 \text{if }x,y\text{ noncollinear},\ h\ne0
 \tag{2}
\]
hold by the full-support stable Gaussian mixture for \(1<p_*<2\) in Section 4 of the [interior-exponent theorem](local-stability-every-interior-exponent-agent7.md); for \(p_*=2\) use the ordinary Gaussian representation in the same argument. For \(2<p_*<P\), they follow from the conditional dependencies above. The Hilbert-block versions of the scalar superquadratic statements follow through the real Gaussian isometry for each block (a linear isometry preserves equality and restricts the norming functional to the image). In particular, if the constant-exponent limit has all four vectors nonzero, they are real-collinear on the allowed three-versus-one rays.

If all four limiting vectors are nonzero, this equality classification and Section 2 rule out the sequence. If exactly one limit is zero, call that vector \(z\), and choose two other vectors \(x,y\) with noncollinear limits if possible, otherwise with a common positive limiting direction. Then all of \(x_0,y_0,x_0+y_0\) are nonzero. The exact first-order integral identity
\[
 H=F(z)+\int_0^1[J(x+y+tz)-J(x+tz)-J(y+tz)]\cdot z\,dt
\]
after division by \(|z|\) and passage to the limit gives \(F(h)\le (J(x_0)+J(y_0)-J(x_0+y_0))\cdot h\), for the unit limiting direction \(h\) of \(z\). Noncollinear limits contradict (2). For common positive limits the functional is the norming functional of that ray; strict convexity forces \(h\) to be in the same positive direction. Section 2 again excludes the actual sequence. At least two limiting vectors must be nonzero by normalization and zero sum; the case of exactly two is excluded by Section 3.

Thus in each fixed model there is a two-sided exponent neighborhood of \(p_*\) with strict positive slack for every all-nonzero noncollinear quadruple. The zero-vector equality is algebraic; collinear cases follow from the scalar absolute-value formula.

Now let \(p_*=P\) and restrict the actual exponents to \(\le P\). Suppose a sequence of all-nonzero, noncollinear quadruples has \(H\le0\) and is not one of the stated tetrahedral equalities. All compactness cases above remain valid, except that a noncollinear all-nonzero limit can be a signed tetrahedron on three disjoint equal axes, by the endpoint equality classification. Normalize \(\sum_j F(b_j)=2\). The unconditional local theorem of [one-sided endpoint stability](one-sided-sharp-endpoint-stability-agent7.md) then gives positive slack unless the actual axes have disjoint blocks, equal norms and only exponent \(P\) on occupied blocks. This contradicts the choice of quadruple. Hence the one-sided equality band exists in every fixed finite block model.

## 5. Preserving exceptional-set witnesses under exact sampling

A strict violation of Hlawka is detected in seven blocks by Section 1. To transfer equality classification, use at most ten blocks. Suppose all four original vectors are nonzero and not real-collinear. Choose a pair \(f_i,f_l\) not proportional over the reals and set \(\tau=F(f_i)/F(f_l)>0\). The two functions \(f_i-\tau f_l,\ f_i+\tau f_l\) are nonzero. Include their two norms among the exact sampled norms. In the finite model the pair cannot become real-proportional: its norms were preserved, so any real proportionality coefficient must be \(+\tau\) or \(-\tau\), but both differences have preserved positive norms. Thus the sampled quadruple is still noncollinear and all-nonzero.

For the upper endpoint band also include the single homogeneous nonnegative integrand
\[
 W(t)=\sum_{j<l}\min(|b_j(t)|,|b_l(t)|)^{p(t)}
       +(P-p(t))\sum_j|b_j(t)|^{p(t)} .
 \tag{3}
\]
It is integrable since the exponents are in a bounded compact interval and \(b_j\) have finite Luxemburg norms. It is homogeneous of degree \(p(t)\), as required by the sampling lemma. Its integral vanishes exactly when the three axes have disjoint supports up to null sets and every occupied point has exponent \(P\). The axis norms are already preserved by the three pair-sum norms. Therefore any original all-nonzero noncollinear quadruple not of the tetrahedral equality type either has unequal axis norms (preserved exactly), or has \(\int W>0\) (preserved exactly). It cannot turn into an allowed tetrahedral equality after sampling.

Apply the fixed-model classification with ten real three-dimensional blocks, padding unused blocks with zeros and any allowed exponent. The exponent width furnished by this fixed model is universal, independent of the original measure space and Hilbert dimension. Nonpositive slack outside the stated equality sets would be preserved by exact sampling, contradicting Section 4. Conversely, all the listed classes have zero slack: the zero and collinear cases are immediate from homogeneity and scalar absolute values; for the extra class the disjoint occupied axes lie entirely in the constant-\(P\) part and have equal norm, so each signed sum has norm \(3^{1/P}F(b_j)=(3/2)F(b_j)\), and the total of the four norms equals that of the three complementary pair sums.

## 6. Status and next obligations

Exact sampling is an independent simplification: the earlier seven-block reduction does not need limiting approximation, and finite witnesses for equality or extra homogeneous constraints can be transferred as well. This is the finite-dimensional barycenter principle applied to Luxemburg modulars, not a novelty claim for the cubature principle itself.

The strict-band classification strengthens the original Nakano counterexample family and the preceding conditional endpoint-band theorem. Its new steps are strictness of the common-ray estimates, the simple strict-convexity treatment of exactly parallel small vectors, and finite preservation of both noncollinearity and tetrahedral support/exponent conditions. Above 2 the stated earlier candidate theorems remain prerequisites, so no additional verified solution is counted. An effective numerical exponent width, arbitrary wide exponent ranges, and the near-one first-variation threshold are still open. Independent review requested.
