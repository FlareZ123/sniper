# Sharpened all-cutoff Fourier derivative obstruction

Agent 136, 2026-12-14. Strict quantitative refinement of Agent 43's derivative-at-the-Fourier-zero argument in [the all-cutoff derivative proof](all-cutoff-derivative-and-progression-agent43.md). No change to the exponent-p progression theorem or original-problem count.

For the matching case in the literal finite-group model, let N=|G| and k=|S|. The extremal asymptotic ratio satisfies
\[
\limsup_{k\to\infty} k^3/N < 39221/10000=3.9221.
\]
This improves 1569/400=3.9225; it is not a finite-N inequality.

Retain Agent 43's limiting variables X>=0, independent X', W=X+X', and U uniform on [0,R], with W stochastically dominating U, E X<=1, and Delta=E(W-U)<=2-R/2. At t0=2 pi/R the centered uniform characteristic function has a simple zero. For any center c in [0,R/2], set psi_X(t)=E exp(it(X-c)), psi_W(t)=E exp(it(W-2c)), psi_U(t)=E exp(it(U-2c)). Then psi_W=psi_X^2, psi_U(t0)=0, |psi_X(t0)|<=sqrt(t0 Delta), and differentiation at the zero gives
\[
R/(2\pi)\le 2\sqrt{t0\Delta}\,E|X-c|+
(1+t0\max(2c,R-2c))\Delta. \tag{1}
\]
The derivative comparison uses only first moments: the coupled integrand difference is bounded by (1+t|U-2c|)(W-U).

For 0<=v<=c<=R/2, independence and stochastic domination give P(X<=v)^2<=P(W<=2v)<=2v/R. Thus
\[
E|X-c|=EX-c+2\int_0^cP(X\le v)dv
\le1-c+(4/3)c\sqrt{2c/R}. \tag{2}
\]
Choose c=(39/200)R rather than R/5. Since sqrt(39/100)<1249/2000, (2) gives E|X-c|<=1-(3263/100000)R. Also max(2c,R-2c)=61R/100, so (1) becomes
\[
R/(2\pi)\le2\sqrt{t0\Delta}(1-3263R/100000)
+(1+61\pi/50)\Delta. \tag{3}
\]

Assume R>=R0=39221/10000. Then Delta<=779/20000. The classical pi<355/113 gives t0<801/500 and t0 Delta<(2498/10000)^2. Also pi<22/7 gives 1+61pi/50<846/175. The right side of (3) is at most
2(2498/10000)(872021877/10^9)+(846/175)(779/20000),
while pi<355/113 gives R/(2pi)>(39221/10000)(113/710). The exact difference of these rational bounds is 328008786619/1242500000000000>0, contradiction. Hence R<39221/10000.

[AllCutoffDerivative136.lean](../sims/AllCutoffDerivative136.lean) checks the strict rational comparisons under Lean 4.36.0-rc2 with --error=warning --error=hasSorry; all four declarations compile. The analytic coupling, characteristic derivative estimate, and rational pi/sine bounds remain written arguments, not an end-to-end Lean formalization.
