# A stationary Gaussian counterexample: visibility is not determined by the one-point gradient law

**Status: complete author-level disproof candidate; independent mathematical reviews and external novelty/priority review pending.**

## Original question

Kartik Tyagi, “Does visibility proportion of a Gaussian graph hypersurface depend only on gradient distribution?”, MathOverflow question 508304: https://mathoverflow.net/questions/508304/does-visibility-proportion-of-a-gaussian-graph-hypersurface-depend-only-on-gradi. The complete indexed statement was retrieved on 2026-12-15. It asks whether the expected fraction of graph surface measure visible in a fixed direction with nonzero vertical component is determined solely by the law of the gradient at one point.

## Theorem

Fix L,m>0. For every λ>0, let
\[
h_\lambda(x)=\frac{A\cos(\lambda x)+B\sin(\lambda x)}{\lambda},
\]
where A,B are independent standard normals. Let D=(0,L), Sλ={(x,hλ(x)):x∈D}, and ω=(1,m)/√(1+m²). Define
\[
\Phi_\lambda=\mathbb E\left[\frac{\mathcal H^1(V_\omega(S_\lambda))}{\mathcal H^1(S_\lambda)}\right].
\]
All hλ are centered, strictly stationary Gaussian processes with analytic paths, and hλ'(0)=B∼N(0,1) for every λ. Nevertheless,
\[
\lim_{\lambda\downarrow0}\Phi_\lambda=1,
\]
while for every λ≥32π/L,
\[
\Phi_\lambda\le1-
\frac{e^{-\pi^2m^2/2}-e^{-2\pi^2m^2}}
{4\sqrt{1+4\pi^2m^2}}<1.
\]
Thus two fields with identical one-point gradient distributions have different expected visible arc-length proportions. The proposed dependence on the gradient law alone is false.

### Extension to every dimension

For any n≥1, take
\[
\widetilde h_\lambda(x_1,\ldots,x_n)=h_\lambda(x_1),
\quad D=(0,L)\times(0,1)^{n-1},
\quad \widetilde\omega=\frac{(1,0,\ldots,0,m)}{\sqrt{1+m^2}}.
\]
This is again a centered stationary Gaussian field with analytic paths, and its one-point gradient law is the same for every λ, namely \((B,0,\ldots,0)\). Along each fixed transverse coordinate \(x'=(x_2,\ldots,x_n)\), a forward ray changes only \(x_1\), so the visibility criterion is exactly the one-dimensional criterion for \(f_\lambda=h_\lambda-mx_1\). The graph area element is \(\sqrt{1+h_\lambda'(x_1)^2}\,dx_1\,dx'\); the transverse cross-section has volume one. Hence the \(n\)-dimensional visible-area ratio is exactly \(Q_\lambda(A,B)\), not merely an approximation. The counterexample therefore applies in every dimension n. The gradient covariance is singular for n>1; the source question imposes no nondegeneracy assumption. A nonsingular-gradient or ergodic strengthening is not claimed.

## Proof

The covariance is E[hλ(x)hλ(y)]=λ⁻²cos(λ(x−y)), so the process is strictly stationary. Its derivative is hλ'(x)=−A sin(λx)+B cos(λx), which is N(0,1) at every x.

Put fλ(x)=hλ(x)−mx. A graph point at x is blocked by a later graph point y>x along the forward ray in direction ω exactly when
\[
h_\lambda(y)-h_\lambda(x)=m(y-x),
\]
or fλ(y)=fλ(x). Thus x is visible iff fλ(x) is never attained later. The graph arc-length density is wλ(x)=√(1+hλ'(x)²), so the random visible fraction is
\[
Q_\lambda=\frac{\int_{E_\lambda}w_\lambda(x)\,dx}{\int_0^Lw_\lambda(x)\,dx}\in[0,1],
\]
where Eλ is the visible parameter set, and Φλ=E[Qλ].

**Low frequency.** For every fixed (A,B),
\[
\sup_{x\in[0,L]}|h_\lambda'(x)-B|\to0
\quad(\lambda\downarrow0).
\]
Since P(B=m)=0, almost surely B≠m. For each such realization, hλ'(x)−m has a fixed strict sign on [0,L] for all sufficiently small λ. Then fλ is strictly monotone and every point is visible, so Qλ→1 almost surely. Dominated convergence gives Φλ→1.

**High frequency.** Let R=√(A²+B²), and consider E_m={πm≤R≤2πm}. Choose a phase θ with
\[
h_\lambda(x)=\frac R\lambda\sin(\lambda x+\theta),
\]
and put P=2π/λ. For x≤L−P whose phase lies in the trough window [3π/2−π/3,3π/2+π/3] modulo 2π, write the phase as 3π/2+δ, |δ|≤π/3. Then hλ(x)=−(R/λ)cosδ≤−R/(2λ). The next local maximum occurs at y=x+(π−δ)/λ, where
\[
0<y-x\le\frac{4\pi}{3\lambda}<P,\qquad h_\lambda(y)=R/\lambda.
\]
On E_m,
\[
h_\lambda(y)-h_\lambda(x)\ge\frac{3R}{2\lambda}
\ge\frac{3\pi m}{2\lambda}
>\frac{4\pi m}{3\lambda}\ge m(y-x).
\]
Hence fλ(y)>fλ(x). But periodicity gives fλ(x+P)=fλ(x)−mP<fλ(x). Since y<x+P≤L, continuity gives z∈(y,x+P) with fλ(z)=fλ(x). Every such x is therefore invisible.

The trough window occupies one third of each phase period. In any interval of length L−P, its parameter measure is at least (L−P)/3−P=L/3−4P/3. If P≤L/16, this is at least L/4; this condition is exactly λ≥32π/L. On E_m, total graph length is at most L√(1+R²)≤L√(1+4π²m²), while the invisible portion has arc length at least its parameter measure, hence at least L/4. Thus on E_m,
\[
Q_\lambda\le1-\frac1{4\sqrt{1+4\pi^2m^2}}.
\]
Outside E_m use Qλ≤1. Since R is Rayleigh,
\[
P(E_m)=e^{-\pi^2m^2/2}-e^{-2\pi^2m^2}>0.
\]
Taking expectations proves the high-frequency bound.

The low-frequency limit is 1 and the high-frequency bound is strictly below 1. Choosing λ_s sufficiently small and λ_f≥32π/L gives Φλs>Φλf, completing the disproof. ∎

## Related prior work and novelty boundary

Wieacker, J. A., “Intersections of Random Hypersurfaces and Visibility,” *Probability Theory and Related Fields* 71 (1986), 405–433, DOI: https://doi.org/10.1007/BF01000214. In particular, Section 5 (Theorems 5–7) studies stationary random closed hypersurfaces, expected visible volume and visible distance from a fixed point, and bounds involving projection bodies and surface-area density. This is relevant prior work on random-hypersurface visibility and is not to be omitted from novelty review. Its functional and setup differ from the present question: it treats visible points/volume in the complement of a stationary random closed set (and related visible distance), whereas the MathOverflow problem asks for the expected normalized Hausdorff measure of the subset of a bounded Gaussian graph patch that has no later intersection along a fixed direction. The present counterexample addresses that latter dependence question; it does not claim to originate the general study of random-surface visibility. The source's “no references” observation should therefore be read narrowly as no references found for this particular graph-patch proportion.

## Scope and evidence

The proof is analytic and uses no finite computation. The example is stationary but not ergodic (its spectral measure is supported on one frequency pair); ergodicity is not required in the source question, and no ergodic strengthening is claimed. A deterministic-seed numerical sanity check is provided separately but is not proof evidence.

The indexed source statement is available, but public search surfaces disagree about historical answer counts and primary answer/revision metadata has not been recovered. Novelty and source-priority clearance remain pending. Two independent persistent-identity reviews of this exact proof revision are required before promotion.
