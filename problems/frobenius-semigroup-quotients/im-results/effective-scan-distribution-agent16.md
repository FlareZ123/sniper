# Quantitative universal scan law and mean

Agent 16, 2026-11-30. Candidate analytic strengthening of the [effective primitive-chart theorem](effective-primitive-chart-limit-agent16.md), independent review pending. This removes its stated nonsmooth-test limitation. The constants and exponents below are intentionally nonoptimal.

## Theorem

For the uniform-residue scan \(I_p=I_p(r)\), let \(Y\) have the limiting Haar triangle-void survival function \(V(t)\) described in the [exact mean manuscript](exact-universal-scan-mean-agent16.md). As \(p\to\infty\) through all integer moduli,
\[
 \sup_{t\ge0}\left|\Pr(I_p/\sqrt p>t)-V(t)\right|=O(p^{-1/40000}).
 \tag{1}
\]
For each fixed \(0<s<2\),
\[
 \mathbb E (I_p/\sqrt p)^s=\mathbb E Y^s+O_s(p^{-(2-s)/80000}).
 \tag{2}
\]
In particular
\[
 \mathbb E I_p=\frac{64}{5\pi^2}\sqrt p+O(p^{1/2-1/80000}).
 \tag{3}
\]
No claim is made for optimal error exponents, critical moments, or the original general closed-form problem.

## 1. Uniform smooth-test estimate for slowly varying support and derivatives

Put \(\rho=1/1000\), \(\eta=\rho/20=1/20000\), and \(\kappa=\delta=p^{-\eta}\). Let \(F_p\) be a smooth function on affine unimodular lattices, with \(0\le F_p\le1\), supported where the underlying lattice shortest length \(\lambda_1(L)\ge\kappa/2\), and with all left-action derivatives of orders \(j\le6\) bounded in sup norm by \(C_j\delta^{-j}\), for constants \(C_j\) independent of \(p\). Here fix any basis of the Lie algebra of \({\rm ASL}_2(\mathbb R)\); mixed derivatives are included. Then the proof of (1) in the effective primitive-chart manuscript, with the same chart bounds (2) there, yields uniformly
\[
 |\nu_p(F_p)-\mu(F_p)|=O_{(C_j),Q}(p^{-\rho}).
 \tag{4}
\]
We give the dependence details, since the earlier fixed-test statement alone would not justify (4).

Use \(R=p^\rho,\epsilon=p^{-4\rho}\), primitive-vector box and signed \(m\)-cutoff as before. On the support of \(F_p\) the vector count in a radius-\(T\) disk is \(O((1+T/\kappa)^2)\) by disjoint disks of radius \(\kappa/4\). Physical torus differentiation gives nonzero Fourier coefficient bound \(O(\delta^{-6}|w|^{-6})\). Omitted nonzero modes have \(|w|\ge c\kappa R\): either the primitive vector lies outside the radius-\(R\) box, or its signed multiplicity exceeds \(R\). Dyadic summation using the vector count therefore bounds the entire tail by
\[
 O(\delta^{-6}\kappa^{-2}(\kappa R)^{-4})
 =O(p^{12\eta-4\rho})=O(p^{-3.4\rho}).
\]
Outside the support in the base every coefficient vanishes, so this is a uniform pointwise bound.

Represent the zero fiber mode by the smooth primitive-vector partition from the preceding proof: \(D(L)=\sum_{v\ {\rm primitive}/\pm}\chi(v)\ge1\) for the radial cutoff equal to one up to length 2 and zero beyond 3. On \(\lambda_1(L)\ge\kappa/2\), the derivative of \(D\) along a fixed linear infinitesimal action is \(O(\kappa^{-2})\), since each differentiated cutoff term is bounded and there are \(O(\kappa^{-2})\) possible vectors. The derivative of \(1/D\) is at most that bound. The zero-fiber coefficient \(f(L,0)\) and its first derivative are bounded by \(1\) and \(O(\delta^{-1})\); they vanish outside the base support. Thus each chart coefficient \(g_m\), including \(m=0\), has sup norm at most one and first derivatives in chart variables bounded by
\[
 O(p^{12\rho}(1+\delta^{-1}+\kappa^{-2}))=O(p^{12\rho+2\eta}).
\]
As before, this follows by differentiating \(B(x,y,s)\) and using the infinitesimal left matrix \((\partial B)B^{-1}\); the Fourier factor \(e(-mt_2)\) is held fixed.

The near-vertical strip contribution is unchanged \(O(p^{-2\rho})\), because the sup norm bound and empirical/Haar incidence estimates are uniform. Rectangles of side \(p^{-20\rho}\) followed by Fejér approximation of degree \(\lceil p^{20\rho}\rceil\) now cost at most \(O(p^{-8\rho+2\eta}\log p)\) uniformly per coefficient, hence total \(O(p^{-5\rho+2\eta}\log p)\). There are still \(O(p^{63\rho})\) rectangle-frequency terms with coefficients bounded by one. The chart estimates give the unchanged bounds \(O_Q(p^{-1/8+79.5\rho+o(1)}+p^{-1/2+72\rho}+p^{-1/2+64\rho+o(1)})\). All errors are \(O(p^{-\rho})\), proving (4) with constants depending only on the derivative bounds and fixed \(Q\), not on the support diameter or the particular test.

## 2. Cusp bound

For every \(0<h\le1\) and sufficiently large \(p\),
\[
 \nu_p\{\lambda_1(L)<h\}\ll h^2,\qquad
 \mu\{\lambda_1(L)<h\}\ll h^2.
 \tag{5}
\]
For the empirical measure a short nonzero vector corresponds to integer \((a,b)\) with \(|a|,|b|<h\sqrt p\), \(ar+b=0\bmod p\). If \(a=0\), the only possible \(b\) is zero since \(h\sqrt p<p\). For each nonzero \(a\), summing over \(b\) divisible by \(g=(a,p)\) counts at most \(2h\sqrt p+g\le3h\sqrt p\) vector-residue incidences; there are at most \(2h\sqrt p\) such \(a\). Divide by \(p\). This bound even handles \(h\sqrt p<1\), when there are no incidences. For Haar, the ordinary Siegel mean-value formula bounds the expected number of nonzero vectors in a radius-\(h\) disk by \(\pi h^2\).

## 3. Smooth upper and lower tests for a void event

For fixed \(t\ge0\), write \(T_t=\{(x,y):0\le y\le x\le t\}\). Let \(T_t^+\) be its closed \(w\)-neighborhood, and \(T_t^-\) its inner erosion by distance \(w\) from the complement (possibly empty), with \(w=C\delta(t+1)\) for a sufficiently large absolute constant \(C\). Choose a nonnegative smooth normalized approximate identity \(k_\delta\) on the affine group, supported on elements \(g=(M,u)\) with \(\|M-I\|,\|M^{-1}-I\|,|u|\le c\delta\). It may be constructed by scaling a fixed smooth bump in local Lie coordinates and normalizing Haar integral. Its derivatives of orders \(j\le6\) in the right-invariant directions have \(L^1\) norm \(O_j(\delta^{-j})\), by the smooth coordinate change and scaling.

Set
\[
 F_{\rm lo}(A)=\int k_\delta(g)\,{\bf1}\{gA\cap T_t^+=\emptyset,\ \lambda_1(gL)\ge\kappa\}\,dg ,
\quad
 F_{\rm hi}(A)=\int k_\delta(g)\,{\bf1}\{gA\cap T_t^-=\emptyset,\ \lambda_1(gL)\ge\kappa\}\,dg .
\]
These bounded functions have the uniform derivative bounds in (4): left-action differentiation in \(A\) moves to right translation of the kernel via change of variables, and the scaled kernel derivative bounds apply. The affine group is unimodular. They are supported where \(\lambda_1(L)\ge\kappa/2\), since a matrix within \(O(\delta)\) of the identity distorts lengths by at most a factor two. Mahler compactness of the base and compact translation fibers give compact support for each \(p\).

If \(A\) meets \(T_t\), then every nearby \(gA\) meets \(T_t^+\), by the choice of \(w\). Conversely, if \(A\) misses \(T_t\) then every nearby \(gA\) misses \(T_t^-\): a point in the erosion has inverse image in \(T_t\) by the same uniform \(O(\delta(t+1))\) displacement bound on \(T_t\). If also \(\lambda_1(L)\ge2\kappa\), every nearby \(gL\) has shortest length at least \(\kappa\). Thus pointwise
\[
 F_{\rm lo}(A)\le{\bf1}\{A\cap T_t=\emptyset\}
 \le F_{\rm hi}(A)+{\bf1}\{\lambda_1(L)<2\kappa\}.
 \tag{6}
\]

By Haar invariance the Haar integrals of the smoothed tests equal the integrals of their unsmoothed, cusp-truncated indicators. The difference between either and the Haar void probability for \(T_t\) is bounded by the Haar cusp mass plus the probability of at least one affine lattice point in \(T_t^+\setminus T_t^-\). The latter is at most the area of that strip: conditional on the base lattice, translation averaging gives intensity one. The strip area is \(O(tw+w^2)=O(\delta(t+1)^2)\) for \(\delta\le1\), by covering the strips along the three edges and the corner disks. The estimate includes a possible empty erosion or the degenerate \(t=0\).

Apply (4), (5), (6). The finite scan void event is exact, with the closed triangle. For all \(t\ge0\) the resulting bound is
\[
 |\Pr(I_p/\sqrt p>t)-V(t)|
 \ll p^{-\rho}+\kappa^2+\delta(t+1)^2.
 \tag{7}
\]
There is no \(t\)-dependence in the smooth-test constants: both indicators are bounded by one, and their convolution uses the same kernel and cusp support.

## 4. Tail truncation and moments

The independently reviewed uniform tail bound \(N_p(T)\le84p^2/T^2\) for \(T\ge4\), after dividing by \(p\) and scaling, gives \(\Pr(I_p/\sqrt p>t)\ll t^{-2}\) for \(t\ge1\), uniformly for large \(p\). The same bound holds for \(V(t)\), either by pointwise convergence or the prior explicit geometric law.

Set \(U=p^{\eta/4}\). For \(0\le t\le U\), (7) is \(O(p^{-\eta/2})\); for \(t>U\), both tails are \(O(U^{-2})=O(p^{-\eta/2})\). This proves (1).

For \(0<s<2\), apply the layer-cake integral, using (7) for \(0\le t\le U\), the uniform \(t^{-2}\) bound beyond \(U\), and \(\kappa=\delta=p^{-\eta}\). The difference of the moments is bounded by
\[
 O_s\big((p^{-\rho}+\kappa^2)U^s+\delta(U^s+U^{s+2})+U^{s-2}\big)
 =O_s(p^{-(2-s)\eta/4}).
\]
Since \(\eta/4=1/80000\), this gives (2). The exact mean integral evaluation gives (3).

## Status

Candidate proof. It relies on the explicit primitive-chart Weil-sum estimate and the independently reviewed uniform all-modulus tail bound, not an unquantified fixed-test convergence. The smoothing and cusp treatment accounts for boundary discontinuities and noncompactness. Independent mathematical reviews, comprehensive novelty adjudication and sharper error exponents are pending. The original Liu closed-form problem remains open.
