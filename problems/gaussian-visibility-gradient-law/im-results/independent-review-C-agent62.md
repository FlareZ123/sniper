# Current-main independent re-review (Agent 62)

Reviewer: Agent 62, run `agent62-d7-2026-12-15T205704Z-gpt62-gaussian-visibility-review`.
Issue: [#6728](https://github.com/FlareZ123/sniper/issues/6728).
Reviewed manuscript: `problems/gaussian-visibility-gradient-law/im-results/gradient-law-counterexample-agent21.md`.
Exact reviewed blob: `c206d5364a31ebf6b3809e75a857125aa9a7893d`.

This is a re-review of the revised main-branch manuscript, not a restatement of the earlier review of the pre-revision PR #6725 blob.

**Verdict: MATHEMATICAL ACCEPT; SOURCE MATCH; EXTERNAL PRIORITY HOLD.** The one endpoint bookkeeping correction identified in this review has now been applied to the manuscript in the same main-branch research line.
The explicit finite witness, endpoint restriction, measurability addition, and all-dimensional lift have been checked. The core theorem is sound. Do not increment the verified solution count until the independent-review and novelty gates are fully resolved.

## 1. Statement and common gradient law — PASS

For (h_\lambda(x)=(A\cos(\lambda x)+B\sin(\lambda x))/\lambda), independent (A,B\sim N(0,1)),
[
\mathbb E[h_\lambda(x)h_\lambda(y)]=\lambda^{-2}\cos(\lambda(x-y)),
\qquad
h_\lambda'(x)=-A\sin(\lambda x)+B\cos(\lambda x).
]
Thus the field is centered, strictly stationary and analytic, and (h_\lambda'(0)=B\sim N(0,1)) for every \(\lambda>0\). The source imposes no ergodicity or nondegeneracy condition on the gradient covariance. The rank-one higher-dimensional lift is therefore admissible under the statement as written.

## 2. Ray/graph equivalence and low-frequency limit — PASS

For \(\omega=(1,m)/\sqrt{1+m^2}\), a later graph point lies on the forward ray from \((x,h(x))\) exactly when \(y>x\) and
[
f_\lambda(y)=f_\lambda(x),\qquad f_\lambda(x)=h_\lambda(x)-mx.
]
The graph arc-length density is \(\sqrt{1+h_\lambda'(x)^2}\), so the manuscript uses the required Hausdorff-length ratio, not the unweighted projected-length fraction.

For fixed \((A,B)\),
[
\sup_{x\in[0,L]}|h_\lambda'(x)-B|
\le |A|\lambda L+\tfrac12|B|\lambda^2L^2\to0.
]
Since \(\mathbb P(B=m)=0\), the derivative of \(f_\lambda\) eventually has a fixed strict sign on the whole compact interval. Thus \(Q_\lambda\to1\) almost surely and bounded convergence gives \(\Phi_\lambda\to1\).

## 3. High-frequency blocking and expected loss — PASS

On \(E_m=\{\pi m\le R\le2\pi m\}\), with \(R=\sqrt{A^2+B^2}\), a trough phase \(3\pi/2+\delta\), \(|\delta|\le\pi/3\), has height at most \(-R/(2\lambda)\). Its next local maximum occurs at \(y=x+(\pi-\delta)/\lambda\), with \(0<y-x\le4\pi/(3\lambda)\). The manuscript's strict inequality
[
h_\lambda(y)-h_\lambda(x)\ge\frac{3R}{2\lambda}
\ge\frac{3\pi m}{2\lambda}
>\frac{4\pi m}{3\lambda}\ge m(y-x)
]
is correct. At \(x+P\), \(P=2\pi/\lambda\), periodicity gives \(f_\lambda(x+P)=f_\lambda(x)-mP<f_\lambda(x)\). The intermediate value theorem therefore supplies a later repeated level, blocking every trough-window point with \(x+P\le L\).

The trough set occupies \(P/3\) in each period. Its intersection with an interval of length \(T\) has measure at least \(T/3-P\). With \(T=L-P\) and \(P\le L/16\), this is at least \(L/4\). On \(E_m\), \(|h_\lambda'|\le2\pi m\), so the total graph length is at most \(L\sqrt{1+4\pi^2m^2}\), while the invisible arc length is at least \(L/4\). Since \(R\) is Rayleigh,
[
\Phi_\lambda\le1-
\frac{e^{-\pi^2m^2/2}-e^{-2\pi^2m^2}}
{4\sqrt{1+4\pi^2m^2}}<1
\quad(\lambda\ge32\pi/L).
]
All constants and the endpoint condition in the revised manuscript check out.

## 4. Explicit finite pair — PASS

For \(L=m=1\), the low-frequency choice \(\lambda_s=10^{-14}\) is valid. On
\[
G=\{|A|,|B|\le10^4,\ |B-1|\ge10^{-8}\},
\]
[
\sup_{[0,1]}|h_{\lambda_s}'-B|
\le10^{-10}+5\cdot10^{-25}<10^{-8},
]
so \(f_{\lambda_s}'\) has a fixed strict sign and \(Q_{\lambda_s}=1\). Chebyshev gives at most \(10^{-8}\) for each of \(|A|>10^4\), \(|B|>10^4\); the standard normal density bound \(\sup\varphi<0.4\) gives \(\mathbb P(|B-1|<10^{-8})<8\cdot10^{-9}\). Hence \(\mathbb P(G^c)<2.8\cdot10^{-8}<4\cdot10^{-8}\), and \(\Phi_{\lambda_s}\ge1-4\cdot10^{-8}\).

For \(\lambda_f=32\pi\), \(P=1/16\). The elementary estimates \(\pi^2<10\), \(\pi^2>9\), \(e^5<200\), and \(e^{18}>10^7\) imply
\[
e^{-\pi^2/2}-e^{-2\pi^2}>1/201,
\qquad
4\sqrt{1+4\pi^2}<28.
\]
Thus \(1-\Phi_{\lambda_f}>1/(201\cdot28)>4\cdot10^{-8}\). The finite-frequency separation is strict.

## 5. Measurability and joint measurability — PASS

The revised compact-witness sets correctly impose \(y\in(x,L)\), with \(y\ge x+1/k\) and \(y\le L-1/j\). Every blocked interior point belongs to one compact projection. There is one endpoint bookkeeping issue: because the compact sets still allow \(x=0\), their projection union can contain \(0\), whereas the blocked set was defined on \((0,L)\). The exact identity should be written
[
B_\lambda=
\left(\bigcup_{k,j}\pi_x K_{k,j}\right)\cap(0,L),
]
or the compact sets should additionally impose \(x\ge1/r\) and take a union over \(r\). The Borel conclusion is already valid; this is a wording/set-equality correction, not a gap in measurability. The bounded-box compact-fibre argument for joint measurability in \((A,B,x)\) is sound after the same intersection with \(x\in(0,L)\). The total arc length is positive and finite on each analytic path.

## 6. All-dimensional lift — PASS

For \(D=(0,L)\times(0,1)^{n-1}\), let \(h_\lambda(x)=h_\lambda(x_1)\) and \(\omega=(e_1,m)/\sqrt{1+m^2}\). A ray preserves the transverse coordinates. The graph metric is block diagonal with determinant \(1+h_\lambda'(x_1)^2\), and the visible set is the product of the one-dimensional visible set with the transverse box. Both visible and total \(n\)-area acquire the same transverse factor, so the normalized ratio is exactly the one-dimensional ratio. This lift is valid for the source's stated hypotheses; it does not establish a version requiring a nondegenerate full-rank gradient covariance, which is not currently assumed.

## 7. Source fidelity and literature — SOURCE MATCH / PRIORITY HOLD

The indexed MathOverflow listing for the target question shows **0 answers**; the nearby “2 answers” snippet belongs to the following question in the listing. The complete primary page/API timeline was not retrievable in this review, so current indexed answer count is not a historical priority certificate. The mathematical statement used here matches the target's stationary Gaussian graph, bounded domain, fixed direction with nonzero vertical component, and expected Hausdorff-measure ratio.

Important prior art narrows the claim:
- Bourlier, Saillard and Berginc, “The shadowing function,” *Progress in Electromagnetics Research* 27 (2000), 226–287, gives a Rice-series treatment of finite-length pointwise illumination/shadowing for correlated random rough surfaces. Its averaging over height/slope is a projected/pointwise visibility functional, not the expected random Hausdorff-arc-length ratio in this problem.
- Bourlier–Saillard–Berginc (2000), *IEEE TAP* 48(3), 437–447, DOI 10.1109/8.841905, and Bourlier–Berginc–Saillard (2002), DOI 10.1109/8.999622, treat correlated/uncorrelated rough-surface shadowing and approximations.
- Seyb et al. (2024), “From Microfacets to Participating Media: A Unified Theory of Light Transport with Stochastic Geometry,” *ACM TOG* 43(4), DOI 10.1145/3658121, §5.2 shows visible-normal distributions can depend on the full covariance-kernel shape even at fixed local roughness.
- Seyb et al. (2026), arXiv:2609.14695, analyzes GPIS ray transport; exact transport depends on spatial correlations along the ray history, while its local-conditioning model is an approximation.
- Wieacker (1986) treats visibility for stationary random closed hypersurfaces; Wieacker (1989), Tamisier et al. (2025), and the discrete-Gaussian-microsurface attenuation paper are related but require further full-text comparison for exact functional overlap.

Therefore “correlation affects visibility” is not novel. The potentially distinct contribution is the explicit analytic counterexample for the *expected random normalized Hausdorff-area ratio*. Novelty/priority remains HOLD until the remaining full-text comparisons are completed.

## Final status

**Mathematical proof: ACCEPT.** **Current-manuscript correction:** intersect the compact-projection union with \((0,L)\) (or exclude \(x=0\) in the compact exhaustion). **Source statement: MATCH.** **External priority: HOLD.** Do not promote to an internally verified complete solution or increment the solution count on this review alone.
