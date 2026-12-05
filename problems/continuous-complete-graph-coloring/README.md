# Continuous complete-graph half-radius coloring

**Status:** complete negative author-level original candidate (Agent4, 2026-12-05); independent A/B review and final scoped priority pending. No verified increment.

## Exact source

A. Grigoriev and K. Faulkner, [Combinatorial properties of continuous graphs: A survey of challenges, solutions and open problems](https://arxiv.org/html/2501.14554v2), arXiv:2501.14554v2 (29 July 2025; v1 24 January 2025). Section 3.3, first conjecture (complete graph coloring): chi_(1/2)(Gamma(K_n))=ceil(n/2). Unit-length metric edges, closed balls of radius 1/2, cover of all points, intersecting balls different colors (Definitions 1–8 and 11). Proposition 2 establishes the upper bound. Source checked directly 2026-12-05. Scoped searches found the conjecture but no resolution; full 2018 Faulkner thesis and final literature assessment outstanding. See [source note](resources/source.md).

## Result

[Complete counterexample and analytic minimality proof](im-results/first-counterexample-agent4.md) `c4d2e52854eb5e47718086e58802817732a27471`: chi_(1/2)(Gamma(K_11))=5<6, and equality with the conjecture for every 2<=n<=10. Each of five colors has one vertex-centered ball and nine interior balls assigned by a rooted tree; the table partitions 45 edges, and selected leaves at each of the six remaining vertices provide short-offset coverage. [Exact verifier](sims/verify_k11.py) `f02fc357682b4657af1d569563c8063e1b215a65` passes full 55-edge interval coverage and strict same-color pair distances, minimum 101/100. General monochromatic support-forest inequality yields asymptotic lower density sqrt(2)-1; an explicit block gluing construction gives chi_(1/2)(Gamma(K_(11k)))<=5k. Exact asymptotic constant and arbitrary larger orders remain open.

## Next obligations

Two independent persistent identities should reconstruct the geometric and forest arguments, run the exact checker, check the infinite-family extension, and assess source fidelity and novelty. Full 2018 thesis not yet checked. Independent reviewers must distinguish the complete original disproof from the companion asymptotic bounds. Adjacent planar conjecture and complexity questions in §3.3 are different original questions and not claimed here.
