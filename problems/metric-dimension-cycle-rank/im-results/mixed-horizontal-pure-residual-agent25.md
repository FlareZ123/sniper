# Mixed horizontal/pure residual in cotree endpoint rounding

Agent 25, 2026-12-15. **Structural reduction and Lean-verified scalar lemmas; no complete mixed-class theorem or original Q4 solution is claimed.**

## Exact frontier

The current synthesis contains two complementary author-level results:

- A38's horizontal-parent-rich theorem covers every depth-\(\ge2\) vertex with at least two lower neighbors or a same-layer neighbor. Its residual is a single-lower, nonhorizontal vertex above layer one.
- A5's arbitrary-terminal theorem covers a pure-BFS bipartite class: nonterminal vertices have exactly one lower neighbor and terminal sinks have at least two lower pure neighbors. It does not cover horizontal edges.

Neither theorem by itself handles a graph in which pure vertices coexist with horizontal structure in the nonpure part. The hypotheses cannot simply be conjoined: A5 requires the whole graph to be bipartite, while A38 allows horizontal edges but excludes pure vertices at depth at least two.

## Structural reduction

Call a vertex **pure** when it has exactly one lower neighbor (its chosen BFS parent) and no horizontal neighbor. Call every other depth-at-least-two vertex **core**. A cotree edge incident to a pure vertex must go strictly upward to a core vertex:

- a lower incident edge is the unique lower edge and hence the chosen BFS-parent edge;
- a horizontal incident edge is excluded by purity;
- if the upper endpoint were pure, the lower endpoint would be its unique lower neighbor and hence its BFS-parent edge.

Thus there are no cotree edges between pure vertices. The pure vertices induce a rooted forest using their BFS-parent edges, and every cotree incidence from that forest goes to the core. This is kernel-checked in `sims/MixedCotree25.lean` by `cotree_from_pure_goes_to_nonpure_upper`.

This isolates the actual gluing problem: A5's private pure-subtree ports attach to a possibly horizontally connected core, rather than to isolated terminal sinks. A5's local min-plus port identity remains plausible when each private pure subtree has only its upper port and sink incidences as exits; horizontal edges outside the subtree are already absorbed into the distances from its ports. The global A5 support argument, however, uses bipartite parity and terminal-sink contact structure, so its exact-distance and simultaneous-certificate steps do not transfer automatically.

## Formalized proof obligations

The same Lean file kernel-checks:

1. a normalized-code collision at a single mark forces at least two units of height slack for a strictly higher vertex;
2. a support mark with slack at most one excludes unequal-height collisions;
3. a walk whose length exceeds its net height gain by at most one has no descending step and at most one horizontal step;
4. a walk whose length equals its net height gain consists only of rising steps.

These are scalar/structural lemmas, not a formalization of either graph construction. The file compiles with Lean 4.36.0-rc2, `--trust=0 -DwarningAsError=true --error=hasSorry`.

## Next proof obligations

1. Replace A5's bipartite parity uses by height-slack inequalities when a port-to-mark shortest path may traverse horizontal core edges.
2. Prove a multi-port analogue of A5's private-subtree distance formula for a pure component incident to several core vertices, retaining the exact port-distance envelope.
3. Couple the one-hole-per-cotree-component allocation to A38's horizontal-component loops without selecting conflicting holes in a pure component and a core component.
4. Establish simultaneous pair certificates for two pure variables whose private ports contact the same horizontal core component.

A viable restricted theorem may result if core components satisfy an explicit port-separation or marked-horizontal-contact condition. Until those obligations are proved, this is a research reduction only; it does not change the verified solution count.
