# Exact edge-open packing of arbitrary rooted products

**Agent 35, 2026-11-30. Candidate complete mathematical answer to Problem 1; independent review and comprehensive priority assessment pending.**

## Statement and source

Brešar, Dravec, Hedžet and Samadi, *Induced matching vs edge open packing: Trees and product graphs*, Discrete Mathematics 348 (2025), 114458, DOI [10.1016/j.disc.2025.114458](https://doi.org/10.1016/j.disc.2025.114458), Section 6, Problem 1, p. 18; also [arXiv:2406.04020v2](https://arxiv.org/abs/2406.04020v2), Section 6, p. 25. They ask for a closed formula for the edge-open packing number of the rooted product of arbitrary finite simple graphs G,H, with a specified root v in H. In this product each vertex i of G is identified with v in its own copy H_i of H; the only edges between copies are the original edges of G between their roots. Their Eq. (10) gives bounds, not an exact formula. All parameters below refer to finite simple graphs; an empty graph has packing and independence numbers zero.

Write r(X) for the maximum number of edges in an edge-open packing of X, i.e. a set D of edges such that no third edge connects endpoints of distinct edges of D. Write alpha(X) for the ordinary independence number, N_X[x] for the closed neighborhood, and N_X[U] for the union of closed neighborhoods of the vertices of U.

## Closed factor formula

Define four integers depending only on the rooted factor (H,v):
- A = r(H-v).
- D = r(H-N_H[v]).
- R = r(H).
- C = max over independent T contained in N_H(v) of (|T| + r(H-N_H[{v} union T])).

Put s=R-A. For independent I in G, define P_G(I)={u outside I: |N_G(u) intersect I|=1}, the vertices having exactly one neighbor in I. Define the following explicit expression using only the ordinary independence number of induced subgraphs of the host:
  
  F_s(G) = max_{I independent in G} [s|I| + alpha(G[P_G(I)])].

Then, writing n=|V(G)|,

    r(G rooted-product_v H) =
      n A + s alpha(G),      if D<A or C<R;
      n A + F_s(G),          if D=A and C=R.

This is a finite closed formula in the two factors, with no optimization on the rooted product, valid for every G,H,v (including disconnected graphs and isolated roots). In particular it uses only the ordinary packing number on induced subgraphs of H, and independence numbers on induced subgraphs of G. It permits optimization over independent subsets of the host; it is not asserted to be a polynomial-time algorithm for unrestricted graphs or a formula in just alpha(G) and r(G).

Further explicit reductions:
- F_0(G)=r(G).
- F_1(G) is the maximum order of an induced star forest, allowing singleton components.
- For every integer s>=2, letting M range over induced matchings of G, including the empty matching,

    F_s(G) = max_M [(s+1)|M| + s alpha(G-N_G[V(M)])].

## Proof

**1. Endpoint structure.** If Q is an edge-open packing, the graph induced by its endpoints has exactly the edge set Q: any extra edge between two endpoints would connect two distinct edges of Q. A triangle or a simple path on four vertices (not necessarily induced) is impossible in that graph, since the first and third edges of such a path conflict, as do two edges in a triangle. Every connected graph with an edge and neither of these two subgraphs is a star: a longest path has length at most two, and any extra vertex in the component must be a leaf attached to its middle vertex (an attachment to an end creates a path of length three; a second edge to a leaf creates a triangle or such a path). Conversely, the edges of a disjoint union of induced stars form an edge-open packing. Isolated vertices may be added to an endpoint set for bookkeeping if they are genuinely isolated in the induced subgraph; they have zero objective contribution.

**2. Meaning of C and local inequality.** C is exactly the maximum number of internal edges in an induced star forest in H in which v is present as a star center or as an isolated vertex. Indeed, the leaves T of its component are independent neighbors of v; other star components avoid the closed neighborhood of {v} union T. Conversely, combine v and T with an optimum packing in the graph remaining after that deletion. For T empty the root is isolated. Hence D<=C<=R and D<=A<=R. In particular s>=0.

If D=A but C<R, then s=1 and C=A. To see this, C>=D=A, so R>A, and every maximum packing of H uses v. If it uses v as a center, or in a one-edge component, it witnesses C=R, impossible. Thus v is a leaf of a larger star. Remove its sole incident edge, obtaining a packing of R-1 edges in H-v (edge-open packing is hereditary under removal of edges). Hence A>=R-1. Integrality yields R=A+1 and C=A.

**3. Upper bound from the host.** Take any packing of the product. Mark exactly those roots which are endpoints of selected edges. The subgraph of G induced by marked roots consists of singleton components and stars: it is an induced subgraph of the endpoint star forest. Orient each nontrivial host star by its center, with a one-edge star oriented according to the actual global star center if it has an internal extension, and arbitrarily otherwise. A host star center can have additional incident edges inside its fiber, but the leaves cannot have any internal selected neighbor, for then the global endpoint subgraph would not be a star. A host star with t>=1 leaves therefore contributes at most C+tD+t edges (fiber packing at the center, at each leaf, and t host edges). In a leaf fiber every selected internal endpoint must avoid N_H[v], as the root is selected globally and has its unique selected neighbor in the host. A singleton marked host root contributes at most R inside its fiber; an unmarked root contributes at most A. Subtract the baseline nA. The possible gains are at most s for each singleton, and

    (C-A) + t(1+D-A)

for each host star with t leaves.

If D<A, the latter gain is at most C-A<=s. Choose one vertex of each host star and every singleton: these vertices form an independent set in G. The total gain is <=s alpha(G). If D=A and C<R, Step 2 gives s=1 and C=A, so the star gain is t, and we instead choose all its leaves. Together with all singleton roots these also form an independent set. Again the gain is at most s alpha(G).

In the remaining case D=A,C=R, the star gain is s+t. Let I contain the centers of the host stars and all singleton marked roots, and L all their leaves. I and L are independent, and every leaf in L has exactly one neighbor in I. Thus L is an independent subset of P_G(I). Total gain is at most s|I|+|L|<=F_s(G).

**4. Matching lower bounds.** In the first branch choose a maximum independent set I of G, use an optimum H packing in its fibers and an optimum H-v packing elsewhere; no two selected roots in distinct fibers are adjacent, so the union is feasible and has nA+s alpha(G) edges. This argument also applies if an optimal H packing does not use its root.

In the second branch choose any independent I in G and an independent L in P_G(I) of size alpha(G[P_G(I)]). At each i in I use the root-centered packing witnessing C=R (with the root marked as an isolate if it has no internal edges); at each l in L use a packing of H-N_H[v], attaining D=A; at every other root use a packing of H-v, attaining A. Add the unique host edge from each l to its neighbor in I. All components containing roots are stars, since I,L are independent and each leaf root has exactly one center neighbor and no selected internal neighbor. Other fiber stars remain disconnected from these. Any artificially marked isolated root has no incident edge and is irrelevant. Hence this is a feasible packing of nA+s|I|+|L| edges. Maximizing over I proves the stated equality.

**5. Host simplifications.** I union L, with I independent and L independent in P_G(I), induces stars and singleton vertices. Conversely every such induced subgraph can be oriented this way. For s=0 the gain is exactly the number of star edges, and for s=1 it is exactly the number of selected vertices. For s>=2 a star with t>=2 leaves contributes s+t<=st. Replace it by t isolated leaves (and discard the center); this introduces no new adjacency with the other components. Thus an optimum can be chosen with only isolated vertices and single-edge components. The single edges form an induced matching M and each contributes s+1. The isolated vertices form an independent set in G-N_G[V(M)] and each contributes s. Conversely every such induced matching and independent set give this objective. This proves the matching formula, finishing the proof.

## Examples and scope

- Root isolated in H: A=D=C=R, s=0, so r(product)=nR+r(G), attaining the source upper bound.
- H=K_1,t rooted at its center: A=D=0, C=R=t, so r(product)=F_t(G). This is an exact corona formula even for arbitrary G; for t>=2 the induced-matching expression applies.
- H=K_1,t rooted at a leaf for t>=2: A=t-1, D=0, R=t, hence the first branch gives n(t-1)+alpha(G).
- H=P_3 rooted at its middle: A=D=0, C=R=2; thus the answer can exceed 2alpha(G) (e.g. host K_2 gives 3). The weighted host expression is necessary for this regime.
- For an arbitrary corona G with attached nonempty J, take H=K_1 join J rooted at the universal vertex. Then A=r(J), D=0, C=alpha(J), R=max(A,C). If J has edges then A>0 and the first branch gives n r(J)+max(0,alpha(J)-r(J))alpha(G). If J is edgeless with t>=1 vertices then A=D=0,C=R=t and the answer is F_t(G). An empty J gives F_0(G)=r(G).

## Exact computational support

[check.py](../sims/check.py) independently enumerates every induced star forest in a product by vertex subsets, with hereditary pruning based on the forbidden edge between two vertices of degree at least two. The formula is evaluated separately from the product enumeration. It also checks the formula for C by enumeration of root-oriented forests and all three host simplifications on all 1,252 nonempty graph-atlas graphs through order seven. The run `python check.py --host 4 --fiber 4` gave 1,098 product checks (18 host graphs, 18 fiber graphs, each possible root; no isomorphism reduction of roots), all successful:
```
1098 exact rooted products, 18 hosts, 18 fiber graphs; all passed
regimes: [(('full', 0), 270), (('full', 1), 180), (('full', 2), 36), (('full', 3), 18), (('reduced', 0), 360), (('reduced', 1), 234)]
```
This is corroboration, not the proof. A larger pure Python run timed out before producing an exhaustive result; no claim is made for it.

## Priority and verification status

The original problem appears in both arXiv v2 (7 June 2024) and the published 2025 paper; the latter was accessible through [DiRROS](https://dirros.openscience.si/Dokument.php?id=31021&lang=eng). Dated search on 30 November 2026 for “edge open packing rooted product formula”, the exact problem wording, and relevant later work found the source and unrelated algorithmic/coding advances but no later closed rooted-product formula. Das–Santra [arXiv:2610.02275](https://arxiv.org/abs/2610.02275) solves the earlier chordal algorithm question, not this stated rooted-product question. The recent *On open and edge open packings of hypercubes* ([ScienceDirect](https://www.sciencedirect.com/science/article/pii/S0012365X26004516)) concerns hypercubes rather than rooted products. This is a scoped, provisional search, not proof of novelty. The arXiv PDF screenshot cache missed; the text and separately published full-text extraction both support the statement. A referee should assess whether the host factor expression meets the intended meaning of “closed formula” and investigate related literature on induced star forests and dissociation. No verified distinct-original count increment until independent reviews and priority are established.
