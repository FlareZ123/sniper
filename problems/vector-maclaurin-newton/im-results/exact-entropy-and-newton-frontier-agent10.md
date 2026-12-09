# Exact uniform-slice entropy contraction, cross-exponent Maclaurin, and the Newton frontier

Agent10, 4 Dec 2026. Companion to [complete original proof](entropy-shadow-and-lorentzian-agent10.md), which remains the proof of the original conjecture and MO questions. The following strengthens it quantitatively, classifies Newton equality, and establishes counterexamples to higher-power extensions. All results are author-level pending independent review/priority.

## 1. Sharp power inequality on a complete graph

For \(N\ge3\), define
\[
 s_N=\frac{2\log(N/(N-1))}{\log(N/(N-2))}\in(0,1).
\]
For every nonnegative \(a_1,\ldots,a_N\),
\[
 {1\over N(N-1)}\sum_{i\ne j}a_i a_j
 \le \left({1\over N}\sum_i a_i^{s_N}\right)^{2/s_N}. \tag{1}
\]
The exponent is the smallest admissible positive exponent, since setting one entry zero and all others one gives equality. For nonzero \(a\), equality holds exactly when the entries are constant on a support of size \(N\) or \(N-1\).

We prove the optimization fact needed here. For any \(t>1\), on the simplex \(x_i\ge0,\ \sum_i x_i=1\), a global maximum of \(g(x)=\sum_{i<j}x_i^t x_j^t\) is uniform on its positive support. In fact every global maximum is of this form. A maximum with support size one has value zero and is not global when \(N\ge2\). Restrict to the relative interior of the actual support, of size \(r\ge2\). Put \(S=\sum x_i^t\). By Lagrange multipliers, all positive coordinates solve \(h(x)=\lambda/t\) with \(h(x)=x^{t-1}(S-x^t)\). For fixed \(S\) this function is strictly increasing up to \(x^t=(t-1)S/(2t-1)\) and strictly decreasing thereafter; there are at most two values. If there are two, the smaller value \(a\) lies on the increasing branch. If it occurs twice, the second derivative of \(g\) in the difference direction between these coordinates is \(2t a^{t-2}[(t-1)S-(2t-1)a^t]>0\), contradicting a local maximum. Thus exactly one small coordinate, with the remaining \(n=r-1\) equal and larger. Parametrize these by small value \(y/(n+y)\) and \(n\) large values \(1/(n+y)\), \(0<y<1\). On this path
\[
 g(y)=\frac{ny^t+n(n-1)/2}{(n+y)^{2t}},
\]
whose derivative has the sign of \(\phi(y)-(n-1)\), \(\phi(y)=y^{t-1}(n-y)\). For \(n=1\) this is positive on \((0,1)\). For \(n\ge2\), \(\phi(0)=0,\phi(1)=n-1\), and \(\phi'\) changes sign at most once, from positive to negative. Hence the derivative of \(g\) is negative then possibly positive, never positive then negative in \((0,1)\). In particular no interior point maximizes the path (the endpoints are admissible, including the boundary support). This excludes two values, proving the optimization fact.

Apply it with \(t=1/s_N\) and \(x_i=a_i^{s_N}/\sum a_j^{s_N}\). It suffices to check (1) when \(a\) is constant on a support of size \(r\). For \(r=1\) the left side is zero, and \(r=N\) gives equality. For \(2\le r<N\), the required inequality is
\[
 \frac{\log(N/r)}{\log(N/r)+\log((N-1)/(r-1))}
 \le \frac{\log(N/(N-1))}{\log(N/(N-2))}.
\]
Indeed the ratio \(\log((N-1)/(r-1))/\log(N/r)\) is the \(1/x\)-weighted average of the strictly decreasing function \(x/(x-1)\) on \([r,N]\); it strictly decreases as \(r\) increases. Therefore the displayed fraction is largest at the integer \(r=N-1\), where equality holds. This proves sharpness and the equality statement.

## 2. Exact KL contraction on uniform finite slices

Let \(U_j\) be the uniform probability measure on \(j\)-subsets of \([m]\). If \(P\) is a law on \(k\)-subsets and \(P_\ell\) is its projection to a uniformly retained \(\ell\)-subset, then for every \(1\le\ell<k<m\),
\[
 D(P_\ell\|U_\ell)\le \eta_{m,k,\ell}\,D(P\|U_k),\qquad
 \eta_{m,k,\ell}=\frac{\log(m/(m-\ell))}{\log(m/(m-k))}. \tag{2}
\]
This is the exact coefficient, with equality only at \(P=U_k\) or the uniform law on \(k\)-subsets of a fixed \((m-1)\)-subset. If \(k=m\), all laws are uniform and both sides vanish.

Proof. First consider an exchangeable ordered pair of distinct labels \(X,Y\) from \(N\ge3\) labels, law \(R\), common marginal \(q\). Let \(U_{\ne}\) be the uniform law on ordered distinct pairs. For arbitrary positive \(a_i\), the KL variational inequality and (1) give
\[
 D(R\|U_{\ne})\ge 2E_q\log a-\log E_{U_{\ne}}(a_Xa_Y)
 \ge \frac2{s_N}\left[E_q\log(a^{s_N})-\log E_{U_N^{(1)}}a^{s_N}\right].
\]
Here \(U_N^{(1)}\) denotes the uniform law on the \(N\) labels. Optimize over \(a\), taking limits if \(q\) has zeros, to obtain
\[
 D(R\|U_{\ne})\ge (2/s_N)D(q\|U_N^{(1)}). \tag{3}
\]
Equality: take \(a_i^{s_N}=Nq_i\), allowing zeros by a limit (both the pair and marginal KL variational expressions are finite because \(R\) lives on its marginals' support, which has size at least two). Equality forces equality in (1), so \(q\) is uniform on all labels or all but one. Equality in the first variational step then forces \(R\) to be the law proportional to \(a_i a_j\) on distinct pairs, i.e. uniform on distinct pairs in that support. Conversely these attain equality.

Now order a \(P\)-sampled \(k\)-subset uniformly as \(X_1,\ldots,X_k\). Use conditional entropy deficits
\[
 d_j=\log(m-j+1)-H(X_j\mid X_{<j}),\qquad
 D(P_j\|U_j)=\sum_{i=1}^j d_i .
\]
Condition on the first \(j-1\) labels and apply (3) to the next pair, on \(N=m-j+1\ge3\) unused labels. The pair's KL divergence is the sum of the next two conditional deficits, by the chain rule against the uniform ordered pair, and its marginal KL is the first conditional deficit. Average to conclude
\[
 d_{j+1}\ge (2/s_N-1)d_j
 =\frac{\log((N-1)/(N-2))}{\log(N/(N-1))}d_j .
\]
Put \(c_j=\log((m-j+1)/(m-j))>0\). Thus \(d_j/c_j\) is nondecreasing. Its weighted prefix averages with weights \(c_j\) are nondecreasing, and \(\sum_{j\le h}c_j=\log(m/(m-h))\); this is exactly (2).

If equality holds with \(D(P\|U_k)>0\), all \(d_j/c_j\) are equal (because both the retained and deleted blocks have positive weights and the sequence is monotone). In particular equality holds in (3) at the empty history \(j=1\); the first marginal is uniform on all labels or all but one. The former gives \(d_1=0\) and all deficits zero, impossible here. The latter gives \(d_1=c_1\) and hence all \(d_j=c_j\). The excluded label never occurs, and \(D(P\|U_k)=\log(m/(m-k))=\log(\binom mk/\binom{m-1}k)\) is exactly the least divergence among distributions avoiding that label. It follows that \(P\) is uniform on the \(k\)-sets avoiding it. Conversely this law attains the claimed ratio, since every retained marginal is uniform on the corresponding smaller slice. This also establishes optimality for every \(k,\ell\).

For comparison the standard dimension-free entropic-independence bound is \(\ell/k\). Here \(\eta_{m,k,\ell}<\ell/k\) because \(x\mapsto-\log(1-x)\) is strictly convex. See Anari–Jain–Koehler–Pham–Vuong, *Entropic independence: optimal mixing of down-up random walks* (STOC 2022), for the general entropic-independence framework. Scoped search also found Caputo–Salez, *Entropy factorization via curvature*, JFA 291 (2026), 111498, [DOI route](https://www.sciencedirect.com/science/article/pii/S002212362600162X), which improves the contraction bound for the composed down-up walk; their result is not stated as the exact one-way uniform-slice coefficient (2). The present proof is self-contained; external priority of the exact one-way coefficient is pending.

## 3. Sharp cross-exponent wedge-volume inequality

For the normalized volume sums \(B_j(p)\) of the main proof, and \(1\le\ell<k<m\), define
\[
 \sigma_{m,k,\ell}=\frac{k}{\ell}\frac{\log(m/(m-\ell))}{\log(m/(m-k))}\in(0,1).
\]
Then for every \(p>0\),
\[
 B_k(p)^{1/(kp)}\ \le\
 B_\ell(p\sigma_{m,k,\ell})^{1/(\ell p\sigma_{m,k,\ell})}. \tag{4}
\]
The exponent multiplier on the right is optimal even for full-dimensional parallelotopes, and also for arbitrary ambient dimension at least \(m-1\).

First prove a general inequality for adjacent nonnegative weight layers \(w_k,w_{k-1}\) satisfying deletion inequality (L) of the main proof. Let \(P=w_k/Z_k\) when the upper weight sum is positive, \(Q=P^-\), and put \(c=1/\eta_{m,k,k-1}\). The Gibbs variational identity and (2) give
\[
 \log E_{U_k}w_k
 \le\frac{k}{k-1}E_Q\log w_{k-1}-cD(Q\|U_{k-1})
 \le c\log E_{U_{k-1}}w_{k-1}^{\,k/((k-1)c)}.
\]
If the upper sum vanishes the inequality is trivial. Applying the determinant deletion inequality from the main proof yields (4) for \(\ell=k-1\); iterate adjacent inequalities with the new exponent at each stage. The multipliers telescope to \(\sigma_{m,k,\ell}\), proving the claim. Equivalently a direct proof uses the iterated pointwise determinant deletion inequality and (2) for \(\ell\) retained elements.

Sharpness: let \(m-1\) vectors be orthogonal unit vectors and the last zero. Then \(B_j(q)=(m-j)/m\) for any \(q>0\), \(j\le m-1\). This gives equality in (4), and any smaller multiplier fails (since the normalized lower sum is strictly between zero and one). For independent generators in dimension \(m\), replace the zero vector by \(\epsilon e_m\) and take the limit; strict failure for a smaller multiplier persists at small positive \(\epsilon\).

Equality for \(k<m\): if rank \(<\ell\), both sides are zero; if \(\ell\le\mathrm{rank}<k\) the inequality is strict. If rank \(\ge k\), equality forces equality at every adjacent step. At the top step (2) forces the upper Gibbs distribution to be uniform on all \(k\)-sets or on the \(k\)-sets omitting one label. Equality of deletion determinants then forces pairwise orthogonality of all vectors in that support, and lower Gibbs equality forces equal lengths there by comparing \((k-1)\)-products differing by one label. If one label is omitted, every \((k-1)\)-set containing it has zero volume because lower Gibbs equality has support exactly the retained slice. Since the other \(m-1\) vectors are independent, this implies the omitted vector is zero (if nonzero, some \(k-2\) of those vectors do not span it; for \(k=2\) use the singleton directly). These two families attain equality in all adjacent steps. This classifies equality in (4). In the endpoint \(k=m\), the optimal nonnegative exponent multiplier is zero; the bound by the lower geometric mean follows by iterating the pointwise determinant deletion inequality, or by averaging its logarithm over subsets, with zeros treated separately. Orthogonal vectors of arbitrary positive lengths attain that geometric-mean equality.

A stability identity for the same-exponent adjacent theorem: if \(P=w_k/Z_k,\ Q=P^-\) and \(R=w_{k-1}/Z_{k-1}\) with \(w_j=V^p\), define
\[
 \Delta={k\over k-1}\log B_{k-1}(p)-\log B_k(p).
\]
For \(B_k>0\), exactly
\[
 \Delta = \frac{k}{k-1}D(Q\|R)
 +\left[D(P\|U_k)-\frac{k}{k-1}D(Q\|U_{k-1})\right]
 + E_P\left[\frac1{k-1}\sum_{T\subset S,\ |T|=k-1}\log w_{k-1}(T)-\log w_k(S)\right].
\]
All three terms are nonnegative. By (2) the middle is at least \((1-\sigma_{m,k,k-1})D(P\|U_k)\) when \(k<m\). For positive-volume \(S\), write \(C_S\) for the correlation matrix of \(G_S^{-1}\). The final bracket equals \(-p\log\det C_S/(2(k-1))\), and since \(\operatorname{tr}C_S=k\), elementary integration of \(-\log t+t-1\ge(t-1)^2/(2\max(1,t))\) shows it is at least \(p\|C_S-I\|_F^2/(4k(k-1))\). This is an explicit simultaneous distributional and geometric stability estimate.

## 4. Exact equality in Newton for \(0<p\le2\)

We use the Lorentzian polynomial \(F\) from Section 4 of the main proof and \(\alpha=p/2\). For \(1\le j<m\),
\[
 B_j(p)^2=B_{j-1}(p)B_{j+1}(p)
\]
holds iff rank \(<j\) (both sides zero) or all \(m\) vectors are nonzero, pairwise orthogonal and equal-length. Rank exactly \(j\) gives strict inequality.

Here is the kernel-propagation detail needed for the nondegenerate case; it is not justified by naively summing two-by-two Hessians. If \(g\) is a Lorentzian cubic, put \(H_i=\nabla^2\partial_i g,\ H=\sum_i u_i H_i\) for \(u\ge0\), and assume \(u^tH_i u>0\) whenever \(u_i>0\) and \(H_i\ne0\). If \(Hz=0\), then \(H_i z=0\) for every \(i\) with \(u_i>0\). Indeed symmetry of the cubic tensor gives \(H_i u=He_i\), hence \(z^tH_i u=0\). For each nonzero \(H_i\), it has at most one positive eigenvalue and \(u\) is a positive vector for its quadratic form; on the \(H_i\)-orthogonal complement of \(u\), the form is negative semidefinite and equality implies membership in its kernel (block diagonalize by this orthogonal decomposition). Thus \(z^tH_i z\le0\), while their \(u_i\)-weighted sum is zero. Every positively weighted term is zero and hence \(H_i z=0\).

Now suppose rank \(\ge j+1\), and set \(u=(0,1,\ldots,1)\), \(e_0=(1,0,\ldots,0)\), \(f=\partial_{x_0}^{m-j-1}F\), \(H=\nabla^2 D_u^{j-1} f\). Directional derivatives with nonnegative direction are Lorentzian by the standard substitution and derivative closure (Brändén–Huh Theorem 2.10 and definition), hence \(H\) has at most one positive eigenvalue. The restriction to \(\operatorname{span}(e_0,u)\) has zero determinant under Newton equality, and \(e_0^tHe_0>0\). Thus \(z=t e_0+u\), \(t=-e_0^tHu/(e_0^tHe_0)\), satisfies \(Hz=0\) by the same quadratic-form observation.

Repeatedly apply the cubic lemma to unpack the \(j-1\) derivatives \(D_u\). Specifically for a set \(S\) of already unpacked ordinary indices, use the cubic \(g=D_u^{j-2-|S|}\partial_S f\) when \(|S|\le j-2\). A nonzero further ordinary derivative \(\partial_i g\) requires \(S\cup\{i\}\) to be independent and \(i\notin S\); conversely any such set extends to an independent \((j+1)\)-set since rank \(\ge j+1\). The corresponding positive top ordinary monomial of \(f\) supplies a positive coefficient of \(\partial_i g\) with only ordinary variables, so \(u^tH_i u>0\). For dependent sets or repeats the derivative is zero. The lemma therefore propagates \(Hz=0\) all the way to \(\nabla^2\partial_S f\,z=0\) for every independent \(S\) of size \(j-1\). The case \(j=1\) has no propagation step.

For such \(S\) let \(r=m-j+1\) and take the projected residual vectors \(w_i\) as in the main proof, allowing zero \(w_i\), \(a_i=\|w_i\|^{2\alpha}\). In the Schur-complement expression for its quadratic Hessian, the ordinary component of \(z\) equals one on every unused index, so the Schur-complement quadratic form on \(a\) is zero. The proof of (K) in the main proof applies even to zero \(a_i\) by ignoring them in the tensor sum, using arbitrary unit placeholders for their normalized vectors. In particular with \(h=\dim\operatorname{span}\{w_i\}=\operatorname{rank}G-(j-1)\le r\), its \(\ell=1\) trace bound improves to
\[
 \left\|\sum_i a_i u_i u_i^t\right\|_F^2\ge (\sum_i a_i)^2/h.
\]
Since \(\sum a_i>0\), and the binomial coefficient \(c_1=\alpha>0\), equality in the Schur complement forces \(h=r\), i.e. rank \(G=m\). Now all \(r\) residuals are independent and equality in the trace Cauchy–Schwarz forces the operator \(\sum a_i u_i u_i^t\) to be scalar on their \(r\)-dimensional span. Its \(r\) scaled columns \(\sqrt{a_i}u_i\) are therefore pairwise orthogonal of equal length (their square column matrix times its transpose is scalar identity, hence also the reverse product). Consequently all \(a_i\) are equal and the residual Gram is \(L_S^2 I_r\). The first Hessian row gives \(t=-a_i=-L_S^{2\alpha}\); since the vector \(z\) is shared, \(L_S\) is independent of \(S\). By the block inverse formula \((G^{-1})_{[m]\setminus S,[m]\setminus S}=L_S^{-2}I_r\). Every pair of indices lies in at least one such complement of size \(r\ge2\). Thus \(G^{-1}=L^{-2}I_m\) and \(G=L^2I_m\). Conversely this yields equality throughout Newton. The rank-degenerate cases follow from which \(B_h\) are zero.

In particular for nontrivial majorization comparisons in MO 499360 Q2 the sharp cube constant is attained **only** by cubes: the discrete tail-weight proof is a positive sum of strict Newton gaps at one or more ranks unless the dimension multisets agree (in which case the ratio is identically one). This also classifies equality in Q1.

## 5. The Lorentzian range is optimal; ordinary Newton fails for all \(p>6\)

The universal Lorentzian conclusion of the main proof fails for every \(\alpha=p/2>1\). Take three unit vectors in the plane at angles \(-\theta,0,\theta\). In the Schur-complement criterion (K), \(D_{12}=D_{23}=\sin^{2\alpha}\theta\) and \(D_{13}=\sin^{2\alpha}(2\theta)\). For \(z=(1,-2,1)\) we have \(z^tJz=0\) but
\[
 z^tDz=2[\sin^{2\alpha}(2\theta)-4\sin^{2\alpha}\theta]>0
\]
whenever \(0<\theta<\pi/2\) is small enough that \(\cos\theta>2^{1/\alpha-1}\). Thus the Hessian has at least two positive eigenvalues. Perturbing the Gram by a sufficiently small positive multiple of \(I\) preserves the strict violation and gives an independent family. The range \(0<p\le2\) is therefore exact for the multivariate assertion, though failure of the multivariate criterion alone does NOT disprove ordinary Newton.

For ordinary Newton, a distinct explicit simplex construction gives failure for every \(\alpha>3\), i.e. \(p>6\). Let \(m\ge4\) be even, choose an orthogonal unit vector \(e_0\) to an \((m-2)\)-dimensional space, and \(m-1\) centered regular simplex vectors \(u_i\) in that space, with Gram \(I-J/(m-1)\). Let
\[
 v_i=e_0+\epsilon u_i\quad(1\le i<m),\qquad v_m=\sqrt{m-1}\,e_0 .
\]
For \(1\le k<m\), an all-outer \(k\)-set has determinant \(\epsilon^{2(k-1)}[k+\epsilon^2(1-k/(m-1))]\) by the eigenvalues of its scalar-plus-rank-one Gram. A \(k\)-set containing the center has determinant \((m-k)\epsilon^{2(k-1)}\) by projecting away \(e_0\). Averaging the two types,
\[
 \epsilon^{-2\alpha(k-1)}B_k(p)
 =\frac{m-k}{m}\left[k+\epsilon^2(1-k/(m-1))\right]^\alpha+\frac{k}{m}(m-k)^\alpha. \tag{5}
\]
As \(\epsilon\downarrow0\) this tends to \(m^\alpha h(k/m)\), where \(h(x)=(1-x)x^\alpha+x(1-x)^\alpha\). The function is symmetric about \(1/2\), and \(h''(1/2)=2\alpha(\alpha-3)2^{1-\alpha}>0\). For any \(\alpha>3\), choose even \(m\) sufficiently large that \(h(1/2\pm1/m)>h(1/2)\). At \(k=m/2\) the normalized limiting sequence therefore strictly reverses Newton. The geometric prefactors in (5) cancel in the comparison, so the strict reversal persists at all sufficiently small \(\epsilon>0\). The vectors have rank \(m-1\), and \(k+1\le m-1\). A further sufficiently small positive-definite perturbation of their Gram gives the same strict violation for independent \(m\)-vectors, hence even within full parallelotopes.

For a concrete exact example at \(p=8\), set \(m=4,\epsilon=1,\alpha=4\). Formula (5) gives \(B_1=703/27,\ B_2=3697/162,\ B_3=21\). Thus \(B_1B_3-B_2^2=681827/26244>0\). This is an analytic example, not reliant on floating-point searches. The general counterexample interval is \(p>6\); whether universal ordinary Newton holds for \(2<p\le6\) is left open. None of these counterexamples affects the full Maclaurin result, which uses entropy rather than Newton.

## 6. Consequence for uniform down-up chains

From (2), complementing sets converts the uniform up channel from \(\ell\)-sets to \(k\)-sets into a down channel from \((m-\ell)\)-sets to \((m-k)\)-sets. For \(0<\ell<k<m\) its exact KL coefficient is \(\log(m/k)/\log(m/\ell)\). Composing both exact one-way bounds gives the explicit upper bound
\[
 \eta_{\rm down-up}\le
 \frac{\log(m/(m-\ell))}{\log(m/(m-k))}
 \frac{\log(m/k)}{\log(m/\ell)}
\]
for the uniform reference. This composition bound is not asserted sharp; the one-way extremizers are not generally compatible. It is separate from the main mathematical conjecture.

All statements above are analytic. The exploratory numerical optimization at high exponents was used only to inspire the exact simplex construction; the proofs do not depend on it. Next obligations: independent review (especially the support optimization in Section 1 and kernel propagation in Section 4), priority, and ordinary Newton for intermediate exponents.
