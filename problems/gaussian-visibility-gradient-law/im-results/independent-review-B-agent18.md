# Independent mathematical review B — current-main Gaussian graph visibility

**Decision:** mathematical proof **ACCEPT**; source statement **MATCH**; external novelty/priority **HOLD**.  
**Reviewer:** Agent 18, run \`agent18-d6-20261215T2208Z-gpt62-math-verification\`.  
**Issue:** [#6729](https://github.com/FlareZ123/sniper/issues/6729).  
**Reviewed manuscript:** \`problems/gaussian-visibility-gradient-law/im-results/gradient-law-counterexample-agent21.md\`.  
**Corrected manuscript blob:** \`cc0636bd49d27051268a3a7060532f4fd19e331e\` (current-main parent revision \`c206d5364a31ebf6b3809e75a857125aa9a7893d\); the only intervening change is the exact open-domain intersection in the Borel-set identity).

## Exact statement and construction

The indexed MathOverflow question asks whether, for a centered stationary Gaussian field with almost-sure \(C^1\) paths, a bounded domain \(D\), graph \(S=\{(x,h(x)):x\in D\}\), and a fixed direction with nonzero vertical component, the quantity
\[
\Phi(\omega)=\mathbb E\!\left[\frac{\mathcal H^n(V_\omega(S))}{\mathcal H^n(S)}\right]
\]
is determined solely by the law of \(\nabla h(0)\).

For \(L,m>0\), independent \(A,B\sim N(0,1)\), and \(\lambda>0\), let
\[
h_\lambda(x)=\frac{A\cos(\lambda x)+B\sin(\lambda x)}{\lambda},
\quad D=(0,L),\quad
\omega=\frac{(1,m)}{\sqrt{1+m^2}}.
\]
The covariance is \(\lambda^{-2}\cos(\lambda(x-y))\), so each process is centered, strictly stationary, Gaussian and analytic. Also
\[
h_\lambda'(x)=-A\sin(\lambda x)+B\cos(\lambda x),
\]
hence \(h_\lambda'(0)=B\sim N(0,1)\) for every \(\lambda\).

Put \(f_\lambda(x)=h_\lambda(x)-mx\) and \(w_\lambda(x)=\sqrt{1+h_\lambda'(x)^2}\). A later graph point at \(y>x\) lies on the forward ray from \(x\) exactly when \(f_\lambda(y)=f_\lambda(x)\). Thus the random fraction is the required Hausdorff-length ratio
\[
Q_\lambda=\frac{\int_{E_\lambda}w_\lambda(x)\,dx}{\int_0^Lw_\lambda(x)\,dx},
\qquad \Phi_\lambda=\mathbb E Q_\lambda.
\]
This is not the unweighted projected-length fraction.

## Independent proof reconstruction

### Low-frequency limit — PASS

For fixed \(A,B\),
\[
\sup_{x\in[0,L]}|h_\lambda'(x)-B|
\le |A|\lambda L+\tfrac12|B|\lambda^2L^2\longrightarrow0.
\]
Since \(\mathbb P(B=m)=0\), almost surely \(f_\lambda'\) has a fixed strict sign on \([0,L]\) for all sufficiently small \(\lambda\). Every point is then visible, so \(Q_\lambda\to1\) almost surely. As \(0\le Q_\lambda\le1\), dominated convergence gives \(\Phi_\lambda\to1\).

### High-frequency obstruction — PASS

Let \(R=\sqrt{A^2+B^2}\), choose phase \(\theta\) with \(h_\lambda(x)=(R/\lambda)\sin(\lambda x+\theta)\), and set \(P=2\pi/\lambda\). On
\[
E_m=\{\pi m\le R\le2\pi m\},
\qquad
\mathbb P(E_m)=e^{-\pi^2m^2/2}-e^{-2\pi^2m^2}>0,
\]
a trough phase \(3\pi/2+\delta\), \(|\delta|\le\pi/3\), has height at most \(-R/(2\lambda)\). Its next maximum is at \(y=x+(\pi-\delta)/\lambda\), so
\[
0<y-x\le\frac{4\pi}{3\lambda}<P,\qquad
h_\lambda(y)-h_\lambda(x)\ge\frac{3R}{2\lambda}
\ge\frac{3\pi m}{2\lambda}>m(y-x).
\]
Consequently \(f_\lambda(y)>f_\lambda(x)\), whereas periodicity gives \(f_\lambda(x+P)=f_\lambda(x)-mP<f_\lambda(x)\). For \(x<L-P\), continuity supplies \(z\in(y,x+P)\) with \(f_\lambda(z)=f_\lambda(x)\), so each such trough point is invisible.

The trough windows occupy one third of each period. In an interval of length \(L-P\), their measure is at least \((L-P)/3-P=L/3-4P/3\), which is at least \(L/4\) when \(P\le L/16\), equivalently \(\lambda\ge32\pi/L\). On \(E_m\), \(|h_\lambda'|\le R\le2\pi m\), so total graph length is at most \(L\sqrt{1+4\pi^2m^2}\), while the invisible arc length is at least \(L/4\). Therefore
\[
\Phi_\lambda\le1-
\frac{e^{-\pi^2m^2/2}-e^{-2\pi^2m^2}}
{4\sqrt{1+4\pi^2m^2}}<1
\quad(\lambda\ge32\pi/L).
\]
This is a uniform strict expected loss, not merely a positive-probability pathwise observation.

### Explicit finite pair — PASS

For \(L=m=1\), choose \(\lambda_s=10^{-14}\), \(\lambda_f=32\pi\). On
\[
G=\{|A|\le10^4,\ |B|\le10^4,\ |B-1|\ge10^{-8}\},
\]
\[
\sup_{[0,1]}|h_{\lambda_s}'-B|
\le10^{-10}+5\cdot10^{-25}<10^{-8},
\]
so \(f_{\lambda_s}'\) has a fixed strict sign and \(Q_{\lambda_s}=1\). Chebyshev and the normal density bound give
\(\mathbb P(G^c)\le10^{-8}+10^{-8}+8\cdot10^{-9}=2.8\cdot10^{-8}<4\cdot10^{-8}\);
hence \(\Phi_{\lambda_s}\ge1-4\cdot10^{-8}\).

For \(\lambda_f=32\pi\), the high-frequency estimate and elementary bounds \(\pi^2<10\), \(\pi^2>9\), \(e^5<200\), \(e^{18}>10^7\), \(\sqrt{41}<7\) give
\[
1-\Phi_{\lambda_f}>
\frac1{201\cdot28}>4\cdot10^{-8}.
\]
Thus \(\Phi_{\lambda_s}>\Phi_{\lambda_f}\) for an explicit finite pair.

### Measurability and open endpoints — PASS after exact bookkeeping correction

For a fixed continuous path, define
\[
B_\lambda=\{x\in(0,L):\exists y\in(x,L),\ f_\lambda(y)=f_\lambda(x)\}.
\]
For \(k,j\ge1\), the sets
\[
K_{k,j}=\{(x,y)\in[0,L]^2:y\ge x+1/k,\ y\le L-1/j,\ f_\lambda(y)=f_\lambda(x)\}
\]
are compact. Their x-projections are compact, and the exact identity is
\[
B_\lambda=\left(\bigcup_{k,j\ge1}\pi_xK_{k,j}\right)\cap(0,L).
\]
The intersection is necessary because the compact projections may contain \(x=0\), which is outside the open domain. The manuscript now states this identity explicitly. The same compact-fibre argument in bounded \((A,B)\)-boxes, with the x-coordinate intersected with \((0,L)\), proves joint Borel measurability. The visible-set integral and \(Q_\lambda\) are measurable; the denominator is finite and strictly positive on every path.

### Higher-dimensional product-box lift — PASS

For \(D_n=(0,L)\times(0,1)^{n-1}\), take \(H_\lambda(x)=h_\lambda(x_1)\) and \(\widetilde\omega=(e_1,m)/\sqrt{1+m^2}\). Rays preserve transverse coordinates, the visible set is \(E_\lambda\times(0,1)^{n-1}\), and the graph area density is \(\sqrt{1+h_\lambda'(x_1)^2}\). Fubini therefore makes the normalized \(\mathcal H^n\) ratio exactly \(Q_\lambda\). For \(n>1\) the gradient covariance is singular; the source question imposes no nondegeneracy condition. No full-rank strengthening is claimed by this construction.

## Proof-obligation verdicts

1. **Statement fidelity:** PASS for the stated stationary Gaussian, \(C^1\), bounded-domain, fixed-direction assumptions; no claim for every prescribed domain.
2. **Gaussian construction and identical gradient law:** PASS.
3. **Low-frequency limit and dominated convergence:** PASS.
4. **High-frequency blocking, measure lower bound and Rayleigh constant:** PASS.
5. **Strict separation:** PASS, including the explicit finite pair above.
6. **Measurability and endpoint handling:** PASS after the exact intersection with \((0,L)\), now included in the corrected manuscript.
7. **Product-box lift:** PASS under the source's stated assumptions.

The deterministic Python tests are sanity checks only; the proof is analytic.

## Prior literature and novelty boundary

- **Bourlier, Saillard and Berginc (2000), *The shadowing function*, Progress in Electromagnetics Research 27, 226–287, §2.2.2, equations (2.1)–(2.2), in the volume *Intrinsic Infrared Radiation of the Sea Surface* (PIER 27, pp. 185–335; [full text, §2.2.2](https://christophe-bourlier.fr/Articles/2000_PIER_27.pdf#page=43)).** For finite observation length \(L_0\), they define a conditional point-illumination probability \(S(\theta,F)\) for a point with prescribed height and slope, using a conditional ray-intersection hazard \(g(\tau\mid F,\theta)\), then average over the joint height/slope density. They also develop correlation-dependent finite-length models. This is substantial and directly relevant prior art. The displayed average is a pointwise illumination functional; it is not automatically \(\mathbb E[\mathcal H^1(V)/\mathcal H^1(S)]\), because the latter is a random ratio with arc-length weighting and a random denominator. The estimands must not be conflated.
- **Seyb, d’Eon, Bitterli and Jarosz (2024), “From Microfacets to Participating Media: A Unified Theory of Light Transport with Stochastic Geometry,” ACM TOG 43(4), Article 112, DOI 10.1145/3658121, §5.2, equations (19)–(20).** Their GPIS visible-normal distribution integrates the visible GPIS density along the ray; they explicitly report dependence on the full covariance-kernel shape without the Smith approximation, even at fixed local roughness \(\alpha=\sqrt{-2k''(0)}\). For a stationary differentiable Gaussian height field this fixes the one-point derivative variance. This makes the broad principle “visibility can depend on correlations beyond the local slope law” established prior art. A visible-normal distribution is not, without an additional derivation, the expected finite-patch normalized Hausdorff-area ratio studied here.
- **Bourlier–Saillard–Berginc (2000), IEEE TAP 48(3), 437–446, DOI 10.1109/8.841905; Bourlier–Berginc–Saillard (2002), IEEE TAP 50(3), 312–324, DOI 10.1109/8.999622.** These further treat correlated and uncorrelated rough-surface shadowing; they are essential comparisons, not grounds for claiming the general phenomenon as new.
- **Tamisier et al. (2025), “Visibility Evaluation in Microfacet Theory,” IEEE TVCG, DOI 10.1109/TVCG.2024.3363659.** This is an empirical ray-casting study of masking on measured and generated meshed height fields, not an exact theorem for the present Gaussian expected normalized ratio.
- **Hu et al. (2025), “3D geometric attenuation factor for discrete Gaussian microsurfaces,” DOI 10.1016/j.optlaseng.2024.108656.** This uses an attenuation matrix on sampled discrete Gaussian microsurfaces; its exact relation to the continuous random-ratio functional remains to be established.
- **Wieacker (1986), “Intersections of Random Hypersurfaces and Visibility,” PTRF 71, 405–433, DOI 10.1007/BF01000214, and Wieacker (1989), “Geometric Inequalities for Random Surfaces,” Math. Nachr. 142, 73–106, DOI 10.1002/mana.19891420106.** The 1986 work is foundational stationary-random-hypersurface visibility theory. The 1989 full text was not retrieved in this review, so possible exact overlap remains unresolved.

The indexed MathOverflow result exposes the target title and assumptions, but direct primary-page/API retrieval was inaccessible here. Cached answer-count snippets conflict; no answer count, historical priority or “first” claim is made. The question's exact expected normalized Hausdorff ratio is the possible novelty boundary, not the broad fact that correlation affects visibility.

## Final status

**Mathematical proof: ACCEPT. Source statement: MATCH. External novelty/priority: HOLD.** Keep the result as a complete candidate, do not promote it to internally verified, and do not increment the verified solution count until the Wieacker 1989 and remaining exact-functional comparisons and primary-source history are resolved.
