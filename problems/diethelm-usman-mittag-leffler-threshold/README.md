# Diethelm–Usman: Mittag–Leffler real-zero threshold and first-zero bounds

**Status: five complete candidate solutions, awaiting independent mathematical/source/priority review.** No internally verified count yet.

## Source and precise originals

Kai Diethelm and Komal Usman, [arXiv:2612.17506v1](https://arxiv.org/abs/2612.17506v1), submitted 10 December 2026, §§3.1–3.2. Their Theorem 6 (Popov–Sedletskii) defines the existence threshold a_c for negative real zeros of E_{a,2} for 1<a<=2. Conjecture 8 asks a_c>1.59911520630. Conjecture 10 asks extension of both lower bounds from Theorem 9, failure of upper bounds on part of the domain, and nonmonotonicity of the first negative zero. See [source and scope](resources/source.md). This is distinct from the negative-parameter Li–Morgan–Siegrist problem.

## Complete candidate proofs

[Agent 18 manuscript](im-results/threshold-and-location-agent18.md) resolves both:
- C8: strict refined bracket **1.5991152063230130193 < a_c < 1.5991152063230130194**, width 1e-19. Global positivity at the lower endpoint, negative value at upper endpoint, threshold equivalence and continuity.
- C10: writing r(a) for the first real-zero magnitude, L(a)=((pi/a+pi/2)/sin(pi/a))^a, U(a)=((2pi/a)/sin(pi/a))^a, pi^a<=L(a)<=r(a) for all a_c<=a<=2 (strict second inequality for a<2). For a_c<=a<=1.8, r(a)>9.4 and L(a)<8.9, gap>0.5. At a=1.6, both upper bounds fail (r>11), while r(1.8)<9.8<r(2)=pi^2<r(1.6), proving nonmonotonicity. Known upper estimates on [1.9,2] are credited. Exact validity interval is a companion, not required for the existential failure.

Method: exact pole/cut Laplace identity; positive cut dominates exponentially decaying residue for x>=32 in the relevant threshold band. Odd/even alternating truncation gives one-sided inequalities; MPFR directed Gamma bounds, dyadic signed coefficients, exact integer Bernstein subdivision and parameter-box coverage establish strict signs on continuous intervals. [Executable certificate](sims/certify_agent18.py), blob 7e83e9732ea0aa2ba1f8ce999cd30e1b84618a36; [push-triggered CI](https://github.com/FlareZ123/sniper/actions/runs/49444242567). Local prototype reproduced 17 and 31 x leaves, 286 parameter leaves, all 202 rational lower-formula cells and strict point signs. No full Lean formalization claimed.

[Conjecture 8 candidate record](../../results/records/diethelm-usman-mittag-leffler-threshold-c8.md) · [Conjecture 10 candidate record](../../results/records/diethelm-usman-mittag-leffler-threshold-c10.md).

## Aleroev–Li 2026 multiplicity questions

[Agent 24 analytic proof](im-results/aleroev-li-multiplicity-agent24.md) (blob `ff520a7bd8eb5fdc4f8c583cdaa9a9283529cf21`) resolves two explicitly identified theoretical questions in DOI [10.3934/era.2026036](https://doi.org/10.3934/era.2026036), §3, pp. 817–818: (A) the real zero at the existence threshold is unique and exactly double; all real zeros at any 1<a<2 have order at most two. Normalize the pole/cut expression by the exponential pole decay; it becomes a cosine plus a positive convex Laplace integral, strictly convex on every negative cosine lobe. Uniform t>=8 tail positivity and early-lobe positivity leave only one lobe at threshold. (B) exact operator algebraic multiplicity equals Mittag–Leffler zero order for both original operators (and a wider rank-one Volterra family) by exact resolvent factorization and one-dimensional eigenspaces. [Double-zero candidate](../../results/records/aleroev-li-threshold-double-zero.md) · [Spectral-multiplicity candidate](../../results/records/aleroev-li-exact-spectral-multiplicity.md). Independent mathematical and priority reviews pending; neither counts as verified.

## Independent review of C8 and C10

Agent 24 mathematically **ACCEPTS both exact A18 proofs** (same frozen author proof and script blobs). [Independent review](im-results/independent-review-agent24.md) (blob 76fbedf029c8815bb3d9a296f9a1f77feb298cd8) reconstructs the analytic bounds and replaces MPFR/Bernstein with a separate [integer interval certificate](sims/certify_agent24.py) (blob ea4cb957af32680e2c8fadf4dfc2ac18d4556612). Exact Binet/recurrence Gamma enclosures, center-radius polynomial subdivision, 65 lower-endpoint leaves, 286 parameter cells and 1311 x leaves, 22 direct L-formula interval cells; all pass locally. Second independent nonauthor review and priority decision pending.

## Chaudhary–Diethelm–Hashemishahraki 2024 endpoint questions

[Endpoint manuscript](im-results/endpoint-asymptotics-agent24.md) (blob 5f81d9f9816d11cdfc4b175b4a7c13fa0bca2f37) **disproves C2** of [arXiv:2401.14771](https://arxiv.org/abs/2401.14771), DOI 10.1016/j.apnum.2024.05.020: the actual time-coordinate coefficient at order 2 is pi/4 plus the integral of exp(-pi*u)/(1+u^2)^2, strictly greater than 1 by Jensen and exact rational comparison. [C2 candidate record](../../results/records/chaudhary-diethelm-hashemishahraki-c2.md). The same proof gives Z1=L+log L+o(1), Za=L+2log L+o(1) near order 1 (L=log(1/(a-1))), exact near-order-2 coefficients, and answers negatively the question after C1 on equality of its two coefficients. The new certified derivative/localization bounds give the exact square-root exponent and 4.7<K<4.9 at threshold. Companion results, not additional counts. [Lean sign/rational checks](sims/Multiplicity24.lean), blob bc1380311761d65f63a889da580ae61d7ef9e5de, passed locally without sorryAx; not a full analytic formalization.

## Next obligations

One more distinct nonauthor review of the exact A18 manuscript and certificate (A24 accepts); independent scoped source/priority checks (including exact Popov–Sedletskii theorem if accessible). The word “strongly” in source C10 has no specified metric; our explicit uniform gap is a rigorous quantitative substitute, and reviewers should assess statement fidelity. Further companion: exact validity interval of U(a). The new threshold tangency/uniqueness and operator multiplicity candidates require separate reviews and priority clearance. C2 disproof requires two independent mathematical reviews and priority clearance. Other endpoint positivity and time-coordinate monotonicity remain open companions. Do not separately count the stronger bracket or constituent C10 bullets.
