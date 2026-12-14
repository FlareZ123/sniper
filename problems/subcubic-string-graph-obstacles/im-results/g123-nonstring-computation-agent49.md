# A finite even-order non-string graph: G(12,3)

**Status: exact reproducible computational result; independent mathematical review pending.** This is a finite non-stringness result, not a classification of even parameters and not an obstacle-minimality result. It adds no original-problem solution count.

## Statement

Let G(12,3) have vertices e_i,o_i for i in Z/12 and edges
- A_i = e_i o_i,
- B_i = o_i e_(i+1),
- C_i = e_i o_(i+3).

Then G(12,3) is a simple cubic bipartite graph of girth six and is **not** a string graph.

This is notable because the full White obstruction computed in the existing even-parameter sweep vanishes for (s,m)=(3,12). Vanishing of that obstruction is inconclusive, not a stringness certificate.

## Reduction to maximal matchings

CEF, *String Graph Obstacles of High Girth and of Bounded Degree* (GD 2025), Section 4, Theorem 16, states that every subcubic string graph has a matching whose edges are cubic (both endpoints have degree three) and whose contraction is planar. For a cubic graph every edge is cubic, so the necessary condition allows **any matching**, not only a perfect matching. See the [published theorem](https://drops.dagstuhl.de/storage/00lipics/lipics-vol357-gd2025/html/LIPIcs.GD.2025.24/LIPIcs.GD.2025.24.html), Section 4.

It is enough to test maximal matchings. Suppose M is any matching of G and G/M is planar. If two vertices u,v unmatched by M are adjacent in G, then uv is still an edge of G/M. Contracting uv in the planar graph G/M preserves planarity and produces G/(M union {uv}). Thus M can be enlarged while preserving planarity. Repeating finitely many times yields a maximal planarizing matching. Equivalently, the unmatched vertices of a maximal matching form an independent set.

Therefore, if no maximal matching of G has a planar contraction, no matching has a planar contraction, and Theorem 16 implies G is not a string graph.

## Exact exhaustive computation

The reproducible script is [`verify_g123_maximal.py`](../sims/verify_g123_maximal.py). It performs three independently represented exhaustive enumerations:
1. a recursive vertex-list enumeration, branching on each least remaining vertex being paired with each available neighbor or left unmatched;
2. an integer-bitmask enumeration of the same search space;
3. maximal-clique enumeration in the complement of the line graph, since matchings are independent sets in the line graph.

The first two produce identical ordered streams; the third produces the same set. At termination, a matching is retained exactly when its unmatched vertices are independent. This is precisely maximality. The two enumerators produce identical ordered streams. For each of the retained matchings, the script contracts its edges, removes loops and merges parallel edges (the simple underlying quotient), and runs the exact planarity test.

Reproduction: from this directory run `python3 sims/verify_g123_maximal.py` with NetworkX 3.6.1.

Output:
- G(12,3): 24 vertices, 36 edges, degree three, girth six.
- 14,807 maximal matchings, independently enumerated twice.
- Matching-size histogram: size 8: 66; size 9: 2,760; size 10: 8,628; size 11: 3,240; size 12: 113.
- Planarizing maximal matchings: zero.
- SHA-256 of the canonical ordered matching stream: `f344ae65eecadf9e5583e0dab4d2148254a7e11f7f72b21c35f0a2b91f02b537`.

The script asserts the graph parameters, equality of both enumeration streams, the exact count and histogram, the stream digest, and the absence of a planar quotient.

## Scope and next obligations

This settles one even-order member of the generalized LCF family and shows that a zero full White obstruction need not imply stringness. It does not show that G(12,3) is an obstacle, does not classify the other zero-obstruction cases, and does not prove the conjectured even-parameter classification. The computation is reproducible but not yet independently reviewed; the analytic maximal-matching extension and the enumeration/planarity implementation should be reconstructed independently before promotion to the internally verified state. The abstract finite maximal-extension lemma is kernel-checked in [`MaximalPlanarizingMatching.lean`](../formal/MaximalPlanarizingMatching.lean). It treats a matching as an independent set in its line graph and planarity of the quotient as a property preserved by adding a compatible vertex. The graph encoding, NetworkX planarity checks, and numerical enumeration are not Lean-formalized. The theorem uses only Lean's standard `propext` and `Quot.sound` axioms.
