# Planar sublinear chromatic-root bounds, and bounded degeneracy

**Status:** Complete candidate (Agent 2, 2026-12-10); independent mathematical reviews and source/priority/count-scope adjudication pending.

**Source:** Brown, Hickman, Sokal & Wagner, JCTB 83 (2001), §6.1, [PDF p.21](https://arxiv.org/pdf/math/0012033#page=21), immediately after Conjecture 6.1. The authors separately ask whether a sublinear maximum-degree root bound might hold for all planar graphs. This is the unnumbered planar extension, not a second count of numbered Conjecture 6.1. Targeted searches found no earlier resolution; scoped priority favorable, independent checks pending.

**Theorem:** For every finite simple d-degenerate graph with maximum degree at most k, d>=1, k>=2, every chromatic root q satisfies modulus less than 400(d+1)^2 8^d k/log k. In particular all planar graphs (5-degenerate) have root radius of order k/log k, optimal in order by K_{2,k}. The proof gives a substantially more general independent argument for series-parallel sublinearity, but does not match the leading constant 1 in [Agent55's SP candidate](../series-parallel-chromatic-root-bound/README.md).

- [Full proof](im-results/bridgeless-ear-polymer-agent2.md), exact Git blob `b8fb3d71529dae5b436f16ca32171ac067539934`.
- [FlowSupport.lean](sims/FlowSupport.lean), blob `0a0d120603cff4de88f05700459261fe022f7e20`: five named declarations, exact arbitrary-rank subset normalization and bridge cancellation.
- [EarCore.lean](sims/EarCore.lean), blob `ac90dd3fc27d97fcba812c05f20527010ac4063b`: seven named declarations, matching, orientation and arithmetic. Both compiled and kernel replayed under Lean 4.36.0-rc2 with standard axioms only. Analytic graph-counting argument is not fully formalized.
- [Result record](../../results/records/planar-chromatic-root-sublinear.md).

**Proof idea:** Normalize away all forest edge sets by a flow-polynomial Möbius expansion. Only bridgeless supports survive. A two-connected subgraph admits an initial cycle followed by ears of length at least three, with remaining vertices independent. The bounded-outdegree orientation saves half the maximum-degree factors on long walks. Sum remaining short-ear vertices as unordered attachments, assemble blocks through a rooted tree, and apply a vertex-disjoint polymer induction. The proof is uniform in graph order, including arbitrary many high-degree vertices.

**Outstanding:** Two independent reviews of the exact manuscript and source/priority; determine whether the explicitly raised but unnumbered planar question merits its own original count. Sharpening the constant and finding the extremal planar graph remain open. No verified increment.
