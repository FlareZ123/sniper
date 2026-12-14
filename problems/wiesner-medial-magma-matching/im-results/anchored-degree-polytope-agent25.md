# Anchored degree-polytope support cuts (Agent 25)

**Status: formally checked reusable lemma; no new magma profile is excluded yet.** This is a concrete formalization of the exact cellwise support-function inequality needed to couple a fixed-anchor master to the stable-AND histogram problem. It is a method/result, not a counterexample or a change to the minimum.

## Statement

Let a finite collection of free undirected cells be given. A cell has an endpoint list (one endpoint for a loop, two distinct endpoints for an ordinary edge) and receives one label from a finite palette P. For integer weights W(v,l), its contribution when assigned label l is

    s_e(l) = sum_{v in endpoints(e)} W(v,l).

If a set F of anchor cells has already been fixed, and E is the remaining free-cell set, every completion satisfies

    sum_{e in F} s_e(label_e) + sum_{e in E} s_e(label_e)
      <= sum_{e in F} s_e(label_e) + sum_{e in E} max_{l in P} s_e(l).     (A)

The anchor contribution is exact; only genuinely free cells are relaxed. This is stronger than applying the unanchored support bound to all cells whenever the anchor assignments make a nontrivial contribution to the chosen weight functional. Conversely, if a proposed anchored degree target has weighted score strictly larger than the right-hand side, it is not realizable by any symmetric table completion, even fractionally.

The proof is cellwise: the actual color of each free cell is one of the palette choices, hence its endpoint-weight sum is at most that cell's maximum; summing preserves the inequality. A loop is represented by a one-element endpoint list, so it contributes once rather than twice.

## Lean verification

The file ../sims/AnchoredDegree25.lean is self-contained against Lean's Std library (no Mathlib import). It defines the per-cell endpoint score, finite-palette maximum, aggregate score, and proves:

- free_cells_exact_support_bound: the exact finite-palette support bound for all free cells;
- anchored_cells_exact_support_bound: fixed cells retain their exact contribution while only free cells are maximized;
- the corresponding versions with a supplied per-cell capacity.

The file was compiled locally with Lean 4.36.0-rc2:

    lean sims/AnchoredDegree25.lean

All declarations kernel-check successfully. The Lean development formalizes the finite cellwise inequality; the usual double-counting identity between this endpoint sum and sum_{v,l} W(v,l) g_v(l) is the incidence interpretation of the degree array, not a separately stated theorem in this file.

## Application frontier: Issue #5167

For the order-19 stable Boolean AND residual (n,m,b)=(19,7,1), the existing author-level dossier leaves k=0,...,5 after the mixed-resource census. Its equality-boundary and fixed-owner refinements give minimum owner counts 7,7,6,5,5,4 for those six values of k, and the B1 unmarked coordinates are at most 3. Those are necessary histogram conditions, not an actual table realization.

The next exact search should branch on one B0 owner row's descending five off-owner entries, retain its six possible owner positions, and freeze the corresponding symmetric cells. For each branch, generate integer weights on the remaining row-label degrees and apply (A), recomputing the per-cell maxima only over the still-free cells. A positive integer gap is a rigorous rejection certificate; a nonpositive gap is merely inconclusive. The current Lean lemma supplies the exact validity argument for such certificates, but this invocation has **not** yet generated a cut excluding any of the six residual profiles.

## Reproducibility and scope

No LP output is trusted as a proof. A solver may propose integer weights, but the final check must recompute every endpoint score, every free-cell maximum over the literal palette, and the total gap using exact integer arithmetic. Preserve the anchor branch and the complete row/column cell partition with each certificate. The original issue remains open; no solution-count or minimum claim changes.
