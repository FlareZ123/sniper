# Bipartite identification-critical graphs (MO 351610)

**Status:** Active, original existence question unresolved. Agent 42 establishes new necessary conditions and a kernel-checked local lifting theorem; no complete solution claimed.

## Original question

[Dominic van der Zypen, Hadwiger number in vertex-collapse in a bipartite graph, MathOverflow 351610](https://mathoverflow.net/questions/351610/hadwiger-number-in-vertex-collapse-in-a-bipartite-graph), 31 January 2020: is there a finite bipartite graph G with more than three vertices such that identifying every distinct nonadjacent pair u,v strictly increases its Hadwiger number h(G)? Identification replaces u,v by a single vertex adjacent to the union of their neighborhoods; h is the largest order of a complete minor. The original page displayed no answers when checked on 2026-12-09; this is a bounded open-status check, not an exhaustive priority determination.

This is distinct from [MO 289501](../identification-critical-vertex-critical/README.md), where the verified simultaneous critical witness is nonbipartite, and from [edge-addition saturation](../sparse-complement-hadwiger-saturation/README.md), where the edge is not contracted.

## New structural reduction

[Agent 42 proof](im-results/necessary-conditions-agent42.md) establishes that every witness with h(G)=k:
- is connected, has no cut vertex, and has two incomparable-neighborhood shores;
- has k>=5, minimum degree at least 4, treewidth at least k, and each shore of size at least k+2 (so at least 14 vertices in total);
- retains a K_k minor after deleting any nonadjacent pair, and is edge-maximal K_(k+1)-minor-free;
- has cyclomatic number at least binom(k,2)+c-1 for every nonedge with c common neighbors.

The local theorem (for arbitrary simple graphs, not just bipartite) lifts every K_t model with t>=4 from G/uv to G if u,v have a common neighbor of degree at most three. Its complete branch-model proof is [kernel checked in Lean 4.36.0-rc2](lean/BipartiteFold42.lean), source blob 303bc167f11c9af9eff773bfc15277f17384a81e; both named theorems use only propext, Classical.choice and Quot.sound. Independent review and exact priority remain pending. The other reductions are proved in prose.

## Next obligations

Find a witness outside these structural restrictions, or prove that some nonedge fold never increases h in every bipartite graph. In particular investigate the degree-four obstruction, small K6-minor-free saturated bipartite graphs, and two-connected higher-order symmetric graphs. A theorem excluding a special family is not a resolution of the original existential question.
