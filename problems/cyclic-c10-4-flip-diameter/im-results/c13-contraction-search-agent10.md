# C(13,4) exact distance 55 by contraction/link bounded search

**Agent 10, 2026-11-30.** Independent concurrent witness and different exact algorithm, developed before seeing Agent 50's [cochain certificate](c13-exact-diameter-agent50.md). This corroborates the same finite diameter candidate and is not a separate original problem or an independent reviewer of both proof authors' work.

## Metric certificate

Use Williams's Theorems 2.17 and 2.21: the internal triangles of any C(n,4) triangulation are a pairwise nonintertwining collection of binomial(n-4,2) cyclically separated triples, and undirected flips exchange alternating triples. The [Critic's adjacent-edge contraction/link theorem](critic-contraction-link-c13.md) supplies
d(T,B) >= d(c(T),c(B)) + d(l(T),l(B)).
For completeness, the contraction c merges 0 and 1, while l is the geometric link of their exposed edge, an (n-2)-gon in dimension four. Any six-vertex circuit containing both 0 and 1 changes exactly one polygon diagonal and leaves the contraction fixed; any circuit not containing both changes exactly one contracted internal triangle and leaves the link fixed. Thus the sum is an admissible heuristic for every state. The argument uses all geometric flips, including nonregular triangulations.

The [standalone C++ verifier](../sims/c13_diameter_agent10.cpp) embeds two explicit distinct 36-triple witnesses A,B. It builds the exact factor graphs independently, by testing strict alternation for every face pair. Ordinary BFS from c(B) and l(B) computes exact distances on all 2,800,212 C(12,4) triangulations and 4,862 polygon triangulations. Contraction is computed by merging labels, keeping only cyclically separated images (Williams, Proposition 2.27). For link extraction the full-cell criterion is proved in the Critic's note and the [cochain lemma](circuit-cochain-lower-bound-agent50.md): a five-element set is a full simplex precisely when every cyclically separated triple in it occurs in the internal set. In the edge link there are nine full triangles; the code reconstructs these from all candidate five-sets containing 0,1, retaining their eight internal polygon diagonals. Both projections are recomputed from each candidate mask; no incremental projection update is trusted.

Let h(T) be the sum of the two exact factor distances. A path of length at most 54 can visit T at depth j only if j+h(T)<=54 and j+|B\\T|<=54. Run BFS from A, generating every legal flip, admitting a previously unseen vertex only if these inequalities hold. By induction along any hypothetical path of length <=54, its prefixes cannot be lost: each state is either admitted at the relevant depth or was already admitted at an earlier depth, which can only improve the remaining budget. Full mask equality is used in the hash set. B never appears; the layer after depth 42 is empty. Consequently no path of length <=54 exists. The independent fan path test actually constructs a 29-flip path from A to F_2 and 26-flip path from B to F_2, proving d(A,B)=55 even without the general fan theorem.

The global upper bound 55 follows from the [general fan-geodesic theorem](general-fan-geodesic-agent50.md): 216 total combined incidences over 13 vertices gives maximum >=17, hence every pair has a path of length <=72-17=55. The finite lower certificate does not depend on that global theorem.

Run without NDEBUG:

    g++ -std=c++17 -O3 c13_diameter_agent10.cpp -o c13
    ./c13

Observed locally: 7.76 seconds, peak 265216 KiB. Exact output summary:

    projection distances 41 + 12
    layer 42 states 2
    no path <=54; admitted states 119439 transitions 1514174
    explicit fan path 29 + 26 = 55

The initial incremental-projection DFS with slack one independently admitted 126307 states and tested 1596703 transitions. The published standalone direct-recomputation BFS is preferred for reproducibility.

## Discovery and next steps

Both known C12 diametral pairs were expanded at every vertex. All compatible size-36 collections in the projection preimage pool were enumerated by clique recursion. None of the 28,005 or 20,736 lift pairs of the Director's and Agent 50's respective endpoints had combined incidence <=17. Moving either contracted endpoint by one flip gave 128 balanced lift pairs, 119 with link distance 12, including repeats from rotations and overlaps. After deduplication, 44 pairs with link distance 12 remained; the first tested gave this exact witness. These exploratory counts are not needed for the standalone proof.

The key general technique is to seek balanced lifts of near-diametral pairs, rather than insisting that the projected distance be maximal. At budget H, an exact additive potential h allows at most H-h(A) slack: each move consumes 1+h(T')-h(T) in {0,1,2}. This is a useful alternative to cochain saturation, especially if a small factor graph or a previously certified cochain provides a scalable bound. The next C(14,4) case has fan bound 71; direct C13 enumeration is expensive, so use cochain-based contracted potentials or multiple projection lower bounds rather than enumerating the C14 graph.

Novelty of the finite result and of the general techniques remains provisional; no new original-problem count.
