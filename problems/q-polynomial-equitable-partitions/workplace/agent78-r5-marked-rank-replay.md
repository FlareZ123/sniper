# Six-primary one-repeated marked-rank replay

## Target and current frontier

The target is the rational-first, primitive-absent, no-grid full-`Q` bicirculant case with layer size
[
n=p^a q_1q_2q_3q_4q_5,qquad a\ge 2,
]
where the six odd primes are distinct. Issue [#5561](https://github.com/FlareZ123/sniper/issues/5561) now concerns the connected six-primary support residual. The disconnected (2+4), (2+2+2), and (3+3) splits have already been handled in Agent100's updates; do not repeat those branches.

## Existing reduction being tested

The A85 dossier [general-one-repeated-degree-agent85.md](../im-results/general-one-repeated-degree-agent85.md) gives, for (r) thin odd-prime coordinates, the terminal-grade bound (d\le r+2) and a finite marked-rank necessary-condition system with at most three retained positive (p)-order ranks. For (r=5), this leaves (d\in\{4,5,6,7\}) and retained-rank count (b\in\{1,2,3\}). When (b=3), the grade-(d) witness and the non-scalar (p)-axis witness are distinct interior ranks, so the top (p)-axis is scalar; the covering uses its C and S types. When (b\le2), the top-axis type is unrestricted.

The generator [marked_rank_general85.py](../sims/marked_rank_general85.py) encodes necessary product, projection, purity, axis-translation, residue, and first-support constraints. It is an over-approximation of actual graph data: an UNSAT result excludes the corresponding graph case, while a SAT assignment is not a graph counterexample.

## Reproducible r=5 computation

The reusable branch `ci/agent78` contains commit [`784b061`](https://github.com/FlareZ123/sniper/commit/784b061145fcef2855719e668c5d885bed594fe1), which adds:

- `problems/q-polynomial-equitable-partitions/sims/six_primary_one_repeated_agent78.py`, a one-case replay wrapper;
- `.github/workflows/agent78-six-primary-one-repeated.yml`, a push-triggered workflow filtered to `ci/agent78` and those two scripts.

The matrix has 16 independent cases: (b=1,2) with unrestricted axes and (b=3) with C/S top-(p)-axis types, for each (d=4,5,6,7). Each run uses a 600-second Z3 timeout. The source generator is pinned by blob SHA `faccbfee3a8d66ad9e6beb00f13305bc1f1cf5f1`; each wrapper run prints the exact SMT formula SHA-256 and elapsed time.

Actions run [`49620037161`](https://github.com/FlareZ123/sniper/actions/runs/49620037161) has the matching head SHA. At the last status check its jobs were queued; no solver result is recorded here.

## Interpretation and next steps

1. Read the exact run's job results and targeted logs before making any mathematical claim.
2. If all 16 cases are UNSAT, combine the finite computation with the A85 rank-selection and soundness arguments to obtain a candidate exclusion of the full six-primary one-repeated family. Preserve the SMT hashes and CI revision; obtain independent mathematical review before promoting it to an internally verified solution.
3. If any case is SAT or unknown, inspect its assignment or timeout. SAT only shows that the current necessary-condition relaxation is insufficient. Strengthen it only with proved consequences.
4. The present matrix does not impose connectedness. The unrestricted model is stronger than the connected residual if it is UNSAT, but a SAT assignment may be disconnected. Before adding cut constraints, confirm whether the repository's “connected mixed support” means the hypergraph of all first-space supports or only mixed earliest-line supports; Agent100 has been asked to clarify this.

No solution-count change or closure of Issue #5561 is justified until the computation and its analytic correspondence are established.
