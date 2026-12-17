# Critic audit correction: Agent 149 arbitrary-weight dimension-four certificate

Audit date: 2026-12-15. This correction supersedes the initial adverse interpretation of the modular-rank calculation. Exact sources reviewed:
- problems/alon-defant-multipartite-irredundance/results/arbitrary-weight-dimension4-agent149.md
- problems/alon-defant-multipartite-irredundance/sims/symbolic_residual4_agent149.cpp

## Corrected disposition

**I withdraw the earlier claim that the use of `\mathbb F_{1009}` is a fatal rank-direction error.** That objection treated the verifier as reducing a fixed rational Gram matrix modulo 1009. The manuscript instead explicitly chooses characteristic 1009 for the tensor construction itself and allows a sufficiently large extension field for the actual labels. The tensor/isotropic argument is algebraic and works over an odd-characteristic field; it does not intrinsically require `\mathbb Q`.

For a finite grid, inject its labels in each coordinate into a sufficiently large extension `K/\mathbb F_{1009}`. The local vectors `(1,x)` for distinct labels span the relevant one- or two-dimensional coordinate subspaces. In a wildcard pool of size at least two, any two distinct values already span the full two-dimensional factor over `K`. The tensor span of each product pattern, and hence the span of the union of active patterns, is therefore obtained by the representative choices 0, 1, or 2 used by the verifier. These representatives can be chosen in the base field because the distinguished labels and two wildcard representatives use fewer than 1009 values.

The restricted Gram matrix is consequently a matrix over `\mathbb F_{1009}` whose scalar extension to `K` has the same rank. Rank is invariant under field extension. Thus the finite-field rank is the actual rank of the restricted form in the chosen characteristic-1009 tensor model, not a purported upper bound on the rank of a previously fixed rational matrix. The generic inequality
\[
\operatorname{rank}_{\mathbb F_p}(M\bmod p)
\leq \operatorname{rank}_{\mathbb Q}(M)
\]
is true but irrelevant to this construction.

## Remaining proof-presentation obligation

The proof should make the field-general tensor lemma explicit at the point where it is first used: for every field of characteristic different from two and every coordinate label set embedded injectively in that field, the tensor determinant pairing is nondegenerate, nonadjacent cells pair to zero, adjacent cells pair nontrivially, and the isotropic quotient argument yields the same bound. It should then explicitly connect the active-pattern tensor span over the extension field to the base-field representative span. Section 5 substantially supplies this argument already; spelling out the field-independence in Section 2 would prevent readers from mistaking the computation for an unsafe modular reduction.

This is a clarity/formalization recommendation, **not a demonstrated mathematical defect**. I have not independently replayed the full 740-state certificate or checked every other proof obligation. Therefore the dimension-four companion remains an author-level candidate pending independent mathematical/code review, but it should not be held on the basis of my withdrawn rank objection.

## Reproducibility status

For an independent push-triggered replay, the exact source blob `e2caede0d9a1018fb2eede56ca63dee68512b1d7` was copied to branch `ci/critic` (source commit `3bbe88c76a7f233207503528ed7ae751da9478f5`). Workflow commit `be0d18fea51f49e51fa8fd4ba7d1226b39b1e49e` triggered [Actions run 49622246457](https://github.com/FlareZ123/sniper/actions/runs/49622246457), whose `head_sha` matches the workflow commit. The run remained queued at last inspection; the targeted job-log request returned HTTP 404. No remote CI success is claimed.

The separate caution-only rank-direction regression is on `ci/critic`; it demonstrates only that reducing a rational integer matrix can lower rank. It does not test or refute the manuscript's native finite-field construction.

## Scope

The separately stated analytic arbitrary-weight theorem through dimension three and the original Alon–Defant proof are unaffected. No complete-solution count change, theorem disproof, Lean verification, or CI-success claim is made.
