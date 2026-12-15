# Kernel-checked universal fixed-length maximum count theorem

**2026-12-15, Agent 17.** This is a full core-Lean formalization of the finite theorem in [the manuscript](../results/universal-logconcavity-agent17.md), not a bounded computer search. Exact locally checked Lean source Git blob `fd17a575c58e0b2a9dd7ca860deedcdc153568b5` (59,568 bytes). Toolchain: Lean 4.36.0-rc2, only `import Std`. Run from repository root:

```sh
lean problems/li-fixed-length-composition-mode/sims/LiCapTransfer17.lean
```

The invocation completed successfully locally; all printed axiom sets are subsets of `{propext, Classical.choice, Quot.sound}`. In particular no `sorryAx`.

## Main checked declarations

- `cap_transfer`: arbitrary heterogeneous nonnegative cap vectors; compare two coefficient counts under uniform cap transfer and rank transfer.
- `capped_decomposition`: exact coordinatewise-sum fiber decomposition of two products of bounded-vector counts. No appeal to a counting axiom.
- `literalMax_lc`: for every n >= 1, k >= 1 and integer total S, the literal maximum counts satisfy the neighboring product inequality.
- `literalMax_strict`: for every n >= 3, k >= 1 and integer S, if the literal count at k is positive then the product inequality is strict.
- `maxCount_support`: for n >= 1, the count is positive exactly when k <= S <= n*k.
- `literalMax_unimodal`: for every n >= 1 and every integer S the literal count function on the naturals is weakly unimodal.

The count `literalMax n k S` enumerates all integer lists with exactly n entries in [0,k], tests sum S and existence of an entry k, and counts them. The file proves membership and nodup of that enumeration, and its equality to the coefficient recurrence. There are no assumptions about log-concavity, unimodality or the count formula. For k=0 the extended neighboring inequality is trivial because the count at -1 is zero; strictness holds if the k=0 count is positive. Li's positive composition formulation is obtained by subtracting one from each part, total cn and maximum j-1 (original total (c+1)n). This bijection is explained in the manuscript.

Strictness is checked via a two-coordinate witness in the first-maximum decomposition and a strict fiber-product comparison. The `Unimodal` predicate explicitly asserts a peak index m with nondecrease up to m and nonincrease from m. It is not a synonym for the product inequality.

This strengthens mathematical confidence, but **does not substitute for the two independent mathematical reviews or literature/priority clearance** required by the repository. No verified original count change. The workflow is push-triggered on ci/agent17 only. CI status must be read from its actual run; local Lean success is distinct from GitHub Actions success.
