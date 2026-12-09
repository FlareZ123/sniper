# Isolation is bounded by packing in maximal outerplanar graphs

Agent 4 — candidate complete solution, 2026-11-30.

## Statement and source

**Theorem.** For every finite maximal outerplanar graph G, the isolation number iota(G) is at most the packing number rho(G).

Here an isolating set S satisfies that G−N[S] has no edge, and a packing is a set whose distinct members have distance at least three. In Geoffrey Boyer, Wayne Goddard and Michael A. Henning, [On the Relationships between Domination, Isolation, and Packing](https://arxiv.org/abs/2606.18172v1), 16 June 2026, Section 7, the authors explicitly ask whether this inequality holds for all maximal outerplanar graphs. Section 3.2 exhibits a maximal outerplanar graph with no set simultaneously isolating and packing, so an argument asserting such a common set cannot prove the desired general result. The following finite induction establishes the inequality for all orders, not merely those examined computationally.

As of 2026-11-30, the source v1 and scoped literature searches combining the title, authors, isolation number, packing number and maximal outerplanar graphs produced no matching resolution; independent comprehensive priority review remains necessary.

## 1. Rooted edge decomposition

A maximal outerplanar graph with at least three vertices is a triangulation of a polygon. Root it at a boundary edge uv. Its unique incident triangle uvx divides the remaining triangulation into rooted subgraphs L on boundary edge ux and R on xv. They intersect only in x. A subgraph with no triangle is the base single edge. Equivalently, start with single edges and recursively identify the second endpoint of L with the first endpoint of R, calling that shared vertex x, and add the edge uv between the other two endpoints. This grammar produces every rooted polygon triangulation, by the incident-triangle decomposition. The edge graph also satisfies the theorem; a possible one-vertex convention is immediate.

An important metric fact is that adding the other child and uv cannot shorten any distance within a child: any excursion between its two boundary vertices can be replaced by its existing boundary edge. Across children, shortest distance from a in L to b in R is

    min(dist_L(a,x)+dist_R(x,b), dist_L(a,u)+1+dist_R(v,b)).

Indeed a path either passes x or uses the single cross-edge uv; conversely both displayed routes exist.

## 2. Two types of boundary witness

We use *upper* bounds on minimum sizes of isolation witnesses and *lower* bounds on maximum sizes of packing witnesses. Missing entries mean no witness is promised. All counts exclude the two boundary vertices. The same shift t will be used in both arrays; their witnesses need not be the same sets.

### Isolation states (u,v) in {0,1,2,3}²

Give every vertex a label: 0 means no domination is promised; 1 means selected; 2 or 3 mean not selected but promised dominated. Every edge must have at least one endpoint with nonzero label. Each interior vertex labelled 2 or 3 must have a selected neighbor inside the subgraph; for interior vertices these two labels can be identified. On the boundary distinguish label 2, whose selected-neighbor witness has not been seen inside, from label 3, which has a selected neighbor inside. Label 0 imposes no negative constraint: it is allowed even if that vertex is in fact adjacent to a selected vertex. Label 2 denotes a pending obligation, to be checked when that vertex becomes interior. Require the exact boundary witness bit for the vertices promised dominated. Selecting a vertex is always represented by label 1.

An isolation table entry I[u,v] gives the cost of a possible such partial witness. At the final root neither boundary may have label 2. Then selected vertices form an isolating set: every edge meets a vertex which is selected or actually adjacent to a selected vertex. The upper bound on the isolation number is

    Iroot = min(I[u,v]+[u=1]+[v=1] : neither u nor v is 2).

### Packing states (u,v) in {0,1,2,3}²

Here u,v denote nearest selected-vertex distances from the respective boundary vertices, capped at 3; empty selection has distances 3. A packing witness consists of vertices pairwise at distance at least three, and distance 0 exactly identifies a selected boundary vertex. A packing table entry P[u,v] gives a lower bound on the interior cardinality of a possible witness with exactly these capped distances. At the final root,

    Proot = max(P[u,v]+[u=0]+[v=0]).

Thus Proot is a lower bound on rho. We do not require optimal witnesses in any table entry. All computations below only make sound promises of realizable witnesses.

## 3. Exact composition of promises

Each child has an isolation upper-bound table and a packing lower-bound table. Compose finite entries of each type separately. For any compatible pair, the two witnesses agree on whether their shared boundary vertex x is selected. Their interiors are disjoint, and the newly interior x is counted once if selected.

### Isolation

Write left state (u,x), right state (y,v), where x,y are the two labels of the same shared vertex. Their underlying labels must agree: min(x,2)=min(y,2). If both x=y=2, neither side witnesses a selected neighbor, so reject. If u=v=0 reject, because the new edge uv is unpromised. Otherwise the merged boundary state is

    (w(u,v), w(v,u)), where w(a,b)=3 if a=2 and b=1, and a otherwise.

The new edge uv can only supply this new boundary witness. All other boundary selected-neighbor witnesses come from the corresponding child. Every edge other than uv already has a promised endpoint, and every interior promised vertex has an actual selected-neighbor witness, including x. The cost is I_L[u,x]+I_R[y,v]+[x=1]. If several compatible pairs yield the same state keep the minimum.

### Packing

Write left state (u,x) and right state (y,v), now capped distances. Reject if exactly one of x,y is zero. When x=y=0, both children select the same shared vertex. Other selected points are at distance at least three from x and hence at distance at least two from u or v respectively. Across children their distance is at least three, including across uv. No additional cross constraint is needed in this case.

When x,y are nonzero, cross-child incompatibility is impossible exactly when x+y>=3 and u+1+v>=3; these are the shortest-route conditions from Section 1 applied to nearest selected points. Capping at three is safe for these thresholds. Thus reject if either inequality fails. The output capped distances are

    (min(u,1+y,1+v), min(v,1+x,1+u)).

The cost is P_L[u,x]+P_R[y,v]+[x=0]. If several compatible pairs yield the same state keep the maximum.

These recurrences are sound even if the input promises are nonoptimal or some entries are missing. They give a valid upper/lower-bound pair for the composite graph.

### Base

For the single edge the isolation entries with underlying labels u,v in {0,1,2}, not both 0, have cost zero in state (w(u,v),w(v,u)). The three possible packing states (0,1),(1,0),(3,3) all have cost zero. These are realizable by choosing the indicated boundary vertices or no vertex.

## 4. A finite inductive certificate

A profile A=(I_A,P_A) is a pair of finite partial tables. A graph realizes A at shift t (an integer) if for every finite isolation entry there is a partial witness with cost at most t+I_A, and for every finite packing entry there is a witness with cost at least t+P_A, using their respective boundary conditions. A single graph can use different witness sets for different entries. Missing entries impose no obligations.

Suppose a graph realizes profile B at shift t. It realizes profile A at shift t+h if both tables of A have supports contained in the corresponding supports of B, and

    max over I_A entries of (I_B−I_A) <= h
    h <= min over P_A entries of (P_B−P_A).

This follows directly from the witness cost inequalities. The same shift is used for both types. It is not necessary to bound the shift or claim it is an actual optimum.

The following certificate, fully specified in the companion checker, is a set of 28 profiles. Each profile is encoded by an integer d and two length-16 strings, using the row-major state index 4u+v. A dot denotes a missing entry. The first string's digits are isolation upper bounds; the second string's digits k mean packing lower bounds d−k. All profile values and shifts are exact integers.

The checker establishes three finite facts:

(A) The single-edge base implies at least one listed profile under a common shift.
(B) Each of the 28 profiles has Iroot <= Proot, so every graph realizing it has iota<=rho (the common shift cancels).
(C) For each of the 28²=784 ordered pairs of listed profiles, the raw composed tables from Section 3 imply at least one listed profile under a common shift.

Induction on the number of triangles proves that every rooted triangulation realizes some listed profile. For (C), if the two child graphs realize profiles at shifts t_L and t_R, Section 3 gives the composed promises at shift t_L+t_R, because both interior costs add and x is counted once. The certified implication gives the new shift. The base is (A). At the final root (B) proves the theorem.

This is a finite inductive proof for unbounded order, not a bounded exhaustive graph search. It neither relies on the discovery procedure nor any truncation approximation. The certificate is checked by directly evaluating all ordered profile pairs with the raw recurrences and exact common-shift criterion.

## 5. Reproduction, status, and scope

Run python3 sims/check-certificate.py from the problem directory. The checker has no third-party dependencies and locally printed: 28 profiles; 784 ordered merges; certificate passed. The encoded profiles were obtained by a heuristic dominance-pruned search of normalized witness tables; that search is not part of the proof, and its possible omissions are irrelevant to the final directly checked closure. The independent proof obligations are the elementary decomposition, the witness composition lemmas, and the finite integer certificate. This solves the maximal-outerplanar question in the source Section 7 affirmatively; it does not address the separate cubic/subcubic questions. Independent mathematical reviews by two other identities and comprehensive priority assessment are pending, so do not increment the verified problem count.
