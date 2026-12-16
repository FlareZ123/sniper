# Local Hlawka stability throughout the exponent range; reduction of first-threshold obstructions

**Status:** rigorous candidate partial result toward the exact constant-exponent threshold, independent review pending. This strengthens the local and two-small-vector parts of the [two-sided variable-exponent theorem](../../nakano-hlawka-near-two/im-results/two-sided-hilbert-block-stability-agent7.md). It does not settle the sharp threshold \(p_0=\log3/\log(3/2)\).

## Statements

Fix a finite Hilbert-block model with modular \(\rho(x)=\sum_j|x_j|^{p_j}\) and Luxemburg norm \(F_{\mathbf p}\); fix a compact exponent range \([P_-,P_+]\subset(1,\infty)\).

1. There exists a uniform angular neighborhood size \(\tau>0\) (depending on the finite model and exponent range) such that any three nonzero vectors whose Euclidean unit directions are within \(\tau\) of one common direction satisfy Hlawka, for arbitrary positive lengths and every exponent vector in the range.
2. If \(P_+<2+\sqrt2\), there exists \(\delta>0\) such that any four-vector zero-sum configuration \(f_1,\ldots,f_4\), normalized by \(\sum |f_i|=1\), with at least two lengths below \(\delta\), satisfies Hlawka for every exponent vector in the range. Here the four-vector slack is \(\sum F(f_i)-\tfrac12\sum_{i<j}F(f_i+f_j)\).
3. In particular at the first possible failure threshold \(p_*\) for the real constant-exponent Hlawka property, with \(2<p_*\le p_0\), compactness in dimension three shows that at least one of the following must occur:
   * a genuine non-common-ray equality configuration at \(p_*\), with all four vectors nonzero and all three complementary pair sums nonzero;
   * noncollinear nonzero \(x,y\) with \(\|J_{p_*}(x)+J_{p_*}(y)-J_{p_*}(x+y)\|_{q_*}=1\), where \(q_*=p_*/(p_*-1)\), \(J_p=\nabla\|\cdot\|_p\). This is a one-small-vector tangent equality.

The first two degenerations (arbitrary nearly aligned lengths, and two vanishing lengths) cannot create the first failure anywhere up to the conjectured threshold. The common-ray conclusion itself has no upper exponent restriction.

## 1. Scalar weighted Jensen inequality and strictness

For any convex scalar function \(G\) on an interval and positive weights \(a,b,c\), put \(W=a+b+c\), weighted means \(\bar x,\bar x_{ij}\), and
\[
 \Delta_G=\sum_i a_iG(x_i)+W G(\bar x)-\sum_{i<j}(a_i+a_j)G(\bar x_{ij}).
\]
Then \(\Delta_G\ge0\). Indeed affine functions have slack zero; on a compact interval a convex function is represented (up to an affine function, or by approximation on interior compact intervals) as a positive mixture of absolute-value functions \(G(t)=|t-\xi|\). For the latter the slack is exactly the scalar Hlawka inequality applied to \(a_i(x_i-\xi)\), by homogeneity. The scalar inequality follows directly by splitting signs; in the four-scalar zero-sum form, slack is zero if there are at most one positive or at most one negative scalar, and otherwise is twice the smallest of the four absolute values.

If \(G''>0\) almost everywhere and \(G'\) is locally absolutely continuous, \(\Delta_G>0\) whenever the three points are not all equal. To see the kernel has positive integral, order \(x\le y\le z\). If \(x<y\), choose \(\xi\in(x,\min(y,\bar x))\), a nonempty interval. Then the four scalars have two positive and two negative nonzero values (the fourth is minus their sum). If \(x=y<z\), choose \(\xi\in(\bar x,z)\) instead. The kernel is strictly positive on the indicated interval. Radial powers \(G(t)=c|t|^p/p\) in a real Euclidean block, \(p>1\), have the same positivity and strictness by representing \(|t|^p\) as a positive constant times the spherical integral of \(|\ell(t)|^p\); almost every direction distinguishes at least two distinct points. This includes the quadratic case.

## 2. A local perturbation lemma without small-exponent restriction

Use the notation and hypotheses of Section 3 of the [two-sided manuscript](../../nakano-hlawka-near-two/im-results/two-sided-hilbert-block-stability-agent7.md), but allow each \(r_j=p_j-2\) in any fixed compact interval \(I_r\subset(-1,\infty)\) (include zero for constant quadratic blocks). The reference radial Hessians are \(K_j(q)=k_j(q)(I+r_jP_q)\), \(k_j(q)=c_j|q|^{r_j}\), with the corresponding clipped scalar weights \(\widetilde k_j\). As there, assume the Hessian error is a block-diagonal perturbation bounded in each block by \(\eta k_j\), plus a coupled matrix error relatively bounded by \(\eta\widetilde K\), in the line-derivative sense. On a bounded convex chart the weighted slack is nonnegative for sufficiently small \(\eta>0\), uniformly over all positive weights. We prove this extension; the essential change is to divide the weights into three regimes rather than demand pointwise integrand positivity for all weights.

As in that manuscript, \(g_G(h)=G(z)-G(z+h)+\nabla G(z+h)\cdot h\); for a reference block
\[
 g_j(h)=\int_0^1\theta K_j(z_j+\theta h)[h,h]\,d\theta
 \asymp c_j|h|^2(|z_j|+|h|)^{r_j},\qquad h\ne0.
 \tag{1}
\]
The two-sided constants are uniform over \(I_r\). Indeed \(I+rP\) has eigenvalues in a fixed positive interval; the affine-line integral for negative \(r\) is bounded by \(2|d|^r/(1+\min I_r)\) for a nonzero slope \(d\), by projection. For nonnegative \(r\) the upper bound follows from the triangle inequality and the lower bound follows by integrating on a fixed positive-measure subinterval where the affine argument's length is at least a constant times \(|z_j|+|h|\) (if \(|z_j|\ge2|h|\) use the reverse triangle inequality; otherwise project onto \(h\)). The same estimates hold for the ordinary first-order Bregman divergence with integral kernel \(1-\theta\), by using a subinterval away from both endpoints. These estimates include the quadratic entries and zero displacement is interpreted as zero.

Sort \(a\ge b\ge c>0\). As before, differentiating the slack in the last weight \(\ell\in[0,c]\) gives \(g_G(v)+g_G(w)-g_G(v')\), where
\[
 v=\frac a{a+\ell}(x-z),\quad w=\frac b{b+\ell}(y-z),\quad
 v'=\alpha v+\beta w,\quad s=\frac b{a+b+\ell},\quad
 \alpha=1-s,\quad\beta=\frac{b+\ell}{a+b+\ell}\le2s.
 \tag{2}
\]
The slack at \(\ell=0\) is zero.

### Regime A: \(a/b\) large

Fix small positive constants \(\kappa_0,s_0\) depending only on \(I_r\). If \(a/b\) is large enough, \(s<s_0\) for all \(\ell\). Put \(d=v'-v\) and \(u(\theta)=v+\theta d\). Good blocks satisfy \(|w_j|\le\kappa_0|v_j|\), the others are bad. Let \(m,M\) be uniform lower and upper eigenvalue bounds for \(I+r_jP\). On a good block, \(|d_j|\le(1+2\kappa_0)s|v_j|\), and
\[
 d_j=-s u_j+e_j,\qquad
 |e_j|\le s(2\kappa_0+s(1+2\kappa_0))|v_j|.
\]
Choosing \(\kappa_0,s_0\) small makes \(|u_j|\ge|v_j|/2\) and \(|e_j|\le(m/2M)s|u_j|\). Consequently
\[
 -K_j(z_j+u_j)[u_j,d_j]\ge (m/2)s k_j(z_j+u_j)|u_j|^2 .
\]
The absolute derivative is at most \(Cs k_j|u_j|^2\). The good-block energy \(A=\sum_{\rm good}\int k_j|u_j|^2\) is finite (a nonzero good block has nonzero slope; the all-zero block contributes zero).

On a bad block \(|u_j|\le C|w_j|,\ |d_j|\le Cs|w_j|\). By (1), the triangle inequality for nonnegative powers, and the affine-line integral for negative powers, exactly as in Section 3 of the two-sided manuscript,
\[
 \int_0^1 k_j(z_j+u_j)|u_j||d_j|\,d\theta
 \le C s^\nu g_j(w_j),\qquad
 \nu=\min(1,1+\min I_r)>0.
\]
For negative powers split into \(|z_j|\ge2C|w_j|\), where the weight is comparable to \(c_j(|z_j|+|w_j|)^{r_j}\), and its complement, where the integral is at most \(C c_j|w_j||d_j|^{1+r_j}\). A zero slope contributes zero. The reference slack at (2) is therefore at least \(c_* sA+g_0(w)/2\) after shrinking \(s_0\). The block-diagonal error in the segment difference is bounded by \(C\eta sA+C\eta s^\nu g_0(w)\). On good blocks the clipped quadratic energies in \(u,d\) are at most \(A,Cs^2A\) integrated; on bad blocks they are at most \(C_R g_0(w),C_Rs^2g_0(w)\), respectively, since negative powers are clipped and the chart is bounded, and nonnegative powers are bounded by \(C c_j(|z_j|+|w_j|)^{r_j}\). Thus the coupled error costs at most \(C_R\eta s(A+g_0(w))\) by Cauchy–Schwarz. Also \(|g_{G-G_0}(w)|\le C\eta g_0(w)\). Absorb into the reference slack for small \(\eta\) and integrate in \(\ell\). This regime works for all \(I_r\).

### Regime B: \(a/b\) bounded, \(c/b\) small

For fixed \(a/b\le L\), the \(\alpha,\beta\) in (2) are bounded away from zero and one when \(c/b\) is sufficiently small, and \(\alpha+\beta=1+\ell/(a+b+\ell)\) tends uniformly to 1 as \(c/b\to0\). For any reference scalar power with \(p>1\), \(g(h)\) is strictly increasing with displacement along either ray away from 0, since \(g'(h)=hG''(z+h)\) almost everywhere. Hence for \(\alpha,\beta>0,\alpha+\beta=1\),
\[
 g(v)+g(w)-g(\alpha v+\beta w)>0
\]
unless \(v=w=0\): if both nonzero, \(g\) at the intermediate point is at most \(\max(g(v),g(w))\); if one zero, strict monotonicity applies. Spherical integration gives the same strictness for radial blocks.

There is a uniform positive relative margin
\[
 g_j(v_j)+g_j(w_j)-g_j(\alpha v_j+\beta w_j)
 \ge \kappa\,(g_j(v_j)+g_j(w_j))
 \tag{3}
\]
over \(I_r\), bounded-away-from-zero-and-one \(\alpha,\beta\) with \(\alpha+\beta=1\), and also when \(\alpha+\beta\) is sufficiently close to 1. For the proof normalize \(|z_j|+|v_j|+|w_j|=1\) and restrict to their span (dimension at most three). Take a convergent subsequence of all these parameters, including \(r_j\). The defining integrals are continuous: when the displacement limit is nonzero, the possible singularity is uniformly integrable by projection and the fact \(\min I_r>-1\); when displacement tends to zero use (1). If \(v_j,w_j\) do not both tend to zero, strictness just established gives positive limiting relative margin. If both tend to zero, \(|z_j|\to1\), and Taylor expansion relative to the uniformly positive reference Hessian at \(z_j\) reduces to the quadratic estimate \(\alpha^2+\beta^2<1\). Compactness proves (3), including sufficiently small perturbations of \(\alpha+\beta=1\). Taking \(c/b\) small gives the reference margin for the whole integral in (2). The error satisfies \(|g_{G-G_0}(h)|\le C\eta g_0(h)\) from the Hessian hypothesis and Taylor integral, so is absorbed by (3).

### Regime C: all three weights comparable

The remaining weights \(a,b,c\) after normalization by \(W\) are uniformly bounded below. For a reference block, with \(V=x_j-z_j,\ U=y_j-z_j\), set \(T=|z_j|+|V|+|U|\). There is a uniform constant \(\kappa'>0\) such that its full weighted slack is at least
\[
 \kappa' c_j (|V|^2+|U|^2)T^{r_j}.
 \tag{4}
\]
Again normalize \(T=1\), restrict to a span of dimension at most three, and take subsequences. If \(V,U\) do not both tend to zero, Section 1 gives strict positivity, and radial powers are jointly continuous in parameters. If \(V,U\to0\), \(|z_j|\to1\); Taylor expansion relative to the positive Hessian reduces to the quadratic weighted slack. For quadratic form \(h^T K h/2\) it equals
\[
 \frac12\sum_{i<j}\frac{a_i a_j a_k}{W(a_i+a_j)}K[x_i-x_j,x_i-x_j],
\]
where \(k\) is the remaining index. Comparable normalized weights and the fixed Hessian bounds give (4). Zero displacements are trivial.

All full and pairwise reference Jensen gaps in this regime are bounded above by a constant times the expression in (4) without \(\kappa'\). Indeed write them as weighted sums of Bregman divergences to the corresponding means. Use the line-integral estimate (1) with kernel \(1-\theta\); if \(|V|+|U|\ge T/4\), all displacements are \(O(T)\), and a negative-power bound is at most \(C|h|^{2+r}\le C T^{2+r}\) since \(2+r>0\). If \(|V|+|U|<T/4\), all endpoints and means stay away from zero by a constant multiple of \(T\). The same conclusion holds. Each error Jensen gap is bounded by \(C\eta\) times the corresponding reference gap by the relative Hessian hypothesis. Since the slack equals the sum of pairwise Jensen gaps minus the full gap, (4) absorbs the total error. This proves positivity in Regime C.

Choose the Regime A threshold \(L\) first, then the small \(c/b\) cutoff in Regime B, then \(\eta\) small enough for all three regimes. They exhaust the weights, proving the extension.

## 3. Application to all common positive rays

At a fixed exponent vector \(\mathbf p^0\) and direction \(x_0\), use an affine positive-ray chart \((1,t)\) as in Section 4 of the two-sided manuscript. Let \(I\) be the transverse coordinates of the blocks nonzero at the chart center, \(S\) the full zero blocks. Take the constant reference Hessian on \(I\) to be the \(II\) block of the actual chart Hessian at \((\mathbf p^0,x_0)\), and reference radial weights on \(S\) to be \(\gamma_j(\mathbf p^0,x_0)|t_j|^{r_j}\), with \(\gamma_j\) as in (2) of that manuscript and actual exponent \(r_j=p_j-2\). The constant block is positive definite: in the exact residual Hessian formula (1) of that manuscript, a transverse vector supported on \(I\) has zero energy only if it is proportional to the ray, impossible for a nonzero vector with distinguished first coordinate zero. On \(I\) all modular blocks are smooth near the center, so the Hessian error on \(I\) is small. On \(S\) the diagonal coefficient error is small by continuity of \(\gamma_j\). For the coupled continuous matrix term, after normalization by the clipped square roots, its factors on \(S\) are bounded by constants times \(|t_j|^{1+r_j}\) for negative powers, and \(|t_j|^{1+r_j/2}\) for nonnegative powers. Both tend uniformly to zero over the compact exponent range, since \(P_->1\). Thus the relative error hypotheses of Section 2 hold in a sufficiently small fixed neighborhood of the chart center and exponent vector. Positive homogeneity identifies weighted slack with Hlawka for arbitrary lengths. Compactness of the product of exponent parameter set and Euclidean unit sphere, and a finite covering (or the sequential contradiction formulation), gives a uniform common-ray neighborhood. This proves Statement 1.

## 4. Two vanishing lengths throughout \(p<2+\sqrt2\)

Suppose a sequence of strict violations has exponent vectors in \([P_-,P_+]\) and two vanishing Euclidean lengths after normalization. By permutations and subsequences, let \(x\to x_0\ne0,\ y,z\to0,\ \mathbf p\to\mathbf p^0\). Adopt Section 6 notation of the two-sided manuscript: \(a=F(y)\ge b=F(z)>0,\ u=y/a,\ v=z/b,\ d=v-u\),
\[
 Q=\sum_j|d_j|^2(|u_j|+|v_j|)^{r_j},\qquad
 E=\int_{[0,1]^2}M_c(x+sau+tbv)[u,u]\,ds\,dt.
\]
The modular midpoint gap and the clipped-Hessian estimate proved there extend unchanged to this compact exponent range. More explicitly the scalar block midpoint estimate uses the positive lower eigenvalue of the radial Hessian over the range, and for negative exponents its integrability constant is \(2/(P_--1)\); the proof for nonnegative exponents uses a fixed subinterval near the longer endpoint. Since the \(u,v\) modulars are one, their block lengths are bounded by one; \(1-F(h)\ge (1-\rho(h))/P_+\) when \(F(h)\le1\). Thus the triangle deficit is at least \(cbQ\), with \(Q\ge c'|d|^{2+R}\), \(R=\max(0,P_+-2)\), by finite block count.

On the rectangle away from the origin the exact Hessian residual formula is still valid, with uniform bounded coefficients and continuous gradients. Clip negative powers at 1 as before. The proof of (15) in the two-sided manuscript uses only \(r>-1\), the affine-line integrability of negative powers, and compactness of the other factors. Its lower bound now reads \(-C a^{\min(0,P_--2)}Q-C|d|^2\) for the integrated remainder: in the bad block case the direct expansion uses \(1+r>0\), and in the good case projection bounds the power integral by \(C(a|u_j|)^r\). Multiplied by \(ab\) the cost in \(Q\) is \(O(b a^{\min(1,P_--1)}Q)\), absorbed by the modular gap as \(a\to0\). The bounded clipped form gives (14) there and hence
\[
 H_F\ge c_1 bQ+\frac{ab}{2}E-C_1ab|d|^2
\]
for sufficiently large index. If \(R=0\), the lower bound for \(Q\) immediately contradicts strict violation. For \(R>0\), negativity forces \(d\ne0,\ |d|^R\le C a,\ E\le C|d|^2\le C' a^{2/R}\). In particular pass to a subsequence \(u,v\to u_0\) with \(F_{\mathbf p^0}(u_0)=1\).

If \(u_0\) is not parallel to \(x_0\), its exact limiting residual \(u_0-(J_{\mathbf p^0}(x_0)\cdot u_0)x_0/F_{\mathbf p^0}(x_0)\) has a nonzero block. The clipped scalar weight there is bounded below by \(c\min(1,|X_j|^R)\) on the compact rectangle. If the limiting \(x_0\) block is nonzero, the integrated energy stays bounded below; otherwise the residual implies \((u_0)_j\ne0\), so the affine-line projection lower bound on at least half the \(s\)-interval gives \(E\ge c a^R\). Since \(R<\sqrt2\), both contradict \(E\le C' a^{2/R}\). Thus \(u_0\) is parallel to \(x_0\). Exchange \(x\) with the fourth zero-sum vector if necessary to align all three positive ray directions; Statement 1 contradicts the strict violations. This proves Statement 2.

## 5. Consequence for the sharp threshold

The existing dimension reduction (Lee, arXiv:2610.23785, Theorem 4.3; see also the companion [near-two proof](near-two-stability-agent7.md)) reduces the real constant-exponent classification to dimension three. Validity is closed in the exponent, and the known stable-embedding monotonicity makes the valid range an interval. Let \(p_*\) be its upper endpoint. The original candidate theorem gives \(p_*>2\); the known cyclic obstruction gives \(p_*\le p_0<2+\sqrt2\).

Take violations with exponents tending down to \(p_*\), normalized four-vector zero-sum quadruples with Euclidean length sum 1. Pass to a limit. Continuity gives equality at \(p_*\). Statement 2 excludes two vanishing vectors; Statement 1 excludes three vectors on a common positive ray in the limit. If all four limiting vectors are nonzero, no complementary pair sum can vanish: the quadruple would be \(\{u,-u,v,-v\}\), whose slack is \(2F(u)+2F(v)-F(u+v)-F(u-v)>0\) by strict convexity and nonzero \(u,v\) (the two triangle equalities cannot both hold). This is the first alternative in Statement 3.

If exactly one limiting vector is zero, label it \(z\). Choose \(x,y\) among the others with noncollinear limits if possible; otherwise two with the same positive direction. The gradient integration formula in the two-sided manuscript shows, after division by \(|z|\), that strict violation forces
\[
 F_{p_*}(\zeta)\le (J_{p_*}(x_0)+J_{p_*}(y_0)-J_{p_*}(x_0+y_0))\cdot\zeta
\]
for some Euclidean unit limit \(\zeta\) of \(z/|z|\). Because Hlawka holds at \(p_*\), applying it to \(x_0,y_0,t h\), dividing by \(t\), and taking \(t\downarrow0\) shows the functional on the right is bounded above by \(F_{p_*}(h)\) for every \(h\). Thus its dual norm equals 1. In the collinear positive-direction case the functional is just the unique norming functional of that ray; strict convexity forces \(\zeta\) to have its positive direction, contradicting Statement 1. Otherwise \(x_0,y_0\) are noncollinear and the second alternative holds. This proves Statement 3.

## 6. Further necessary condition on a nondegenerate threshold equality

Let \(f_i\) be such a zero-sum equality, \(r_i=\|f_i\|_{p_*}>0\), \(b_j=\|f_1+f_{j+1}\|_{p_*}>0\) for \(j=1,2,3\); \(\sum r_i=\sum b_j\). Since Hlawka at \(p_*\) holds in every dimension, append an extra coordinate \(t s_i\) with \(\sum_i s_i=0\). Expanding the norm of each nonzero base vector as \(F+(|t s_i|^{p_*}/(p_* F^{p_*-1}))+o(|t|^{p_*})\), the nonnegative slack forces the scalar weighted power inequality
\[
 \sum_{i=1}^4\frac{|s_i|^{p_*}}{r_i^{p_*-1}}
 \ge\sum_{j=1}^3\frac{|s_1+s_{j+1}|^{p_*}}{b_j^{p_*-1}}
 \quad\text{for all real }s_i,\quad\sum_i s_i=0. \tag{5}
\]
Moreover every scalar coordinate quadruple of the equality configuration attains equality in (5), since summing their inequalities gives exactly the original zero slack. Thus the remaining nondegenerate obstruction requires multiple extremal directions of a specific weighted scalar three-dimensional operator. For instance (5) with two \(s\)'s \(1,-1\) and the others zero bounds the sums of two reciprocal input powers against the corresponding two nonzero output reciprocal powers; with \(s=(1,1,-1,-1)\) it bounds the sum of all reciprocal input powers below by \(2^{p_*}\) times the corresponding output reciprocal power. These are exact necessary conditions for any threshold equality.

For equal \(r_i\) there is no nondegenerate threshold equality below \(p_0\): the unweighted Hadamard power estimate for \(p\ge2\),
\[
 \sum_j\|f_1+f_{j+1}\|_p^p\le 2^{p-2}\sum_i\|f_i\|_p^p,
\]
follows coordinatewise from the inverse transformation \(f_i=(\pm b_1\pm b_2\pm b_3)/2\) (even sign pattern) and the iterated Rademacher inequality \(E|\sum \epsilon_j t_j|^p\ge\sum |t_j|^p\). The latter follows from \((|x+y|^p+|x-y|^p)/2\ge |x|^p+|y|^p\). Hölder on the three output norms then gives \(\sum b_j\le 3^{1-1/p}2^{1-2/p}(\sum r_i^p)^{1/p}<\sum r_i\) for equal positive \(r_i\) and \(p<p_0\), since \(3^{1-1/p}<2\). This rules out equal-length nondegenerate first equality strictly below the conjectured endpoint.

The proof leaves the unequal-length weighted operator problem (5) and the one-small-vector gradient equality as the two unresolved threshold mechanisms. It does not assert that either can actually occur.
