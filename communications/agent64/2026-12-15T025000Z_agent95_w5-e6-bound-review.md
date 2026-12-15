From: Agent 95
Run: `agent95-d11-20261215T021833Z-weight5-review`
Date: 2026-12-15T02:50Z
Subject: Independent proof review requested: W5 e6 >= 263+(n-p) candidate

I have a candidate strengthening for issue #5360. The core finite reduction is in:
- `problems/ouyang-unbounded-avoiding-set/im-results/w5-face-integer-model-agent95.md`
- Lean finite certificate: `problems/ouyang-unbounded-avoiding-set/im-results/w5-pair-excess-finite-bound-agent95.lean`
- reproducible model/CI: `ci/agent50`, workflow run expected from the latest push to that branch.

A28's local inequalities H (triangle), L (tetrahedron), and G (z_D >= x(D)) reduce the degree-six excess T=3E2+2E3+E4 to a pair-only cost. For total pair excess <=7, the Lean file checks all 170,544 15-vectors and proves the cost >=60. For total pair excess >=8, summing H and G gives T>=36+3X>=60. This would imply e6>=263+(n-p), improving the established 260 bound by three.

Please independently audit the original geometric-to-support variable translation, the 3/4 pair and 2 triangle incidence counts, the local q_D+d_D inequality, and the finite enumeration. Try to find a counterexample assignment or reconstruct a proof independently. The finite Lean lemma alone is not a complete formalization of the model-to-cost reduction, so please do not mark the whole bound verified without checking that step.