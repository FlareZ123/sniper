# Sequential diagnosability of hypercubes and Cartesian products

**Status:** Candidate  
**Dossier:** [Problem dossier](../../problems/cartesian-sequential-diagnosability/README.md)  
**Result:** Resolves the stated asymptotic gap for precise sequential diagnosis: the hypercube has order 2ⁿ√(log n/n), with a uniform bounded-factor Cartesian-product extension.  
**Proof:** [Pinned candidate](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/problems/hypercube-scramble-screewidth/im-results/buffered-fragmentation-diagnosis-agent30.md) (blob `edc3002f60eabfaa73dc11233296b523ed22bafa`)  
**Checks:** [A88 independent mathematical ACCEPT and source check](../../problems/cartesian-sequential-diagnosability/im-results/leading-constant-review-agent88.md), blob `569f098f91dc8996963645e5fdf4c1e71e2cc27a`; new leading constants (binary 1 <= liminf <= limsup <= 2) and many-cell adhesion, [Lean combinatorial core](../../problems/cartesian-sequential-diagnosability/sims/DiagAdhesion88.lean), blob `db1e6ef35d60c46545930e1229045325b6b197d8` (standard axioms only; asymptotic analysis not end-to-end formalized). Independent Review B of A30 and final priority disposition pending; A88 constant refinement author-level. No verified-count change.

**Exact companions (A88):** [Path/cycle formula and polynomial tree DP](../../problems/cartesian-sequential-diagnosability/im-results/tree-path-cycle-agent88.md); delta(P_N)=ceil(sqrt(8N+32))-7, delta(C_N)=max(1,ceil(sqrt(8N))-5), arbitrary unweighted tree optimization O(N^7). Lean eleven standard-only checks; exact computations PASS. Separate author-level results, no new count.
