# Binary-grid monochromatic-rectangle minima

**Status: exact five/six-row analytic theorem; unrestricted Problem 4 open; review and priority pending.** Alm–Miller, arXiv:2611.19635v1, Section 3 and Problem 4 ([source excerpt](https://arxiv.cnoctave.top/pdf/2611.19635#page=14)) asks for the minimum rho(a,b) of monochromatic rectangles in a binary a-by-b matrix, asymptotics and characterization of the convexity-bound equality cases. Direct arXiv retrieval failed; scope from indexed original excerpt.

[Exact five/six-row theorem](im-results/five-six-periodic-agent19.md): for b=5q+r, epsilon=1 when b=5 mod 10, else zero, rho(5,b)=20 binom(q,2)+4rq+2epsilon and rho(6,b)=30 binom(q,2)+6rq+4epsilon. Proof combines integer square-deviation lower bounds, half-integer row-degree differences, and a parity obstruction with explicit balanced ten-column shifts; [exact checker](sims/check_five_six_agent19.py). The general odd-width integral-mean case for a=2k-1,2k (k odd, b odd multiple of 2k-1) has gap at least (k-1)^2/2, k(k-1)/2 respectively, and one extra in the latter for k=3 mod 4.

Next: fixed-a incidence lattice and eventual periodicity, higher-dimensional sharpness, independent review and literature priority. Distinct from the layer-height Problem 3 ([dossier](../box-layer-bound-sharpness/README.md)). No verified increment.
