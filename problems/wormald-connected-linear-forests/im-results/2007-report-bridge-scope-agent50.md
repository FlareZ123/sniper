# Bridge scope of the accessible 2007 LIFO report

**Date checked:** 2026-11-30. **Classification:** source-derived theorem scope plus a short deduction; not an exhaustive priority claim.

## Exact problem and accessible report

The accessible source is J.-L. Fouquet, H. Thuillier, J.-M. Vanherpe and A. P. Wojda, *On linear arboricity of cubic graphs*, LIFO Research Report RR-2007-13 (20 June 2007), [original PDF](https://www.univ-orleans.fr/lifo/prodsci/rapports/RR/RR2007/RR-2007-13.pdf). Its Section 5, p. 17, states Wormald's Conjecture 5.1: for a cubic graph with |V(G)| ≡ 0 (mod 4), partition E(G) into two isomorphic linear forests.

This is **not** the separate report RR-2007-11 cited as reference [15] in RR-2007-13, and neither should be conflated with the journal article J.-L. Fouquet et al., *On isomorphic linear partitions in cubic graphs*, *Discrete Mathematics* 309 (2009), 6425–6433, DOI [10.1016/j.disc.2008.10.017](https://doi.org/10.1016/j.disc.2008.10.017). The publisher's landing page supplies bibliographic metadata and an abstract, but its full text was inaccessible in this check. The HAL record associated with the journal article (HAL-00144338) was also blocked, and the direct RR-2007-11 document route could not be retrieved. RR-2007-13 itself is readable and gives the following precise summary of prior results.

## Results in RR-2007-13, Section 5

- **Theorem 5.3, p. 18** (attributed to [15]): the graph is cubic and 3-edge-colourable, has order divisible by four, and has an associated partition of a perfect matching M = M_B ∪ M_R ∪ M' with exactly two edges in M'. Conclusion: an isomorphic linear partition.
- **Theorem 5.5, p. 18** (attributed to [15]): the graph is cubic and 3-edge-colourable, with an associated partition for which every pair of edges of M' has alternating distance at least five. Conclusion: an odd isomorphic linear partition.
- **Corollary 5.6, p. 18**: the graph is cubic, 3-edge-colourable, has order divisible by four, and has a 2-factor of triangles. Conclusion: an odd isomorphic linear partition.
- **Theorem 5.7, p. 19** (attributed to [14,15]): the graph is cubic with strong chromatic index χ_S(G)=5. For every strong 5-edge-colouring, each subgraph formed by any three colours is a disjoint union of induced K_{1,3}'s and chordless cycles; the theorem also gives explicit path-count formulae for a linear partition.
- **Corollary 5.8, p. 19**: multi-5-gons have an isomorphic linear partition. Its proof invokes the fact that their strong chromatic index is five and that their order is divisible by 20, then applies Theorem 5.7 with equal parameters.

None of these listed classes contains a bridge. For the 3-edge-colourable cases, each colour class is a perfect matching. If e is a bridge and U is either side of G-e, then 3|U| = 2|E(G[U])|+1, so |U| is odd. Every perfect matching M satisfies |U| = 2|M∩E(G[U])|+|M∩δ(U)|, and since |δ(U)|=1, it must contain e. Three disjoint colour-class perfect matchings therefore cannot exist.

There is also a useful bridge-exclusion deduction for the less obvious χ_S(G)=5 class in Theorem 5.7. Suppose e=uv is a bridge and fix a strong 5-edge-colouring. The five distinct edges incident with u or v (the bridge and the two other edges at each endpoint) are pairwise in conflict: edges on opposite sides have adjacent endpoints u,v. They consequently use all five colours. Choose one non-bridge edge f at u and one g at v, and take the three-colour subgraph on the colours of e,f,g. In this subgraph both u and v have degree exactly two, and e is still a bridge. This contradicts Theorem 5.7's stated structure: an edge in a K_{1,3} has endpoint degrees one and three, while an edge in a cycle is not a bridge. Thus every cubic graph with strong chromatic index five is bridgeless. In particular Corollary 5.8's multi-5-gons are bridgeless too.

Section 6's compatible-partition results continue to assume 3-edge-colourability (or a class already covered there). Section 7's PQ-construction (Proposition 7.5 and Corollary 7.6, pp. 25–26) is a conditional gluing operation: it transfers existing linear partitions from two input cubic graphs when specified length-three paths occur in opposite colours. It is not a theorem that supplies partitions for arbitrary bridge-containing graphs or arbitrary bridge trees.

## Consequence for the four-edge small-block theorem

The in-repository theorem applies to connected simple cubic graphs of order divisible by four whose components after bridge deletion have at most seven vertices. It genuinely includes graphs with bridges and arbitrary bridge-tree shapes. The accessible RR-2007-13 results above cover bridgeless special classes, not those bridge-containing cases. The report therefore does **not** subsume the bridge-containing portion of the small-block theorem.

This is a scoped negative comparison, not a complete novelty clearance. RR-2007-13 cites RR-2007-11 for the key isomorphic-partition theorems, and the full 2009 journal text could not be checked. The accessible metadata confirms the journal article's title, authors, venue, pages and DOI, but not its detailed theorem statements. It would be unsound to infer that RR-2007-11 or the journal article contains no additional bridge-bearing special case from the RR-2007-13 summary alone. Keep novelty provisional pending the full text or an authoritative author copy. The mathematical acceptance of the four-edge small-block theorem and its independent certificate reviews are separate from this source gate.

## Reproduction of the source-derived deduction

The only nontrivial extra deduction above is that χ_S(G)=5 excludes bridges, using the structural conclusion explicitly stated in RR-2007-13, Theorem 5.7. The proof is the five-edge conflict argument followed by the three-colour subgraph contradiction; no computational evidence is used.
