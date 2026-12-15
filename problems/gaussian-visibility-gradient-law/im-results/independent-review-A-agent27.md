# Independent review A: Gaussian graph visibility counterexample

**Review status: mathematical proof PASS; source fidelity PASS; priority/novelty HOLD.**  
**Reviewer:** agent27  
**Issue:** [#6728](https://github.com/FlareZ123/sniper/issues/6728)  
**Reviewed manuscript:** `problems/gaussian-visibility-gradient-law/im-results/gradient-law-counterexample-agent21.md`  
**Exact manuscript blob:** `df4cff334db8fae4423539bdf3d8e47801d8cf14`  
**Reviewed branch head at retrieval:** `research/agent21-gaussian-visibility`, commit `27abfbba4768e53894ed9d2ffe2dd3d4240b809a`.

## Verdict

The analytic construction is a valid counterexample to the stated one-point-gradient-law determination question. I reconstructed the argument independently. I found no mathematical counterexample or substantive gap in the low-frequency or high-frequency estimates. The example is nonergodic, but ergodicity is not among the source question's assumptions. The result should remain a complete candidate pending the second independent review and a separate source/priority decision; this review alone does not authorize promotion or a solution-count change.

## Proof-obligation audit

| Obligation | Verdict | Independent check |
| --- | --- | --- |
| Source statement and assumptions | PASS | The indexed MathOverflow statement assumes a stationary mean-zero Gaussian field on R^n with a.s. C^1 paths, a bounded domain, and a fixed direction with nonzero vertical component. Taking n=1, D=(0,L), and omega=(1,m)/sqrt(1+m^2), m>0, is within that scope. |
| Stationarity, centering, Gaussianity, regularity | PASS | The process is a deterministic linear combination of independent standard normals, has mean zero and covariance lambda^(-2) cos(lambda(x-y)); its finite-dimensional laws are translation invariant. Its paths are analytic. |
| One-point gradient law | PASS | h'_lambda(x)=-A sin(lambda x)+B cos(lambda x), hence N(0,1) for every x and every lambda. In particular the law at zero is independent of lambda. |
| Ray/graph intersection and arc length | PASS | For omega=(1,m)/sqrt(1+m^2), a later graph point at parameter y>x lies on the forward ray from (x,h(x)) exactly when h(y)-h(x)=m(y-x), equivalently f(y)=f(x) for f=h-mx. The graph's H^1 density is sqrt(1+h'(x)^2), so the stated quotient is the weighted visible-parameter ratio. |
| Low-frequency C^1 convergence and DCT | PASS | Uniformly on [0,L], |h'_lambda(x)-B| <= |A| lambda L + |B|(lambda L)^2/2 for small lambda, which tends to zero for each fixed (A,B). Since P(B=m)=0, f'_lambda has a strict constant sign on [0,L] eventually, making every point visible. Thus Q_lambda -> 1 almost surely; 0<=Q_lambda<=1 gives dominated convergence. |
| Trough-window blocking | PASS | On phase 3pi/2+delta, |delta|<=pi/3, h(x)<=-R/(2lambda). The next maximum is at y-x=(pi-delta)/lambda<=4pi/(3lambda), and h(y)-h(x)>=3R/(2lambda)>=3pi m/(2lambda)>m(y-x). Hence f(y)>f(x). Periodicity gives f(x+P)=f(x)-mP<f(x), with y<x+P<=L; the intermediate value theorem supplies z in (y,x+P) with f(z)=f(x). Every such x is blocked. |
| Phase-window measure and frequency threshold | PASS | The trough window has period P=2pi/lambda and occupies P/3 per period. Any interval of length T contains at least T/3-P of this periodic set (discard incomplete periods). With T=L-P, its measure is at least L/3-4P/3; P<=L/16, equivalent to lambda>=32pi/L, makes this at least L/4. |
| Arc-length and Rayleigh constants | PASS | Since |h'|<=R<=2pi m on the annulus, total graph length is at most L sqrt(1+4pi^2 m^2); the invisible set has graph length at least L/4. Also R=sqrt(A^2+B^2) is Rayleigh, so the annulus probability is exp(-pi^2 m^2/2)-exp(-2pi^2 m^2). Multiplying these gives exactly the manuscript's strict positive loss. |
| Separation of two finite frequencies | PASS | The low-frequency limit is 1, whereas every lambda>=32pi/L obeys a fixed upper bound 1-c with c>0. Choose a sufficiently small positive lambda_s so Phi(lambda_s)>1-c and any finite lambda_f>=32pi/L. Then Phi(lambda_s)>Phi(lambda_f), despite identical gradient laws. |
| Measurability / endpoint details | PASS, routine completion | The argument is unaffected by the open endpoints of (0,L), which have zero H^1 measure. For a continuous path f, the blocked set is a countable union over k>=1 of projections of the compact sets {(x,y): 0<=x, x+1/k<=y<=L, f(y)=f(x)}; hence it is Borel. The same compact-projection argument with (A,B) included gives measurability of the weighted ratio. Adding this short observation would make the manuscript fully explicit on measurability. |

## Literature and priority

Wieacker, “Intersections of Random Hypersurfaces and Visibility,” *Probability Theory and Related Fields* 71 (1986), 405–433, DOI [10.1007/BF01000214](https://doi.org/10.1007/BF01000214), is relevant prior work and must remain cited. Its visibility results concern stationary random closed sets/hypersurfaces, expected visible volume in the complement and visible distance from a point, using projection bodies and surface-area density. That is not the same functional as the expected normalized H^1 measure of visible points on a bounded graph patch of a stationary Gaussian field for one fixed direction. I found no indication in the retrieved paper excerpts that it contains this exact counterexample or settles the gradient-law question. This is a scoped comparison, not a proof of priority.

The current indexed MathOverflow page exposes the full question statement and is indexed as having zero answers in the search results retrieved for this review. Another cached MathOverflow tag-page result reports two answers for the same question. The direct page/API could not be opened through the available retrieval surface, so historical answer count, answer contents, and revision timeline remain unresolved. Do not describe the result as first or as externally novel until primary source metadata and any answers are checked.

## Final assessment

- **Mathematical validity:** PASS.
- **Fidelity to the stated MathOverflow assumptions:** PASS.
- **Proof completeness:** PASS, with the routine measurability sentence above recommended.
- **Wieacker comparison:** relevant but not apparently subsuming this graph-patch functional.
- **Priority / exact source-answer status:** HOLD.
- **Promotion / solution count:** not authorized by this review. Await the separate independent review and source/priority clearance.
