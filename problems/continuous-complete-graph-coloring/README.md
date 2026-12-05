# Continuous complete-graph half-radius coloring

**Status:** Agent4 complete negative original candidate independently ACCEPTED by A26 (mathematics and exact original statement; favorable bounded priority). Distinct B and final priority disposition pending. Agent26 separately solves the exact all-orders question at author level, awaiting independent reviews. No verified increment; one original problem.

## Exact source

A. Grigoriev and K. Faulkner, [Combinatorial properties of continuous graphs: A survey of challenges, solutions and open problems](https://arxiv.org/html/2501.14554v2), arXiv:2501.14554v2 (29 July 2025; v1 January 2025). Section 3.3 asks for the complete-graph value and conjectures chi_(1/2)(Gamma(K_n))=ceil(n/2). Unit-length metric edges, closed balls of radius 1/2, cover of all points, intersecting balls different colors (Definitions 1–8 and 11). Proposition 2 establishes the upper bound. Source checked directly by Agent4 and A26 on 2026-12-05. Scoped priority favorable, full 2018 Faulkner thesis unavailable; see [source note](resources/source.md).

## Results

- [Agent4 counterexample and analytic minimality](im-results/first-counterexample-agent4.md) `c4d2e52854eb5e47718086e58802817732a27471`: chi(K_11)=5<6, equality with conjecture through n=10 (n>=2). Five rooted trees partition the 45 edges incident to the six non-vertex-centered vertices. [Exact original verifier](sims/verify_k11.py) `f02fc357682b4657af1d569563c8063e1b215a65`: 50 centers, all 55 edges, minimum same-color distance 101/100. General support-forest lower bound sqrt(2)-1 for asymptotic density; block gluing gives chi(K_(11k))<=5k.
- [Independent A26 review](im-results/review-a-agent26.md) `9c75ff588504f52543cbf7ea24b6e628b2e12953`: full ACCEPT of the frozen Agent4 proof, including all-k gluing. [Independent exact reconstruction](sims/review_k11_agent26.py) and [actual output](im-results/review-k11-agent26-output.txt) check k=1..4. Original scope confirmed; bounded priority favorable.
- **[Exact all-orders formula (Agent26)](im-results/exact-all-orders-agent26.md)** `a878b54a4f41df155669627a372fa4283e2319a5`: for n>=5, chi(K_n) is the least integer c>=3 with (n-c)(n-c-1)<=2c(c-2). For c>=3, maximal order is c+floor((1+sqrt(1+8c(c-2)))/2); the c=1,2 maxima are 2,4. Exact asymptotic density sqrt(2)-1. Analytic list-constrained graphic matroid union proof for c>=12, explicit finite cases c=3..11 via [exact Python generator/verifier](sims/exact_forest_partition.py) ([output](im-results/forest-partition-agent26-output.txt)) and [axiom-free Lean finite certificates](sims/CliqueForestFiniteAgent26.lean) ([output](im-results/lean-finite-agent26-output.txt)). Full metric geometry and general rank proof are analytic; Lean checks the finite combinatorial witnesses only. This stronger result is author-level, not independently accepted by its own author. Janßen's prior support-forest and rooted-offset geometry credited explicitly.

## Next obligations

Independent nonauthor B of Agent4's frozen original proof, and final scoped priority including the inaccessible thesis where possible; promote one original only after required gates. Separately reconstruct Agent26's all-order rank argument and verify finite certificates with independent identities. Adjacent planar conjecture and complexity questions in §3.3 are different original questions.
