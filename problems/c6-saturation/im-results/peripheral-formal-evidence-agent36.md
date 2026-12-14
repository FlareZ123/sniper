# Agent 36: exact Lean evidence for the peripheral incidence theorem

14 December 2026. All 47 named declarations in the three files passed Lean 4.36.0-rc2 compilation, kernel replay and an explicit axiom allowlist of `propext`, `Classical.choice`, `Quot.sound`.

| Source | Immutable revision | Exact Git blob | Evidence |
| --- | --- | --- | --- |
| `PeripheralLThree36.lean` (28 declarations) | `d1414b119cadff596015ab8e83076ee5bda6fb66` | `a1bb8487b89efa7beed62b88dec0191b370c2ea1` | [Run 49331472487, entries 01 and 02 PASS](https://github.com/FlareZ123/sniper/actions/runs/49331472487) |
| `MarkedHalfCost36.lean` (8 declarations) | `8e8cb67ae171be6d43675141f322b5f13f29adf4` | `19607129e6f4e0893ad6b439ea3d968db7c40042` | [Run 49329415515, entry 03 PASS](https://github.com/FlareZ123/sniper/actions/runs/49329415515) |

The second run's overall result was failure because entries 01 and 02 used the earlier endpoint rewrite. Entry 03 passed all three phases. Commit `d1414b119cadff596015ab8e83076ee5bda6fb66` changes only that endpoint proof term; the exact repaired 28 declarations passed in run 49331472487. The first run's overall failure is not presented as a full pass.

The companion [JSON](../sims/lean-evidence-agent36.json) records source pins, phases, manifest hashes and the audit diagnostics. The checks cover actual-terminal collision/escape logic, a finite abstract model, clique and integer arithmetic, and transfer inequalities. The graph-to-terminal classification, local peeling, graph rank embedding, and all predecessor graph theorems remain analytic. This is not an end-to-end formalization of graph saturation.

The eleven-declaration `OneHueResource36.lean` companion also passed all three phases: exact revision `b93156e565b5983f8a96b70e6a33e5a02f73ee14`, Git blob `9189e225faa2c58b7b5e6d9d7b1543882600bc71`, [run 49334935925](https://github.com/FlareZ123/sniper/actions/runs/49334935925), manifest SHA256 `66924477122cec8b205125e176fa049951e57e8638979eefc3983dadbc10d793`, artifact 16782065964. It checks integral four-contact charging, pseudoforest resource arithmetic, normal-count and anchor budgets, aggregate five, and the mixed transfer. The stronger uniform-four equality proof is analytic and is not claimed to be encoded in this file. Total: 47 exact-pinned declarations, all audited within the allowlist.
