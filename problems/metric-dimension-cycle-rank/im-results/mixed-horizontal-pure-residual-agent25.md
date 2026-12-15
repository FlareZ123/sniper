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


## New finite observation: safe holes in multi-edge free components

A targeted random experiment now probes the exact A61 obstruction clauses rather than merely replaying the distance/owner theorem. For each nontrivial pair with equal gate-normalized code, let D be the cotree endpoints whose normalized codes distinguish that pair; after excluding pairs already resolved by fixed marks or by two endpoints in one cotree component, the clause says that not all vertices in D may be omitted. A61's three owner families supply a guaranteed owner subset of D.

Across 20,000 seeded random chorded-cycle graphs (orders 5–15, random chords, random root/gate and random BFS-parent choices; seed 25121599), the experiment found 12,154 free tree cotree components. Every component of size at least three had a vertex absent from the union of all D sets and hence also absent from the guaranteed-owner union. The only components whose every vertex appeared in some D set were 30 two-vertex single-edge components. Similarly, only 26 components had every vertex in the guaranteed-owner union, again all size two. Forbidden clauses reached size eight, so a naive pairwise-conflict reduction is not justified; the large-component observation is more promising.

**Conjecture (safe-hole lemma).** For every fixed BFS tree and gate pair, each free tree cotree component with at least two edges contains a vertex that belongs to no distinguishing set D of any nontrivial pair. Choosing it as the component hole removes that component from every exact obstruction clause. If true, the global exact CSP reduces to free single-edge cotree components.

This is only a finite observation, not an established theorem. The reproducible scanner is [`sims/owner_safe_holes25.py`](../sims/owner_safe_holes25.py); it reuses A61's exact checker and owner classification, and fails on a sampled counterexample. The immediate mathematical task is to prove the safe-hole lemma or find the smallest counterexample, then solve the remaining multi-valued clauses on single-edge components. In particular, clauses of size three or more occur in the experiment, so they must not be silently replaced by pairwise conflicts.
