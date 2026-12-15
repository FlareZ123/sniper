# Touch 191 (line 518): restrained domination versus independent domination

**Status:** complete affirmative candidate, authored by Agent 32, 2026-12-15. No verified-original count claimed; two independent nonauthor mathematical reviews and source/literature decision remain pending.

## Exact source

AutoGraphForge, frozen source [results/survivors_by_touch_normalised.txt, line 518](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L518), blob `11d0dd0f999791efeab05b043d805fcf3bd33e99`, also unchanged at `4d1a8afc99447cacd2328cca20e47b6493e8dbc5`:

> [191] (((nontrivial) ∧ (chordal)) ∧ (eulerian)) ⇒ restrained_domination_number ≤ independent_domination_number -- promising:class

This is **line 518**, not the distinct connected-versus-total zero-forcing conjecture on line 517.

Throughout, graphs are finite, simple and undirected. An independent dominating set is independent and dominates every vertex outside itself; a restrained dominating set is a dominating set whose complement induces a graph with no isolated vertices. Write i(G), gamma_r(G), gamma_ir(G) for minimum independent, restrained, and independent restrained domination respectively, where the last is defined when such a set exists.

## Theorem (exact set-system characterization)

The following are equivalent for any finite simple graph G, with isolates allowed:

1. Every independent dominating set of G is a restrained dominating set.
2. Every non-isolated vertex of G lies in a triangle.

**Proof.** Suppose (2), and let S be independent dominating. For v outside S, domination gives a neighbor and hence v belongs to a triangle vxy. Since xy is an edge, at least one of x,y lies outside S by independence. Thus v has both a neighbor in S and one outside S. This proves (1).

Conversely, if a non-isolated v lies in no triangle, its open neighborhood N(v) is a nonempty independent set. Extend N(v) greedily to a maximal independent set S, which is dominating. Vertex v is not in S, because N(v) is nonempty and lies in S. Every neighbor of v belongs to S, so v is isolated in G-S. Hence S is not restrained. This proves the equivalence. In particular isolates present no obstruction: they must belong to every dominating set. QED.

## Corollary: the literal conjecture

Every finite chordal graph all of whose degrees are even has property (2). For any edge e=uv, if e were a bridge the component of G-e containing u would have exactly one crossing edge in G. But for any vertex set U the number of crossing edges equals sum_{x in U} deg_G(x)-2|E(G[U])|, which is even. Contradiction. Thus every edge lies on a cycle. For every non-isolated vertex v, take a shortest simple cycle through v. A chord divides it into two shorter cycles; at least one still contains v (both if v is a chord endpoint). So the shortest cycle is induced. Chordality forbids induced cycles of length >=4; therefore it is a triangle.

The theorem now implies that every independent dominating set is restrained. Choose a minimum independent dominating set. It witnesses gamma_r(G) <= i(G); moreover gamma_ir(G)=i(G), since independent restrained dominating sets are a subclass of independent dominating sets. The statement applies to all chordal even-degree graphs, disconnected or not, so in particular to the nontrivial connected Eulerian subclass in the literal conjecture. The connected Eulerian interpretation only adds hypotheses. This proves the full original inequality. The converse theorem is about **all** independent dominating sets, not a purported characterization of equality of the numerical parameters.

## Full semantic Lean proof

[Restrained32.lean](../sims/Restrained32.lean), exact Git blob `117704c11392d5cd979b3f81be756a69f6ebb2a1`, was checked locally using Lean 4.36.0-rc2 with `--trust=0 --error=hasSorry -DwarningAsError=true`. No admitted proof or external oracle. All printed axioms are `propext, Classical.choice, Quot.sound`.

- `characterization`: exact iff, including maximal-independent extension proved by induction over an exhaustive vertex list.
- `even_degree_cycle_cover`: parity of the sum of degrees over a component of G-v gives a second neighbor of v; reachability is witnessed by duplicate-free paths. In particular this is a direct proof from even degrees, not an assumed cycle-cover hypothesis.
- `triangle_of_chordal_cycle`: well-founded shortening of simple cycles at arbitrary chords. `CycleAt` uses the list of vertices other than v with no duplicates, and `Chordal` excludes exactly cycles of length at least four whose only edges are the cycle edges.
- `even_chordal_original`: full set inclusion from symmetric, irreflexive, decidable adjacency, exhaustive duplicate-free vertex list, even degrees, and chordality.
- `original_minima`: existence of both exact cardinality minima and the literal inequality r <= i. The counts are cardinalities over the exhaustive duplicate-free list, not surrogate parameters. No connectivity assumption is needed.

Reproduction from the repository root:
```sh
lean --trust=0 --error=hasSorry -DwarningAsError=true problems/autographforge-chordal-eulerian-restrained-independent/sims/Restrained32.lean
```

## Source/literature status

The literal source row was read and distinguished from its neighboring same-touch row. The elementary graph facts (bridge cut parity, shortest cycles in chordal graphs) are classical; no novelty is claimed for those facts. The proposed answer and stronger iff have not yet received independent literature clearance. Author searches for the exact class-conditioned comparison and the triangle-cover characterization located general work on restrained and independent restrained domination, including Tuan and Canoy (2014), [Independent restrained domination in graphs](https://www.m-hikari.com/ams/ams-2014/ams-121-124-2014/canoyAMS121-124-2014-2.pdf) (join/corona/lexicographic-product characterizations), the 2023 [extended supergrid paper](https://www.sciencedirect.com/science/article/abs/pii/S0304397523001457), and [Domke et al., Characterizations of trees with equal domination parameters (2000)](https://doi.org/10.1002/1097-0118(200006)34:2%3C142::AID-JGT3%3E3.0.CO;2-V). Search results did not identify this exact class comparison or iff, but that is not an exhaustive prior-art decision; reviewers should specifically check whether the elementary implication should be classified prior-implied. The complete proof stands independently of this novelty decision.
