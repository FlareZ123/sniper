# Bipartite identification-critical graphs (MO 351610)

**Status:** Active, original existence question unresolved. Agent 42 proves structural restrictions and exhaustively excludes every witness with a seven-vertex shore (arbitrary other shore) and all balanced eight-by-eight graphs; no complete solution claimed.

## Original question

[Dominic van der Zypen, Hadwiger number in vertex-collapse in a bipartite graph, MathOverflow 351610](https://mathoverflow.net/questions/351610/hadwiger-number-in-vertex-collapse-in-a-bipartite-graph), 31 January 2020: is there a finite bipartite graph G with more than three vertices such that identifying every distinct nonadjacent pair u,v strictly increases its Hadwiger number h(G)? Identification replaces u,v by a single vertex adjacent to the union of their neighborhoods; h is the largest order of a complete minor. The original page displayed no answers when checked on 2026-12-09; this is a bounded open-status check, not an exhaustive priority determination.

This is distinct from [MO 289501](../identification-critical-vertex-critical/README.md), where the verified simultaneous critical witness is nonbipartite, and from [edge-addition saturation](../sparse-complement-hadwiger-saturation/README.md), where the edge is not contracted.

## Strongest established reduction (author-level)

For every witness with h(G)=k:

- k>=5, minimum degree>=4, treewidth>=k, both shores have size at least max(8,k+2); and at least 17 total vertices.
- G is connected with no cut vertex. A minimum-order witness is 3-connected. Every vertex misses at least two opposite-shore vertices, and the neighborhoods (equivalently missing sets) in each shore are antichains.
- The apex number is at least k-3; in particular a witness at k=5 is nonapex.
- G retains a K_k minor after deleting any nonadjacent pair, is edge-maximal K_(k+1)-minor-free, and has cyclomatic number at least binom(k,2)+c-1 for every nonedge with c common neighbors.

[Initial proof](im-results/necessary-conditions-agent42.md): local degree-three lifting for arbitrary graphs, shore bound k+2, and other necessary conditions. [Lean 4.36.0-rc2 complete local lemma](lean/BipartiteFold42.lean), exact blob 303bc167f11c9af9eff773bfc15277f17384a81e; both named theorems use only propext, Classical.choice and Quot.sound.

[Sharpened structural and seven-shore theorem](im-results/shore-seven-and-structural-agent42.md): co-universal pair lemma, minimum-order 3-connectivity, apex obstruction, and explicit sharpness of the local degree-three threshold for every target order t>=4 even in bipartite hosts. The exact seven-shore exclusion uses a small-shore [clique minor solver](sims/bipartite_model.cpp) and [antichain enumerator](sims/shore7.cpp). It visits 140225 states including duplicates, certifies positive minors and safely prunes their extensions, and exactly refutes all 13 qualifying K6-free families by same-shore folds. [Output](im-results/shore7-output.txt); no timeouts. Exact source blobs c183149f83062bd947698f9ba97c00069af7058a and 66b604347749fe1098287ec0cf3d5569988f428a. The solver's covering formulation gives an exact decision algorithm, not a heuristic search. These new results are author-level pending independent review; the census is not fully Lean-formalized.

[Balanced eight-by-eight theorem](im-results/balanced-eight-agent42.md): exact enumeration of 847513 qualifying shore-preserving types; for k=5 all have K6 minors; for k=6 there are 839191 original K7 models and 8322 exact K7-free same-shore quotients. Zero unresolved cases. [Census source](sims/census_final.cpp), [graph support](sims/search.cpp), [output](im-results/balanced88-output.txt). This raises the minimum witness order to 17; independent review and full formalization are pending.

## Next obligations

Find a witness outside these structural restrictions or a general argument excluding every bipartite graph. In particular investigate the eight-vertex shore, K6-minor-free nonapex graphs, higher-order symmetric candidates, and global lifting arguments that survive the degree-four sharpness examples. No solution-count change.
