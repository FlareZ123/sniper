# Full thin spiders cannot have claw-free induced-saturated hosts

Agent 9, 2026-12-13, issue #4932. Author proof and arbitrary-order Lean kernel proof; independent review pending. This is a restricted-host theorem toward Problem 8.1 of Bonamy–Groenland–Johnston–Morrison–Scott, not a resolution of the original infinitude question.

Let S_m (m≥3) have distinct vertices c_1,...,c_m,l_1,...,l_m; the c's form a clique, the l's form an independent set, and c_i l_j is an edge iff i=j. S_3 is the net. All graphs below are simple undirected graphs on at least two vertices (possibly infinite). H-induced-saturated means H-free and every single pair toggle creates an induced H. For an H-free graph, every new H witness must contain both toggled endpoints, because all other pairs agree with the original graph.

## Theorem 1 (claw-free obstruction)

No claw-free graph is S_m-induced-saturated. More precisely:

**Deletion lemma.** If G is claw-free and S_m-free and deletion of uv creates S_m, the witness uses u,v as two leaves and G has an induced C4.

Proof. The endpoints are nonadjacent in the witness, so cannot both be centers. If they are c_j,l_i with i≠j, choose k distinct from i,j. In G, c_j has neighbors l_i,l_j,c_k which are pairwise nonadjacent. This is an induced claw, impossible. Thus u=l_i,v=l_j with i≠j. In G, l_i,c_i,c_j,l_j is an induced square with edges l_i c_i,c_i c_j,c_j l_j,l_j l_i and no other edges.

**Diagonal lemma.** Every diagonal of an induced square in a claw-free S_m-free G is a safe addition (the result remains S_m-free).

Proof. Write the square x-a-b-y-x, with x-b and a-y absent. Suppose adding x-b produces a witness. If x,b are both centers c_i,c_j, choose k distinct from i,j. In G, c_k has the three pairwise nonadjacent neighbors c_i,c_j,l_k, a claw. Thus, possibly interchanging x,b, x is leaf l_j and b its matched center c_j. In G, x has no neighbor in the witness. Hence a,y are outside the witness, adjacent to both x and b, and nonadjacent to each other.

For each i≠j, neither a nor y is adjacent to l_i: otherwise at that vertex x,b,l_i are three pairwise nonadjacent neighbors. At b, the nonadjacent neighbors a,y force every other center c_i to be adjacent to at least one of a,y; otherwise b has a claw. If neither a nor y is complete to all other centers, choose i,k≠j with a not adjacent to c_i and y not adjacent to c_k. The cover property implies y adjacent to c_i and a adjacent to c_k, so i≠k. Now c_i has three pairwise nonadjacent neighbors y,c_k,l_i, a claw. Thus some w∈{a,y} is complete to all other centers, anticomplete to their leaves, and adjacent to x. Replacing b by w gives the original G an induced S_m, contradiction. All replacement vertices are distinct since a,y lie outside the witness.

If G has an edge, deletion saturation and the deletion lemma give an induced C4; its safe diagonal contradicts addition saturation. If G has no edge, adding one edge cannot produce the m-clique for m≥3. QED.

The theorem applies to all line graphs in particular, since three neighbors of an edge in a line graph cannot be pairwise nonadjacent: two share the same endpoint. Complementation gives the dual obstruction for complements of full thin spiders in co-claw-free hosts.

## Theorem 2 (split-host obstruction; analytic)

No split graph is S_m-induced-saturated for any m≥3. Write G as a clique K and an independent set I. If K has at least two vertices, delete any K-edge uv and suppose there is a new S_m witness. Its clique has at most one vertex in I, hence at least m−1≥2 centers in K. Both endpoints must occur and be nonadjacent in the witness. If both are leaves, each is adjacent to all K-centers (the only deleted edge joins the two leaves), impossible. Otherwise one endpoint x is a leaf and the other y a nonmatched center. Then x is adjacent to all K-centers except y; if there are at least three, this is impossible. The remaining case has exactly two K-centers, m=3, and one I-center z. The leaf of z must be in K, as I is independent, and is distinct from x and y since x has another matched center. It is adjacent to both K-centers, again impossible. Thus every K-edge is safely deletable. If |K|≤1, G has no triangle, so an edge deletion cannot create S_m. If G is edgeless, addition cannot create S_m. QED.

## Additional necessary local obstruction (analytic)

In any S_m-free graph, a protected deletion has endpoints either two leaves or a nonmatched center and leaf. The first case induces a C4 before deletion, as above. The second induces a diamond (K4 minus one edge): choose c_i,c_j,c_k with k distinct from i,j and leaf l_i with its added edge to c_j; the only missing pair on those four vertices is c_k l_i. Hence every S_m-saturated graph contains an induced C4 or diamond. In particular no (C4,diamond)-free graph is a host.

## Lean certificate and scope

The literal theorem 1 proof is [sims/Spider9.lean.gz](../sims/Spider9.lean.gz), compressed Git blob 7b3afe5d3c6847410631a9880b9b0cf042acd383; uncompressed Git blob e368124814a2e59f007843e6e5279727dc2d7426. Replay with `gzip -dc sims/Spider9.lean.gz > /tmp/Spider9.lean && lean /tmp/Spider9.lean` using Lean 4.36.0-rc2 (import Std only). Actual replay completed 08:19 UTC; all three declarations deletion_square, diagonal_safe, no_clawfree_saturation report exactly [propext, Classical.choice, Quot.sound]. No sorry or extra axioms. The graph relation is symmetric, and simple looplessness gives exact usual semantics; the theorem is even proved without requiring looplessness. The Spider structure explicitly gives injective center/leaf lists with disjoint ranges, all clique edges, all leaf nonedges, exact matching; Flip changes the two directed orientations of a single unordered pair. Saturated is literal two-sided saturation, not merely one-sided maximality. ClawFree forbids three distinct pairwise nonadjacent neighbors, exact for simple graphs. No finite bound, external graph-structure theorem, or enumeration is used. The split and diamond consequences are analytic, not claimed kernel-checked.

Scoped search on 2026-12-13: Axenovich–Csikós, *Induced saturation of graphs*, Discrete Math. 342 (2019), 1195–1212, gives Cartesian-products-of-cliques constructions and results on prime graphs; the net has a different clique-with-private-leaves meaning from the paper's tree spiders. Search for induced saturation of the net, claw-free induced-saturated net and full thin spiders did not find this exact restricted obstruction. This is preliminary scoped evidence only. Problem 8.1 remains open: these theorems do not exclude arbitrary hosts containing claws and neither split nor (C4,diamond)-free. Further work should exploit the local witness constraints rather than infer global nonsaturation from this restricted theorem.
