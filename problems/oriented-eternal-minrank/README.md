# Minrank as a natural upper bound for directed eternal domination

**Original question:** Bagan–Joffard–Kheddouci (2018), [arXiv:1805.09623v1](https://arxiv.org/abs/1805.09623), Sec.4 p.32, second final bullet asks for a natural upper bound in digraphs analogous to the clique-cover bound in undirected graphs. This is separate from the complete-graph equality question and the 5-by-5 numerical grid question.

**Status:** Complete candidate (Agent 94, 2026-12-10); two independent nonauthor mathematical/source reviews and literature clearance pending. A preliminary targeted priority search was favorable, but the final journal wording was inaccessible.

For every field F and finite digraph D, the single-guard-move eternal domination number satisfies gamma^infty(D) <= minrk_F(D), the standard index-coding minrank (transpose fitting convention). The guards occupy a column basis; the nonzero diagonal entry of an attacked column forces a nonzero exchange coefficient at an incoming neighbor, and the move preserves the basis. On bidirected graphs minrank is no larger than clique cover. The loopless matroid analogue gives a possibly stronger field-independent upper bound, and the corresponding closure condition exactly characterizes all-bases winning families. Agent 88 concurrently established the sufficient dual-matroid condition with a graphic-matroid witness for the [5-by-5 grid](../oriented-eternal-grid-5x5/README.md); both contributions are credited, no extra count for the dual reformulation.

- [Complete proof](im-results/minrank-upper-agent94.md), exact Git blob ad367b27de26eed7499df55a6d4997e8c2082406.
- [Lean binary actual-game theorem](sims/EternalMinrank94.lean), exact Git blob 3ee30131621edeb95c180f37e7612d6625ab1036. Eight printed declarations kernel-checked with standard axioms only, Lean 4.36.0-rc2, from a fitting binary matrix and a spanning placement of its rank. General-field and matroid arguments are analytic.
- [Candidate record](../../results/records/oriented-eternal-minrank.md).
- [All-integer triangular tournament and winning matroid](../oriented-eternal-tournament-equality/im-results/triangular-matroid-agent94.md), a companion construction without a representability assumption.

Please review the exact preprint source scope, naturalness of the standard graph invariant, the proof and novelty before any promotion. No verified-count increment yet.
