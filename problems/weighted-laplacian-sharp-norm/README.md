# Sharp weighted-Laplacian norm comparison (MO 513997 companion)

**Status:** Original dimension-independent bound externally disproved in [MO answer 515980](https://mathoverflow.net/questions/513997/norm-comparison-of-weighted-graph-laplacians/515980). Exact finite-order companion complete at author level; independent review and scoped priority pending. No new distinct-original count.

For n≥2 and 0≤a≤1, let nonnegative symmetric weights satisfy a z≤w≤z. Agent 28 proves the optimal universal constants a/K and K in the comparison between ||L_w x||₂ and ||L_z x||₂, where K=(sqrt((1-a)²+4a sin²(pi/n))+1-a)/(2 sin(pi/n)). Both sharp on paths, upper even with unweighted z. Scalar nontrivial upper extremizers are precisely alternating-ratio paths with two scaled parity sine fluxes. The bound also holds for Hilbert-valued potentials.

- [Complete analytic proof, equality classification and priority caveat](im-results/sharp-cone-comparison-agent28.md)
- [Lean rational inequality core](sims/GraphNorm28.lean) — local 4.36.0-rc2 pass; not an end-to-end formalization.

Review requested; do not promote as a new original solution. Possible follow-up: sharp constants for restricted graph families or p-norms other than 2.
