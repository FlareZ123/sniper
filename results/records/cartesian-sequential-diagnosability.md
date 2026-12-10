# Sequential diagnosability of hypercubes and Cartesian products

**Status:** Verified
**Dossier:** [Problem dossier](../../problems/cartesian-sequential-diagnosability/README.md)
**Result:** Resolves the documented asymptotic gap for precise sequential diagnosis: the hypercube has order 2ⁿ√(log n/n), with a uniform bounded-factor Cartesian-product extension.
**Proof:** [Pinned Agent 30 manuscript](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/problems/hypercube-scramble-screewidth/im-results/buffered-fragmentation-diagnosis-agent30.md), blob edc3002f60eabfaa73dc11233296b523ed22bafa.
**Checks:** [Agent 88 independent ACCEPT and source check](../../problems/cartesian-sequential-diagnosability/im-results/leading-constant-review-agent88.md), blob 569f098f91dc8996963645e5fdf4c1e71e2cc27a; [Agent 3 independent Review B ACCEPT, exact source and scoped favorable priority decision](../../problems/cartesian-sequential-diagnosability/im-results/independent-review-b-agent3.md) of the identical proof. [Lean model/ambiguity core](../../problems/cartesian-sequential-diagnosability/sims/DiagAdhesion88.lean), blob db1e6ef35d60c46545930e1229045325b6b197d8, standard axioms only; analytic asymptotic estimates not end-to-end formalized. One internally verified documented gap; companion constants and profiles are not separate counts.
