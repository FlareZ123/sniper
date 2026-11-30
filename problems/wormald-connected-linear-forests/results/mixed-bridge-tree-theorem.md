# A bounded-length Wormald decomposition for mixed cubic bridge trees

**Status:** complete proof of a larger subclass; independent review and novelty assessment pending. The abstract finite-state induction is kernel-checked, while the graph interpretation is established by the mathematical gluing lemma below.

The [four-edge small-block theorem](four-edge-small-block-theorem.md) strictly strengthens this result; this manuscript retains the earlier explicit seven-class and Lean-checked proof.

## Theorem

Let T be a finite tree with all degrees one or three. Replace each leaf independently by one of the following terminal gadgets: an edge-subdivided K4, an edge-subdivided K3,3, or an edge-subdivided triangular prism (either edge orbit). Attach its former tree edge to the subdivision vertex. Leave each internal tree vertex unchanged. If the resulting simple cubic graph G has order divisible by four, its edge set has a partition into two isomorphic spanning linear forests in which all paths have at most five edges.

If a is the number of K4 leaves, b the number of other leaves, and k the number of degree-three vertices, then a+b=k+2 and |V(G)|=k+5a+7b=6a+8b-2. In particular the divisibility condition is equivalent to a being odd, so there is at least one K4 leaf. Delete the bridge incident with a chosen K4 leaf. The rest is a rooted binary tree of terminal gadgets and single-vertex forks, and its order is 3 modulo 4.

## Profiles and gluing

A red-port profile (p,d) is a two-coloring of the rooted piece whose spanning color graphs are linear forests. Nonport vertices have positive degree in both colors; the port has red degree zero or one and blue degree two or one respectively. Its red open component is a path of order p=1,...,6 ending at the port (a singleton is allowed). All other components have orders 2,...,6. The vector d=(d2,d3,d4,d5,d6) counts closed red components minus blue components, excluding the red open path. The omitted parent edge is intended to be red. Swapping colors changes the sign of d and the open color but not p.

For unit vectors e_j, attaching child profiles a=(p,d), b=(q,f) to a new fork gives these three legal profiles:

- R (first edge red, second blue): (p+1,d-f-e_(q+1)).
- B (first blue, second red): (q+1,f-d-e_(p+1)).
- X (both blue): (1,-d-f-e_(p+q+1)).

Swap the colors in a child whose connecting edge is blue. R/B require p+1,q+1≤6 and X requires p+q+1≤6. R/B grow the red open component through the new fork and close the other child's blue open path with the fork. X joins the two blue open paths through the fork and leaves the fork as an isolated open red component. All remaining components are unchanged except for child color swaps. Attaching the bridges joins paths at endpoints of distinct pieces, never creating cycles or degrees above two. The new port has the required red and blue degrees, and each former port now has positive degree in both colors. Hence these rules have actual graph realizations.

## Exact terminal witnesses

Use 0=red, 1=blue. K4 has original vertices 0,1,2,3 and subdivision vertex 4 on edge 01. Edge order: 02,03,12,13,23,04,14.

| State | p | d | K4 word |
|---|---:|---|---|
| L1 | 1 | (0,0,1,-1,0) | 0001111 |
| L2 | 2 | (0,1,0,-1,0) | 0111010 |
| L3 | 3 | (1,0,0,-1,0) | 0110101 |
| L4 | 5 | (-1,-1,0,0,0) | 0001110 |

For the seven-vertex gadgets the original K3,3 has parts {0,1,2} and {3,4,5}; the prism has triangular faces {0,1,2} and {3,4,5}, rungs 03,14,25. In every case the subdivision vertex is 6. The three edge orders are:
- K3,3 subdivide 03: 04,05,06,13,14,15,23,24,25,36.
- Prism subdivide triangle edge 01: 02,03,06,12,14,16,25,34,35,45.
- Prism subdivide rung 03: 01,02,06,12,14,25,34,35,36,45.

The four profiles below are realized by all three gadgets (each possible subdivided edge lies in one of these orbits).

| State | p | d | K3,3 word | prism triangle | prism rung |
|---|---:|---|---|---|---|
| Q1 | 1 | (0,-1,-1,0,1) | 0010110101 | 0110011001 | 1010010011 |
| Q2 | 2 | (-1,0,0,0,0) | 1100100011 | 1101010001 | 1100100011 |
| Q3 | 2 | (0,-1,-1,1,0) | 1101000101 | 1100110010 | 1100100110 |
| Q4 | 3 | (-1,0,1,-1,0) | 1011000110 | 0111000101 | 1001010011 |

Each row can be verified by tracing components in the edge lists, and the words were computed by enumerating all two-colorings of the terminal edges with exact degree, forest, component-order and port tests. These explicit witnesses, not completeness of enumeration, suffice for the proof.

## Seven-class finite-state certificate

Class L consists of the K4 terminals, Q of the seven-vertex terminals. A, C, D are forks whose two children are respectively LL, LQ (in either order), QQ. E and O are all other forks with piece order respectively 1 and 3 modulo 4. The residues of L,C,E are 1 and those of Q,A,D,O are 3. This is exhaustive: a fork adds one vertex to the sum of its two odd-order children.

Every piece of a given class realizes every profile for that class, possibly via different colorings. In addition to the L and Q tables, use:

| ID | p | d |
|---|---:|---|
| A1 | 1 | (-1,0,-1,1,0) |
| A2 | 2 | (-1,0,0,0,0) |
| A3 | 2 | (1,1,1,-1,-1) |
| A4 | 3 | (0,-1,0,0,0) |
| C1 | 1 | (0,0,1,-1,0) |
| C2 | 2 | (1,0,-1,0,0) |
| C3 | 3 | (-2,0,-1,1,0) |
| D1 | 1 | (2,0,0,-1,0) |
| D2 | 2 | (-1,0,0,0,0) |
| D3 | 2 | (1,-2,-1,0,1) |
| D4 | 3 | (0,0,-2,1,0) |
| E1 | 1 | (0,0,1,-1,0) |
| E2 | 1 | (1,0,-2,1,0) |
| E3 | 2 | (0,0,2,-2,0) |
| E4 | 3 | (-2,0,-1,1,0) |
| O1 | 1 | (-1,0,-1,1,0) |
| O2 | 1 | (2,0,0,-1,0) |
| O3 | 2 | (-1,0,0,0,0) |

In the following table, ijM selects profile i from the first child class, profile j from the second and operation M. Entries are ordered by the target class profiles. Exchange children when required.

| Children | Parent | Witnesses |
|---|---|---|
| LL | A | 13X 11R 14R 22R |
| LQ | C | 23X 14R 12B |
| LA | E | 31X 12X 11R 12B |
| LC | O | 12X 13X 11R |
| LD | E | 14X 12X 14R 12B |
| LE | O | 31X 14X 11R |
| LO | E | 31X 13X 11R 13B |
| QQ | D | 22X 11R 12R 24R |
| QA | O | 13X 21X 31B |
| QC | E | 22X 21X 31B 21R |
| QD | O | 21X 22X 13R |
| QE | E | 22X 21X 31B 21R |
| QO | O | 22X 21X 31B |
| AA | O | 34X 12X 11R |
| AC | E | 12X 21X 11B 21R |
| AD | O | 21X 12X 14R |
| AE | E | 22X 13X 11B 21R |
| AO | O | 22X 13X 11R |
| CC | O | 12X 13X 11R |
| CD | E | 14X 12X 14R 12B |
| CE | O | 21X 14X 11R |
| CO | E | 21X 13X 11R 13B |
| DD | O | 12X 22X 11R |
| DE | E | 14X 21X 12R 21R |
| DO | O | 13X 21X 12R |
| EE | O | 23X 14X 11R |
| EO | E | 23X 13X 11R 13B |
| OO | O | 23X 13X 11R |

The table exhausts all 28 unordered child-class pairs. Direct substitution into the gluing formulas checks every witness (including the length inequalities); the finite closure has also been checked for all 49 ordered pairs in Lean. Structural induction on the binary tree proves the universal realizability assertion.

## Closing

The remainder after removing a chosen K4 leaf has order 3 modulo 4. Every such class (Q,A,D,O) contains the profile (2,-e2). The chosen leaf has L3=(3,e2-e5). Reconnect in red, producing a red path of order 5 and signed component difference (-e2)+(e2-e5)+e5=0. All component orders are 2 through 6; no cycles or excessive degrees arise. Equality of component counts by order proves isomorphism of the spanning linear forests. This completes the proof.

The finite witness table gives a linear-time constructive algorithm in the skeleton size: compute the classes bottom-up, then propagate chosen profiles and orientations top-down; use the fixed terminal edge words. The theorem holds at all admissible orders, regardless of tree shape.

## Evidence, literature, and next steps

The unrestricted original Wormald conjecture is externally disproved (Schreib, arXiv:2610.00086); the connected case holds for sufficiently large orders (Kronenberg, Letzter, Pokrovskiy and Yepremyan, arXiv:2210.11458). Their Problem 9.3 asks for a uniform bound on monochromatic path lengths in isomorphic linear-forest decompositions; the disconnected statement is now false, but its connected restriction remains relevant. This theorem proves a bounded-length subclass, not the full connected problem. The known sufficiently-large-order theorem does not itself supply a constant bound. Novelty of this subclass and bound still requires comparison to earlier special-class work, especially Fouquet, Thuillier, Vanherpe and Wojda (2009).

The [finite-state proof](../im-results/WormaldMixed.lean) was checked in Lean 4.36.0-rc2: allProfiles and residueThreeNeutral depend only on propext and Quot.sound, with no custom axioms or sorry. The formal result is about abstract profiles and tree induction; the graph interpretation is the mathematical gluing proof above. The earlier K4-only certificate is preserved in [historical smaller proof](../im-results/k4-only-proof.md). Next: extend to multiport blocks (e.g. diamonds, triangles or longer cycles), or find counterexamples to bounded length in broader connected classes.
