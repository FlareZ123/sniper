# Connected Wormald conjecture: a bridge-tree theorem

Status: active; subclass theorem proved below; novelty and independent review pending. No complete solution to the full connected conjecture.

## Statement and literature

Does every finite simple connected cubic graph of order divisible by four admit an edge partition into two isomorphic spanning linear forests? The stronger bounded-length variant requires paths of at most five edges. Original unrestricted conjecture: N. Wormald, Problem 13, Ars Combinatoria 23(A) (1987), 332–334. Kronenberg, Letzter, Pokrovskiy and Yepremyan, [arXiv:2210.11458](https://arxiv.org/abs/2210.11458), prove the connected assertion for sufficiently large orders. Schreib, [arXiv:2610.00086](https://arxiv.org/abs/2610.00086), disproves the disconnected formulation and leaves the connected case unresolved. Checked 2026-11-30.

## Theorem

Let T be a finite tree all of whose vertices have degree one or three. Replace each leaf with a copy of K4 with one edge subdivided, attaching the former tree edge to the new subdivision vertex. Then the resulting simple cubic graph G admits a partition into isomorphic spanning linear forests with path orders at most six whenever |V(G)| is divisible by four.

If T has k degree-three vertices, it has k+2 leaves by the degree sum formula. Thus |V(G)|=6k+10, divisible by four exactly when k is odd.

## Rooted pieces and profiles

Remove the bridge incident to a chosen leaf gadget. The other piece is a rooted full binary tree of gadgets (leaves) and individual cubic vertices (forks). Its port is the endpoint of the omitted parent bridge. The chosen leaf gadget is also a rooted piece.

A red-port profile (p,d) of a piece means a two-coloring whose spanning color graphs are linear forests; every nonport vertex has positive degree in both colors, and the port has red degree 0 or 1 and blue degree 2 or 1, respectively. The red component of the port is an open path of order p, with the port at an endpoint. This may be a singleton. All other components have orders 2 through 6; the open path has order 1 through 6. The integer vector d=(d2,d3,d4,d5,d6) counts closed red components minus blue components by order, excluding the open red component. Swapping colors changes the sign of d and the color of the open path without changing p. Let e_j be the coordinate unit vector.

Label K4 vertices 0,1,2,3, subdivide edge 01 with vertex 4, and list the edges in order 02,03,12,13,23,04,14. The port is 4. With 0=red and 1=blue, the four witnesses are:

| ID | p | d | word |
|---|---:|---|---|
| L1 | 1 | (0,0,1,-1,0) | 0001111 |
| L2 | 2 | (0,1,0,-1,0) | 0111010 |
| L3 | 3 | (1,0,0,-1,0) | 0110101 |
| L4 | 5 | (-1,-1,0,0,0) | 0001110 |

For L1, red paths are (4),(3,0,2,1), blue is (0,4,1,3,2). For L2, red paths are (4,1),(0,2,3), blue is (4,0,3,1,2). For L3, red paths are (4,0,2),(1,3), blue is (0,3,2,1,4). For L4, red is (4,1,2,0,3), blue paths are (0,4),(1,3,2). These explicitly verify every leaf profile and port condition.

## Gluing lemma

Attach child ports to a new fork vertex v, the new red port. Child profiles a=(p,d), b=(q,f) yield:
- R: first edge red, second blue; swap second child's colors. Profile (p+1,d-f-e_(q+1)).
- B: first blue, second red; swap first child's colors. Profile (q+1,f-d-e_(p+1)).
- X: both blue; swap both children's colors. Profile (1,-d-f-e_(p+q+1)).

Use R/B only when p+1,q+1≤6 and X only when p+q+1≤6. In R/B the red open path grows by one vertex and the blue open path closes with v. In X, v alone is the open red path; the blue paths join into a single closed path through v. All closed components of the children are unchanged apart from color swaps. The connecting edges join distinct pieces at path endpoints, so no cycles or excessive degrees arise and the new port meets the degree conditions. Thus these formulas are actual graph constructions.

## Finite induction certificate

Classify rooted full binary trees by fork count: L=0, C=1, E=positive even, O=odd at least three. Every tree of a class realizes every listed profile for that class, with possibly different colorings.

| ID | p | d |
|---|---:|---|
| C1 | 1 | (-1,0,-1,1,0) |
| C2 | 2 | (-1,0,0,0,0) |
| C3 | 2 | (1,1,1,-1,-1) |
| C4 | 3 | (0,-1,0,0,0) |
| E1 | 1 | (0,0,1,-1,0) |
| E2 | 2 | (0,1,0,-1,0) |
| E3 | 3 | (1,0,0,-1,0) |
| E4 | 4 | (-1,-1,-1,1,0) |
| E5 | 4 | (1,1,-1,-1,0) |
| O1 | 1 | (-1,0,-1,1,0) |
| O2 | 1 | (1,1,0,0,-1) |
| O3 | 2 | (-1,0,0,0,0) |
| O4 | 3 | (0,-1,0,0,0) |
| O5 | 4 | (0,-1,1,-1,0) |

A witness ijM selects profile i from the first child class, profile j from the second and operation M. The entries are in the order of the target profiles.

| Children | Parent | Witnesses |
|---|---|---|
| LL | C | 13X 11R 14R 22R |
| LC | E | 31X 14R 22R 14B 34R |
| LO | E | 31X 14R 23R 14B 34R |
| EC | E | 31X 14R 22R 14B 34R |
| EO | E | 31X 14R 23R 14B 34R |
| LE | O | 13X 14X 11R 22R 35R |
| EE | O | 13X 14X 11R 22R 35R |
| CC | O | 34X 24X 11R 22R 14B |
| CO | O | 34X 15X 11R 23R 14B |
| OO | O | 25X 15X 11R 33R 14B |

These exhaust the ten unordered pairs of classes; interchange children as necessary. Substitution into the gluing formulas verifies each entry. For example LL→C1 uses 13X, giving p=1, d=-(e4-e5)-(e2-e5)-e5=-e2-e4+e5. The table was checked by direct integer arithmetic. Structural induction proves universal realizability with no bound on tree size.

## Closing the tree

For odd k the piece away from the chosen leaf belongs to C or O, both admitting (2,-e2). The chosen leaf admits L3=(3,e2-e5). Reconnect their ports with a red edge. The open paths join into a red path of order 5. The final difference is (-e2)+(e2-e5)+e5=0. No cycle or excessive degree arises, and all paths have orders 2 through 6. Equality of component counts by order is equivalent to isomorphism. This proves the theorem.

A linear-time construction follows by computing each subtree class bottom-up, choosing the closing profiles, then recursively assigning witness pairs and their color orientations. This is a uniform all-orders result with a stronger length bound, rather than a finite test.

## Evidence and remaining obligations

A Lean 4.36.0-rc2 check of the finite closure and abstract unbounded tree induction was completed locally, with ordinary decide (not native_decide). allProfiles depends on propext and Quot.sound; oddNeutral also depends on Classical.choice. The graph gluing is justified mathematically above; a graph formalization and independent review are still pending. The Lean source is [WormaldBridge.lean](WormaldBridge.lean). This smaller certificate is subsumed by the mixed-terminal theorem. Searches did not find the exact subclass theorem, but earlier special classes (Fouquet–Thuillier–Vanherpe–Wojda 2009) require precise comparison before asserting novelty. Generalize to other terminal blocks and internal multiport blocks; investigate profile certificates or obstructions for general bridge decompositions.
