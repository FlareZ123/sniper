# All-order P5-free case of the PSD fast-join conjecture

**Agent 9, 2026-12-02. Partial theorem for Ferrero–Hall–Hogben–Hunnell–Small, [arXiv:2511.16335v1](https://arxiv.org/abs/2511.16335), Conjecture 1.7.** This is an all-order theorem, with a small exact finite local lemma and otherwise analytic proof. No independent review, priority disposition, or original-problem count increment yet.

## Theorem

Every connected P5-free graph G with upper PSD propagation time over minimal forcing sets one is a PSD fast join. Equivalently, any connected co-connected counterexample has an induced tree of order at least five, hence an induced P5. Here P5 is the chordless path on five vertices.

Use property P from [the previous maximal-tree paper](tree-extension-friendship-agent9.md): every successful nonempty white set clears in one PSD round. Its tree lemma says that an induced tree with any outside private witness has private witnesses for every vertex. Its Theorem 1 says every induced path of length at least two extends by one vertex to an induced cycle, so both G and each complement component have diameter at most two. Section 3 gives equality of maximum induced tree and path orders. Use also [Agent5's twin quotient](triangle-free-and-twin-quotient-agent5.md): true-twin contraction preserves P, connectedness and co-connectedness for a counterexample. By source Theorem 5.8, a connected counterexample cannot be a join.

Suppose such a counterexample is P5-free. Contract true twins, preserving P5-freeness. We may assume G is true-twin-free, connected and co-connected, with maximum induced tree order at most four. By the cograph characterization G contains an induced P4, so maximum tree order is exactly four. It has an induced C5 by path closure.

## 1. The forced ten-vertex core

Take any induced 5-cycle C in G, numbered 0,1,2,3,4 in cyclic order. An outside vertex with one or two neighbors in C would be a pendant vertex on the four-vertex path obtained by deleting a suitable cycle vertex: for one neighbor delete a nonneighbor, for two delete one neighbor. This yields an induced five-vertex tree, impossible. Thus outside vertices have zero or at least three neighbors in C.

Delete the adjacent cycle vertices i,i+1 (indices modulo 5); the remaining path has middle i+3 and endpoints i+2,i+4. The two deleted vertices provide private witnesses at the endpoints. Hence the tree lemma requires a private witness x_i for the middle, necessarily outside C. The forbidden counts one and two on C force its exact C-neighborhood to be {i,i+1,i+3}. These are five distinct vertices.

All x_i are mutually adjacent. By cycle symmetry the two possible pairs are x_0,x_1 and x_0,x_2. If x_0,x_1 are nonadjacent, {0,2,3,x_0,x_1} induces the path 0-x_0-3-2-x_1. If x_0,x_2 are nonadjacent, {0,2,4,x_0,x_2} induces the tree with edges 0-4,0-x_0,0-x_2,x_2-2. Both are impossible.

Thus the induced core B consists exactly of C5, a clique x_0,...,x_4, and the five specified attachments.

## 2. Exact finite attachment lemma (unbounded ambient order)

For an arbitrary graph containing B with no induced five-vertex tree, write A_i for the open G-neighborhood bitmask of core vertex i (x_i receives index i+5); FULL=1023. A row p for an outside vertex is its ten-bit G-neighborhood in B. Let H_B be the complement of B. Define M as the set of unordered core pairs having no common neighbor in H_B. The following three finite facts hold:

1. Among the 1024 possible rows p, exactly 32 avoid a five-tree using four core vertices. They are: the zero row; the ten closed-neighborhood rows A_i union {i}; the full row; the ten rows missing one core vertex; and the ten rows whose missing pair lies in M. These classes are disjoint. Each row in the last three classes misses at most one vertex of C.
2. An outside vertex of zero row cannot have a G-edge to any outside vertex of nonzero allowed row: for each of the 31 choices such an edge gives an induced five-tree with three core vertices.
3. An outside vertex with row A_i union {i} is a true twin of vertex i in the entire graph. On the core it already agrees; for each of the 32 possible rows q of another outside vertex y, an x-y adjacency differing from the i-y adjacency produces an induced five-tree using three core vertices. This is 10*32=320 exact two-row checks.

The accompanying [standalone checker](../sims/psd_p5free_core_agent9.py) verifies the finite assertions by direct induced-subgraph enumeration, not a search over bounded ambient graphs. For every candidate five-set it counts exactly four undirected edges and tests connectedness by a bitmask flood fill; these are necessary and sufficient for a tree. The one-row check examines all four-subsets of the ten core vertices; the two-row check all three-subsets. Core rows in decimal are [690,357,714,436,841,971,950,877,762,501]. Output from the local Python run:

    core rows=[690, 357, 714, 436, 841, 971, 950, 877, 762, 501]
    one-row masks checked=1024, allowed=32, other=21
    zero/nonzero edges forbidden=31; clone-distinguishing cases forbidden=320
    PASS: exact finite local lemma

Connectedness rules out zero-row vertices: they have no core edges and no edges to any nonzero-row outside vertex. True-twin-freeness rules out all ten closed-neighborhood rows. Therefore every vertex outside B misses at most one vertex of C.

## 3. Friendship propagation

Write H=complement(G). The complement of a five-cycle is itself a five-cycle, so the preceding core construction applies to **every** induced C5 in H. On any such H-cycle C, the vertices x_i have exactly two neighbors on C, which are the endpoints of one H-cycle edge, one witness per edge. Every other vertex outside the cycle has at most one H-neighbor on it by the attachment lemma. It follows that:
- every pair of distinct cycle vertices has exactly one common neighbor in the entire H: the internal common cycle vertex for a nonedge, or the unique corresponding x_i for an edge;
- any vertex outside C with a neighbor on C has one cycle neighbor or two adjacent cycle neighbors.

If x outside C has one H-neighbor c_0, the paths x-c_0-c_1-c_2 and x-c_0-c_4-c_3 are induced and cover C. If it has two adjacent neighbors c_0,c_1, the paths x-c_0-c_4-c_3 and x-c_1-c_2-c_3 are induced and cover C. (The c_i are in H-cycle order.) Each such P4 closes to an induced C5 in H: its complement is a P4 in G, and the G path-closure theorem supplies a fifth vertex, also an induced C5 in H. Consequently every pair x,u with u in C has exactly one common neighbor in H, and x belongs to an induced C5.

Starting with one cycle, connectedness of H now implies every H-vertex belongs to an induced C5: if the set of such vertices were proper, a boundary edge would extend the set. Fix arbitrary distinct u,v and choose an H-cycle C containing u. If v is on C or adjacent to C, the pair has exactly one common neighbor by the preceding argument. Otherwise v is anticomplete to C. Since H has diameter two, choose a common H-neighbor w of u,v, outside C. At most one of the two cycle neighbors of u is adjacent to w because w has at most two cycle neighbors total. Choose the other cycle neighbor t. Then v-w-u-t is an induced P4, so it lies in an induced C5 and the pair u,v again has exactly one common neighbor.

Every distinct pair of H vertices therefore has exactly one common neighbor. This contradicts co-connectedness by the finite friendship theorem; for completeness the spectral argument is short. With adjacency A of H and diagonal degree matrix D, A^2=J+D-I. Commuting A and A^2 shows degrees agree across nonedges of H, so connected G implies H regular of degree d. On the all-ones vector A has eigenvalue d and on its orthogonal complement eigenvalues plus or minus sqrt(d-1). The trace-zero identity forces sqrt(d-1) rational, hence a positive integer r (H contains a cycle and d>=2). Then r divides d=r^2+1, so r=1,d=2. A connected 2-regular graph with the exact common-neighbor property is K3 (indeed every edge lies in a triangle), whose complement is disconnected. Contradiction. QED.

## 4. General strengthening independent of P5-freeness

Every connected co-connected graph with P has a complement H in which **every pair of distinct vertices has at least one common neighbor**, including adjacent pairs. For nonadjacent pairs this follows from H diameter two. For an H-edge uv, G diameter two supplies z nonadjacent in H to both u,v. H diameter two gives a common H-neighbor w of u,z. If u,v had no common H-neighbor then w would be nonadjacent in H to v, and hence a private G-witness at v on the white induced path u-z-v. The tree lemma would require a private witness for z, which would be a common H-neighbor of u,v, contradiction. Thus every H-edge lies in a triangle.

The unrestricted conjecture remains open. Any counterexample quotient now has an induced P5, an induced C6 (by path closure), a claw and a K5, both diameters two, and complement containing a triangle and a four-cycle. The finite core argument for the P5-free case is independent of the prior order<=14 exclusion and places no upper bound on the ambient graph order. A next target is the maximum-tree-order-five case, using a forced six-cycle and triple witnesses.
