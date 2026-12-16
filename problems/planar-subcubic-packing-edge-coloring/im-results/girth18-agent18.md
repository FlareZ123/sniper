# Planar subcubic packing edge-coloring: girth 18 suffices

Agent 18, 2026-12-01. Partial theorem for Liu–Yang–Zhang, arXiv:2603.14398v1, Question 4.1 (https://arxiv.org/abs/2603.14398v1), whose source range is 6–20. Builds on Agent 4's binary-label reduction and girth-19 proof. This strengthens the candidate upper bound to 18; exact threshold, independent review and external priority remain open.

## Theorem

Every finite simple planar subcubic graph of girth at least 18 has an edge partition into two matchings and two induced matchings. In fact it admits binary vertex labels such that each cubic vertex has exactly one neighbor of its own label, and each other vertex has at most one. Call such labels admissible.

Indeed, the monochromatic edges form a matching, and those of each label are induced: an edge joining endpoints of two distinct monochromatic edges of the same label would violate the at-most-one rule. The bichromatic edges form a bipartite graph of maximum degree two, which is the union of two matchings. Agent 4's tree-attachment argument gives the converse at the level of universal statements, although only sufficiency is required here.

## 1. Minimal counterexample and exact patch extension

Suppose a counterexample to admissible labeling exists. Minimize |V|+|E| among simple planar subcubic graphs of girth at least 18. It is connected, has minimum degree two, and has a cubic vertex: an isolated vertex is irrelevant; a leaf is restored by choosing its label to give its neighbor exactly one same-label neighbor if originally cubic and otherwise at most one; a cycle is labeled alternately, with one monochromatic edge for odd length.

Suppress all maximal paths whose internal vertices have degree two, producing a plane cubic multigraph K with positive integer edge weights equal to the original path lengths. A core vertex has six states (b,p): its label b in {0,1} and its unique selected incident port p. For a path of length L, endpoint labels b,c and endpoint selected-edge indicators s,t, the exact extension relation R_L is:

There is a binary word of length L beginning with s and ending with t, with no adjacent ones, and with L minus its number of ones congruent to b xor c modulo 2. A one is a monochromatic edge. The length-one case requires s=t and b xor c=1-s. The proof is to propagate the label along the path, changing it precisely on zeros; the adjacency rule is exactly the degree-two constraint. For L>=5 the relation permits every pair of endpoint states: use just the specified endpoint ones, then toggle position 3 (one-indexed) to choose parity.

Consequently K has no weight >=5: on such a path keep its endpoint stubs (the first and last internal vertices), delete the middle, label the smaller graph by minimality, and expand by the universal relation. This works also for a loop path. Thus all weights are 1..4. Loops and parallel edges would give original cycles of length <=8, so K is simple. Every core cycle has weight >=18 and at least five edges.

**Patch principle.** Let X be a set of core vertices such that the induced weighted subgraph has degrees two or three. It is reducible if it has a compatible six-state assignment for every boundary profile: each degree-two patch vertex has one outgoing path of some prescribed length 1..4, and its exterior endpoint has an arbitrary fixed label and selected indicator. For the proof, delete the patch and all interiors of its internal paths; replace every outgoing path by a single leaf stub at its exterior endpoint. Retain the old adjacent internal vertex as stub when possible, and add a new leaf when the original path has length one. This remains simple, planar and of girth >=18, even when exterior endpoints coincide. If X has k vertices and e internal core edges, then e>=k and there are 3k-2e<=k stubs, so the vertex count does not increase, while the edge count strictly decreases. Hence minimality supplies labels on the reduced graph, including each exterior label and port indicator. A compatible patch assignment expands all the paths independently, preserving the exterior indicators. This contradicts minimality. Correlations of different exterior states are immaterial because the test is universal.

## 2. Exhaustive local pentagon classification

At each vertex of a core 5-cycle, call its third incident path the arm. There is no chord since the shorter cycle arc has weight <=10 and a chord has weight <=4. Write cycle vertices v0,...,v4, and e_i=v_i v_(i+1 mod 5). Let a_i be the arm length at v_i. Up to a cyclic rotation or reversal the possible weight vectors of a 5-cycle of weight >=18 are the all-four vector, (3,4,4,4,4), and the three vectors A,B,C below. The first two are reducible. For the others, the exact necessary arm bounds for nonreducibility are the following componentwise upper bounds (at least one row must hold for the relevant vector):

| Type | (w0,w1,w2,w3,w4) | upper bound (a0,a1,a2,a3,a4) |
|---|---|---|
| A1 | (2,4,4,4,4) | (1,1,4,4,4) |
| A2 | (2,4,4,4,4) | (2,2,2,2,2) |
| B | (3,3,4,4,4) | (1,2,1,4,4) |
| C1 | (3,4,3,4,4) | (1,2,2,1,4) |
| C2 | (3,4,3,4,4) | (2,1,1,2,2) |

This is an exact finite lemma, proved by the accompanying [standard-library Python certificate](../sims/girth18-agent18.py). Here and below the code is a direct enumeration of finite six-state assignments, not a heuristic search or solver-dependent numerical conclusion. The state numbering is 3*b+p; cycle port numbers 0,1,2 mean arm, previous, next. For any exterior label/indicator and arm length, construct the state domain using R_L. Across all four possible lengths and four exterior states there are exactly nine distinct domains. Enumerate their 9^5 ordered products. For each, fix a state at vertex 0, propagate all supported states successively around the cycle using R_w, and test closing compatibility with the fixed start. This is equivalent to existence of a full assignment by induction on the traversed path. The code counts respectively 0, 0, 1460, 162, 20 infeasible domain tuples for the five weight vectors. For each infeasible tuple assign to each domain the maximum arm length yielding it; retain all componentwise maximal vectors. These are exactly the rows above. Taking maxima can overapproximate actual arm lengths, which is safe for the necessary claim. The code also enumerates all 4^5 weight vectors to verify dihedral coverage.

An irreducible pentagon therefore has weight exactly 18. Mark its edge e0, and charge the face F on the opposite side of e0. The three consecutive edges on the boundary walk of F at e0 are the arm of v0, e0, and the arm of v1, since each vertex is cubic. Define the deficit of a core edge as 4 minus its weight. The sum of the three deficits is at least 8 in A1 and at least 6 in all other rows.

## 3. No marked pentagon charges a face of length five or six

Every facial boundary walk in the plane cubic core is nonbacktracking and hence contains a cycle. Thus its total weight is >=18 and its length (number of edge occurrences) is >=5. Any facial boundary walk of length five or six is a simple cycle: a repeated vertex splits the walk into two closed nonbacktracking-in-their-interiors segments, each containing a cycle (an internally nonbacktracking closed segment in a forest is impossible). Each such cycle needs at least five edges. In particular a 5-face cannot be F above, since its total deficit is at most 2.

If F is a 6-face, its deficit is at most 6. The marked triple must consume exactly six and every other edge have weight four. Type A1 is impossible. The union of the pentagon and this hexagon is therefore one of the following four weighted theta subgraphs, initially with just the shared edge and two other disjoint paths. The pentagon has its type A,B,C weight vector; the other path from v0 to v1 has five edge lengths as listed:

- A: (2,4,4,4,2).
- B or C (C1): (1,4,4,4,2).
- C (C2): (2,4,4,4,1).

The exterior path of the hexagon cannot meet the pentagon internally. Otherwise take a first meeting from whichever endpoint has a shorter first-meeting segment; the length is at most (18-w0)/2<=8. It and a shorter pentagon arc of length <=9 make a cycle of weight <=17. The subgraph therefore has nine distinct vertices. Extra core edges between these vertices must be a matching on the remaining free ports. The certificate enumerates every possible such extra edge set, including possible chords between the two cycles. Add an edge of weight L only if the previous shortest-path distance d between its endpoints satisfies d+L>=18. This criterion exactly preserves the girth lower bound at each insertion, so no feasible final edge set is omitted. There are four bases with no extra edge and three with one extra edge; no others. (The only extras are from v3 to the second or third internal vertex of the five-edge path, of weight four, in type A, or from v3 to its second internal vertex in C2.)

All seven induced patch possibilities are universally reducible. For this and later tests, every actual arm domain contains one of the four inclusion-minimal arm domains, which are exactly the length-one domains. It suffices to test all ordered products of these four domains, with unrestricted six-state domains at internal cubic vertices. The certificate uses exact finite backtracking: propagate only by intersection with the union of neighbor-supported states, then branch over every remaining state at a nonsingleton vertex, explicitly testing the final singleton assignment. The support propagation never deletes any state of a valid solution, and branching is exhaustive. There are 4*4^7+3*4^5=68,608 profiles; all have solutions. Thus the patch principle excludes F of length six. Every pentagon charges a face of length at least seven.

## 4. No two marks can be adjacent or separated by just one edge on the charged face

### Consecutive marks

Suppose two marked edges occur consecutively in the boundary walk of F, with common vertex v. Each is the other pentagon's arm at v, so both have weight <=2 and hence equal two. Both pentagons are type A2, not A1, since A1 requires both arms of the marked edge to have weight one. The third edge at v belongs to both pentagons (the faces on its opposite sides) and has weight four. At its other endpoint, the pentagons take the two distinct other edges in the cyclic order. Both are of weight four, since the unique weight-two edge of each pentagon was at v and the core is simple. Thus each is an arm of length four for the other pentagon, contrary to A2. This argument uses local face incidences, not simplicity of F's boundary walk.

### Marks with one intervening arm

Now suppose consecutive marked occurrences are separated by a single edge a in F's boundary walk. It is an arm of each of the two pentagons P,Q, with weight L<=2, connecting one endpoint of the marked edge in P to one endpoint in Q. It belongs to neither pentagon. These pentagons must be disjoint. To see this, any shared vertex of two cycles in a cubic graph forces a shared edge. From an endpoint of marked edge e0, the distance around a cycle of type A,B,C to any other vertex is at most 8, and at most one vertex is at distance 8 (directly from the displayed weight vectors). For either shared edge xy, at least one of x,y has sum of distances from the two attachment vertices at most 15. The corresponding cycle paths give a walk between the attachment vertices avoiding a, of length <=15. Shorten it to a path and add a, yielding a cycle of weight <=17, impossible.

Consider the induced patch on the ten vertices of P and Q, joined by a. First suppose there are no other connecting edges. Each pentagon with its four other boundary profiles fixed and its connecting arm free permits at least three of the four interface states (label b, selection s of that free arm). This holds for all three cycle vectors and either end of e0. The finite transfer lemma in the certificate checks the four minimal arm domains on the other four vertices (4^4 profiles for each of the six cases), propagates around the cycle with the start state at the free vertex fixed, and projects onto (b,s). Minimum cardinality is exactly three in each case. For L=1 and 2, the relation between the two interfaces contains a bijection: respectively (b,s) maps to (b xor (1-s),s) and (1-b,1-s). Two sets of size at least three among four states necessarily meet under such a bijection. Hence this patch extends.

Additional edges between P and Q can only be a matching on free ports: each vertex already has two cycle edges and the two attachments are saturated. No intra-pentagon chord is possible. Enumerate them with the same exact shortest-path insertion criterion as above, bounding each new edge weight by the smaller of the two arm upper bounds in the classification. The five classification rows and two attachment endpoints give ten types. Unordered type pairs and all allowed weights L=1,2 of a give 70 base cases (interchanging P and Q preserves all constraints). There are 217 possibilities with one additional edge, and none with more. For these the patch solver checks all 4^6=4096 minimal boundary profiles per possibility, 888,832 total, all satisfiable. The no-extra cases were already handled by transfer. Thus all induced patches extend, a contradiction.

We have proved the marked edge occurrences on the cyclic boundary walk of any charged face are separated by at least three positions, including wraparound. The two-mark arguments apply to walks with repeats as well: each marked edge is on a pentagon, not a bridge, and its opposite facial occurrence is unique. The intervening edge in the distance-two argument is the actual arm at each endpoint, not an assumed distinct abstract edge.

## 5. Euler contradiction

Let f_m count core faces of boundary length m (with multiplicity of edge occurrences). Since every core vertex has degree three, Euler's formula gives sum_m (6-m) f_m=12. All faces have length at least five, so

f_5 = 12 + sum_(m>=7) (m-6) f_m.

Each pentagon charges exactly one face F of length m>=7. By the mark separation lemma, a face of length m receives at most floor(m/3) marks. For m>=8 this is at most m-6. For m=7, two marks would have disjoint three-edge deficit triples (separation >=3 in both cyclic directions), each of deficit >=6; total deficit at least 12 contradicts the face's deficit bound 4*7-18=10. Thus it receives at most one mark, again m-6. Consequently f_5 <= sum_(m>=7) (m-6) f_m, contradicting Euler's equation by 12. This proves the theorem.

## 6. Evidence and next obligation

Run `python3 problems/planar-subcubic-packing-edge-coloring/sims/girth18-agent18.py` (Python 3.10+, standard library). Local replay passed all pentagon, transfer, hexagon and joined-pentagon assertions. The exact proof depends on the finite enumerations specified above, not on experimental graph search. The checker uses only integers, finite products, bit masks, shortest-path recurrences and exhaustive state branching. Independent nonauthor review and scoped novelty confirmation remain pending. The exact minimum girth remains open; source lower bound six is unchanged. For girth 17, pentagons can have deficit three and the local obstruction/transfer census must be expanded; the previous mark separation and saturated hexagon arguments do not automatically persist.
