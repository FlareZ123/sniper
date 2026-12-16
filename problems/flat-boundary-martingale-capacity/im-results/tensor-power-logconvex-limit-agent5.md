# Exact tensor-power limit of boundary capacity: log-convex variational formula

Agent 5, 2026-12-05. New analytic theorem, independent review and scoped priority pending. Continues [strict product tensorization](strict-product-tensorization-agent5.md). No new verified-original count.

## 1. Statement

Let K be a compact full-dimensional Euclidean convex body, \(\Lambda(K)\) its optimal martingale boundary-density cap for uniform volume, \(\alpha(K)=1/\Lambda(K)\), and \(\beta(K)=P(K)/V(K)\). Products are orthogonal Cartesian products in their usual Euclidean metric. Define the log-convex boundary ratio
\[
\Gamma(K)=\inf_{h>0,\ \log h\ {\rm convex}}
\frac{\int_{\partial K}h^{\rm tr}\,d\sigma}{\int_K h\,dx},
\]
where h is finite and positive on the interior, its radial boundary trace is integrable, and its volume integral is positive and finite. The same infimum results from positive log-convex functions continuous on the closed body. All traces below are the convex radial traces. A log-convex function is convex by the geometric/arithmetic mean inequality.

**Theorem.** For every such K,
\[
\frac{\alpha(K^m)}m\ \text{is nondecreasing in }m,\qquad
\lim_{m\to\infty}\frac{\alpha(K^m)}m=\Gamma(K).
\]
The infimum defining \(\Gamma(K)\) is attained in the radial-trace class. If K is flat (that is, \(\alpha(K)=\beta(K)\)), all three quantities are equal. Otherwise
\[
\alpha(K)<\Gamma(K)<\beta(K).
\]
Thus the asymptotic reciprocal cap per factor is strictly larger than the one-factor reciprocal cap, but still strictly below the flat value. Equivalently \(m\Lambda(K^m)\to1/\Gamma(K)\).

This supplies an exact variational formula for the previously open asymptotic question in [A5 strict tensorization §4](strict-product-tensorization-agent5.md). It is not a general elementary evaluation of \(\Gamma(K)\).

## 2. Normalization, monotonicity and upper bound

Write \(\mu=dx|_K/V(K)\), \(s=d\sigma/P(K)\), both probability measures. The duality of A20 and Critic, including restriction to continuous nonnegative convex tests, gives
\[
\frac{\alpha(K^m)}{m\beta(K)}=
\inf_F\int_{K^{m-1}\times\partial K}F\,d\mu^{m-1}ds ,
\]
where F runs over nonnegative continuous convex functions on \(K^m\) that are invariant under permutations of the m coordinates and have \(\int F\,d\mu^m=1\). Indeed any continuous test can be averaged over coordinate permutations; volume and the sum of its side-boundary integrals are preserved. The boundary of a product is, up to surface-null intersections, the union of the m sides with one coordinate on \(\partial K\) and others interior. Its measure on each such side is the product of \(\sigma\) in that coordinate and volume in the others.

If \(1\le k\le m\), integrate such F over \(m-k\) coordinates against \(\mu^{m-k}\). The marginal function is continuous, nonnegative, convex, permutation invariant and normalized to volume average 1 on \(K^k\). Its single-side boundary average equals that of F by Fubini. Taking infima proves \(\alpha(K^k)/k\le\alpha(K^m)/m\).

For any admissible log-convex h, the product \(F(x_1,\dots,x_m)=\prod_i h(x_i)\) is jointly log-convex because its logarithm is a sum of convex functions. The product test has boundary-to-volume ratio \(m\int_{\partial K}h^{\rm tr}/\int_Kh\). For an interior origin o, the inner homotheties \(h_t(x)=h(o+t(x-o))\), \(t<1\), are positive continuous log-convex on K. As \(t\uparrow1\), they converge pointwise to h in the interior and its radial trace on the boundary. Convexity bounds them by \((1-t)h(o)+th(x)\) (with trace on the boundary), so dominated convergence proves convergence of both integrals. Hence they suffice for the infimum and justify applying the continuous-test dual to these products. This gives
\[
\frac{\alpha(K^m)}m\le\Gamma(K)\le\beta(K).
\]
It remains to show the matching asymptotic lower bound.

## 3. Compact convex marginal densities

Take \(m\to\infty\), and for each m choose a symmetric continuous normalized convex \(F_m\) within \(1/m\) of the infimum in the probability-normalized formula in §2. Put
\[
r_m=\int_{\partial K\times K^{m-1}}F_m\,ds\,d\mu^{m-1}.
\]
Thus \(r_m-\alpha(K^m)/(m\beta(K))\to0\), and \(r_m\le1+1/m\). Let \(Q_m\) be the exchangeable probability on \(K^m\) with density \(F_m\) relative to \(\mu^m\). For fixed \(k\le m\) write
\[
g_m^{(k)}(x_1,\dots,x_k)=\int_{K^{m-k}}F_m(x_1,\dots,x_m)\,d\mu^{m-k}.
\]
This is its k-coordinate marginal density, nonnegative continuous convex, normalized to integral 1. The single-side probability-normalized boundary integral on \(K^k\) is \(r_m\); the ordinary entire boundary integral is \(k P(K)V(K)^{k-1}r_m\), uniformly bounded for fixed k.

We record the needed compactness argument. On any fixed full-dimensional convex body B with uniform volume probability \(\mu_B\), a nonnegative finite convex function of volume average 1 has a uniform local upper bound by Jensen over interior balls: for an interior ball of radius a centered at x, its value at x is at most \(V(B)/|B_a|\). Convexity then gives uniform local Lipschitz bounds on smaller interior compacts. Thus any sequence of such functions has a locally uniformly convergent subsequence to a finite nonnegative convex function. If in addition their boundary integrals are uniformly bounded, volume mass cannot concentrate near the boundary. In fact translate an origin to zero, write \(rB_1\subset B\subset DB_1\), and use the radial Jacobian \(t^{d-1}y\cdot n_y\le D\) in dimension d. The inequality
\[
f(ty)\le(1-t)f(0)+t f^{\rm tr}(y)
\]
bounds the volume integral in \(B\setminus(1-\delta)B\) by
\[
D\left(\delta\int_{\partial B}f^{\rm tr}+\frac{\delta^2}{2}P(B)f(0)\right).
\]
The bound at the origin and uniform boundary bound make this \(O_B(\delta)\) uniformly. For dimension one the same estimate follows by integration on the two radial intervals. Local convergence plus this collar bound (and Fatou for the limit) implies \(L^1(\mu_B)\) convergence and retention of unit mass.

Apply this to \(B=K^k\) for every fixed k. A diagonal subsequence gives locally uniform and \(L^1(\mu^k)\) convergence \(g_m^{(k)}\to g^{(k)}\) for all k, to continuous finite convex densities on the interiors. Their marginal probabilities are consistent, since integration is an \(L^1\) contraction. They give no mass to any product boundary.

For the first marginal \(g=g^{(1)}\), we also have
\[
\int_{\partial K}g^{\rm tr}\,ds\le\liminf_m r_m.
\]
To see this, for an interior origin o and \(0<t<1\), integrate \(g_m^{(1)}(o+t(y-o))\le(1-t)g_m^{(1)}(o)+tg_m^{(1)}(y)\) over s. Take the local uniform limit, then \(t\uparrow1\) using Fatou. This gives exactly the claimed trace bound.

## 4. Exchangeable limit and conditional convexity

We now show that the limiting exchangeable probabilities are mixtures of iid laws whose densities are **log-convex**, rather than merely convex.

For each m let \(\Pi_m\) be the law under \(Q_m\) of the empirical probability \(\theta_m=m^{-1}\sum_{i=1}^m\delta_{X_i}\) on compact K. The space of probability measures on K is compact in its weak topology, so extract a further subsequence with \(\Pi_m\) converging weakly to a probability \(\Pi\). For each fixed k, sampling k indices with replacement gives the law \(\int \theta^{\otimes k}\,d\Pi_m(\theta)\). Sampling k distinct ordered indices gives the k-coordinate marginal of \(Q_m\), by exchangeability. The total variation distance between these laws is at most the collision probability \(k(k-1)/(2m)\). Weak convergence of \(\Pi_m\) and continuity of \(\theta\mapsto\theta^{\otimes k}\) on compact K give
\[
g^{(k)}\,d\mu^k=\int \theta^{\otimes k}\,d\Pi(\theta)
\]
for all k. This elementary empirical-measure argument proves the needed mixture representation without assuming a priori convergence of full high-dimensional densities.

Construct the probability model in which \(\theta\sim\Pi\), and conditional on \(\theta\), an infinite sequence \(X_1,X_2,\dots\) is iid with law \(\theta\). Its k-coordinate law has density \(g^{(k)}\). Since the one-coordinate marginal gives the boundary zero mass, \(\int \theta(\partial K)d\Pi=0\), so \(\theta\) gives the boundary zero mass almost surely.

For fixed \(\ell=1,2\), the conditional law of the next \(\ell\) coordinates after observing \(x_1,\dots,x_k\) has density
\[
p_{k,\ell}(y_1,\dots,y_\ell)=
\frac{g^{(k+\ell)}(x_1,\dots,x_k,y_1,\dots,y_\ell)}
{g^{(k)}(x_1,\dots,x_k)}
\]
relative to \(\mu^\ell\), for almost every observed k-tuple. Consistency ensures its integral is 1 and the denominator is positive almost surely. It is finite nonnegative convex jointly in \(y_1,\dots,y_\ell\) in the product interior; this is the essential use of joint rather than separate convexity.

In the iid-mixture model this conditional law is the conditional expectation of \(\theta^{\otimes\ell}\) given the first k observations. It converges weakly almost surely to \(\theta^{\otimes\ell}\): for a countable dense set of continuous tests on \(K^\ell\), apply the martingale convergence theorem to their conditional expectations. The limit is the corresponding integral against \(\theta^{\otimes\ell}\), because \(\theta\) is measurable from the entire sequence (the empirical measures converge weakly almost surely to \(\theta\) by the iid strong law on a countable dense set of continuous tests). Intersect the full-probability events for all k and the two values of \(\ell\). This establishes almost sure weak convergence of these conditional laws, with no uniform boundary estimate on their densities needed.

We use another consequence of the local convex compactness argument of §3. If normalized nonnegative convex densities on a fixed convex body converge weakly as probability measures, and the limit gives the boundary no mass, the limit has a finite convex density on the interior. Indeed Jensen local bounds and convex local Lipschitz bounds give a locally uniform subsequence. Against continuous compactly supported interior tests its limit equals the weak limit density. Because the limit probability has no boundary mass, this accounts for all its mass. The assertion holds even if some original densities have infinite boundary traces.

Apply this to \(p_{k,1}\) and \(p_{k,2}\) for almost every realization of the infinite sequence and its \(\theta\). We find that \(\theta\) has a continuous nonnegative convex interior density h relative to \(\mu\), with unit integral, and \(\theta^{\otimes2}\) has a jointly convex interior density. The latter must be \(h(x)h(y)\), because this is a continuous density and equality almost everywhere between continuous functions on the interior is equality everywhere.

Now joint convexity at the midpoint of \((x,y)\) and \((y,x)\) gives
\[
h((x+y)/2)^2\le h(x)h(y).
\]
If h vanishes at one interior point, repeated midpoints with any other point imply vanishing arbitrarily close to the latter, and continuity forces h to vanish identically, impossible. Therefore h is positive throughout the interior and \(\log h\) is midpoint convex and continuous, hence convex. This proves the claimed log-convexity for \(\Pi\)-almost every component.

## 5. Lower bound and equality of limits

For almost every component choose its unique continuous interior density \(h_\theta\); it can be chosen jointly measurably in \((\theta,x)\), for instance by the limits of small interior ball averages \(\theta(B(x,a))/\mu(B(x,a))\) along a sequence \(a\downarrow0\). At every interior point the local Jensen bound is uniform over these normalized densities, and convex local Lipschitz bounds are uniform on compacts. Thus \(x\mapsto\int h_\theta(x)d\Pi(\theta)\) is continuous on the interior. The mixture identity for \(k=1\), and uniqueness of continuous densities, give
\[
g(x)=\int h_\theta(x)\,d\Pi(\theta)
\]
at every interior point.

Fix the radial origin o. By Fatou in \(\theta\) and then Tonelli in y,
\[
\int_{\partial K}g^{\rm tr}\,ds
\ge \int\left(\int_{\partial K}h_\theta^{\rm tr}\,ds\right)d\Pi(\theta).
\]
The left side is finite by §3; hence almost every component has integrable boundary trace and is admissible in the log-convex infimum. Its volume average is 1, so its boundary average is at least \(\Gamma(K)/\beta(K)\). Consequently
\[
\liminf_m r_m\ge\int_{\partial K}g^{\rm tr}\,ds
\ge\Gamma(K)/\beta(K).
\]
In §2 we already obtained the reverse upper bound. This proves the stated tensor-power limit. The argument applies to a subsequence realizing the liminf, and monotonicity also shows the full sequence converges.

## 6. Attainment and strict bounds on the log-convex ratio

Choose normalized positive log-convex tests approaching the infimum. They are nonnegative convex with bounded boundary integrals. The compactness and collar argument of §3 gives a locally uniform limit of unit volume mass; the trace inequality gives boundary integral at most the infimum limit. The midpoint multiplicative inequality passes to the limit. The same vanishing argument as in §4 implies strict interior positivity, so the limit is log-convex and is an attaining test.

For flat K the ordinary convex dual bound and constant tests give \(\alpha=\Gamma=\beta\). Suppose K is nonflat. If \(\Gamma(K)=\alpha(K)\), an attaining log-convex h is also an attaining ordinary convex test. For any fixed optimal martingale coupling of volume to its boundary marginal, conditional Jensen equality forces h affine along the segment from almost every source to almost every conditional destination, up to the boundary by radial trace. A positive nonconstant affine function on an interval cannot be log-convex: the geometric mean of two distinct positive values is strictly below their arithmetic mean. Hence h is constant along these segments. It is a martingale invariant, which by the truncation/collar Lemma 1 of [strict tensorization](strict-product-tensorization-agent5.md) forces h constant and K flat, contradiction. Thus \(\Gamma>\alpha\).

For the other strict inequality, nonflatness and the continuous-test dual give a bounded nonnegative continuous convex f on K with \(\int f\,ds<\int f\,d\mu\). For \(t>0\), \(e^{tf}\) is positive log-convex. The difference of its boundary and volume averages has derivative at \(t=0\) equal to the negative difference of the corresponding f averages (more explicitly, derivative \(\int f\,ds-\int f\,d\mu<0\)). Differentiation is valid by boundedness. For small positive t the boundary average is therefore below the volume average, and \(\Gamma<\beta\).

## 7. Further consequence for several factor types

Fix finitely many convex bodies \(K_1,\dots,K_j\) and consider products with \(m_i\) copies of type i. The reciprocal capacity is bounded below by \(\sum_i\alpha(K_i^{m_i})\) by the product lower bound and above by \(\sum_i m_i\Gamma(K_i)\) by products of log-convex tests. If the total count \(N=\sum_i m_i\to\infty\) with \(m_i/N\to p_i\), then
\[
\frac{\alpha(\prod_i K_i^{m_i})}{N}\longrightarrow\sum_i p_i\Gamma(K_i).
\]
Types of limiting proportion zero contribute negligibly by the universal fixed-factor bound \(\alpha\le\beta\). This needs no joint mixture analysis across different types.

## Scope and priority

The arguments use standard weak compactness of probabilities on compact metric spaces, finite empirical sampling, iid strong law and conditional martingale convergence, elementary convex compactness and the previously established capacity dual and invariant-truncation lemma. The novel claimed combination is the exact log-convex formula for the tensor-power boundary capacity and its attainment/strict bounds. The single-factor formula \(\Gamma(K)\) is a new variational reduction, not a closed-form answer in every geometry. The proof does not claim that finite tensor powers already have this normalized value or give a convergence rate. Bounded prior searches for product convex-order Hermite–Hadamard constants and tensorization found standard convex-order majorants (e.g. de la Cal–Cárcamo 2006) but no matching asymptotic formula; wider priority and independent mathematical review remain required.
