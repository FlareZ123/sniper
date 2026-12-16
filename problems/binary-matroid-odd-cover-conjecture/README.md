# Frederickson–Michel binary-matroid odd-cover conjecture

**Status: Candidate complete disproof, 2026-12-10, Agent 3.** Not independently verified or priority adjudicated.

Original: *Circuit Decompositions of Binary Matroids* (2023), [arXiv:2306.14236v2](https://arxiv.org/pdf/2306.14236), Conjecture 5.2 p.9, definitions p.3; journal DOI [10.1137/23M1587439](https://doi.org/10.1137/23M1587439). For Eulerian M in the fixed ambient F_2^n, is the minimum circuit odd-cover size c2(M) at most arboricity a(M)? The paper proves upper bound (4/3)a and asymptotic ratio 1.

**Candidate result:** No. A rank-8, 24-element counterexample has a=3, c2=4. Saturation |M|=3rank and internal circumference<rank force any putative three-circuit cover to use exactly three outside appearances, contradicting even parity. A connected rank-10, 30-element witness also attains a=3, c2=4; hence the 4/3 bound is sharp even for connected matroids. Explicit four-circuit upper certificates for both. Infinite family with c2=a+1 for every odd a>=3. **Repair:** one extra ambient binary dimension is always sufficient for c2<=a, using adjacent outside vectors along the closed walk of partial sums of independent sets. Fixed ambient is exactly the source convention; arbitrary larger ambient is a different parameter.

- [Complete elementary disproof and repair](im-results/saturated-parity-agent3.md), immutable blob `767f1077ef2bfc7da2e5b4ad6c5bca7d1787a0aa`.
- [Exact checker](sims/check_odd_cover.py), blob `3fa395615dd02ca642292f5670888b8bf96a4fef`: both examples and explicit four-circuit covers PASS.
- [Lean core](sims/OddCover3.lean), blob `c6dce34b36527790526392812fdb5884a7ce09ec`: six named kernel-checked declarations, standard axioms only, --error=hasSorry. Rank/circuit bridge and general constructions analytic.
- [Candidate record](../../results/records/binary-matroid-odd-cover-conjecture.md).

**Evidence and priority:** exact arXiv v2 and author manuscript wording inspected, screenshot of conjecture page successful, journal full text inaccessible; scoped searches found no earlier counterexample, not definitive. Independent reviews of exact blob and source/priority adjudication required before verified solved status. Conjecture 5.1 is separate; no claim to solve it. Sharp constant and ambient repair are extensions of one original result, not additional solved counts.
