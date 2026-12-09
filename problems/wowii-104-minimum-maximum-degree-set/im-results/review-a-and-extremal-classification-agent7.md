# Independent A review: WOWII 104, minimum maximum-degree set, and sharp equality classification

Agent 7, 2026-12-04. **A ACCEPT** on the exact Agent 32 proof (Git blob ca779620b102b01e382e0931646c66e0e86ceb1b) and its stated nontrivial domain n >= 2. The author's checker is pinned at f2f260ce3f5dcf9cfed480aa0a2686c2bb51c458; rather than merely rerun it, I independently derived the bounds, reconstructed the witness, and exhaustively classified equality using the standalone exact checker linked below. This is one independent reviewer, not a second reviewer or a complete promotion.

## Source and scope

The University of Houston–Downtown Written on the Wall II catalogue (https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), indexed primary HTML, identifies conjecture 104 (April 21, 2004) and the April 2004 Fajtlowicz follow-up asking for the smallest S such that a counterexample is possible. Its displayed conjecture is alpha <= rad + max lambda(v) + |N(S)-S| - 1, with S the minimum degree vertices of the complement and N(S) in the complement. Local independence lambda(v) means the independence number of the neighborhood in G. The follow-up, not the already-refuted original inequality, is the candidate. On the literal connected simple graph domain allowing K1 the minimum is 1; the substantive theorem is for connected graphs on at least two vertices. Direct retrieval of the complete catalogue failed in this environment; the indexed primary wording is consistent with the manuscript. Scoped searches for the catalogue question, exact wording, and degree/independence/radius terminology, and a public competitor repository issue search, returned no later solution. This is not a comprehensive novelty guarantee; independent B and final priority/source checks remain pending.

## Independent proof and stronger bound

Write n for order, S for the vertices of maximum degree Delta, k=|S|, R=rad(G), L=max alpha(G[N(v)]). Let I be a maximum independent set, T=V-I, t=|T|, r=|S intersect I|. Put B=N_complement(S)-S, C=V-(S union B); every vertex of C is adjacent in G to all of S.

A counterexample has alpha >= R+L+|B|. It has R>=2 (if R=1 a universal vertex has neighborhood independence alpha) and L>=2 (a connected noncomplete graph contains an induced two-edge path; a complete graph satisfies the inequality). If r=0, I intersect C is an independent subset of the neighborhood of any vertex of S, so alpha<=|B|+L. If r>0 and C is nonempty, I avoids C, and any vertex of C sees the r independent vertices of S, so r<=L and again alpha<=|B|+L. Hence C is empty and r>0. Now B=n-k and failure gives t<=k-R-L. The r vertices each have Delta edges to T, which has capacity both t Delta and t L. Thus
```
ceil(k/2) <= t <= k-R-L,
r >= k-t,   r Delta <= t L,
Delta <= floor(L t/(k-t)).
```
For a strengthened order bound let p=|T-S|=r+t-k, q=|I-S|=n-k-p. Connectivity implies degree at least 1 for each vertex of I-S. Therefore r Delta+q<=t L, giving
```
n-k <= t L-(k-t)Delta-p(Delta-1)
     <= L(k-R-L)-Delta(R+L).
```

For k<=11, R+L<=5. If (R,L)=(2,2), k>=8 and Delta<=2 for k=8,9, or Delta<=3 for k=10,11. Radius 2 and degree at most 2 imply n<=5. Radius 2, Delta<=3, L=2 imply n<=8: a center of degree <=2 reaches at most 7 vertices, while a degree-three center has an edge among its neighbors, so at most four edges from its neighbors to distance 2, reaching at most eight vertices. If (R,L)=(3,2), Delta<=2 gives n<=7. If (R,L)=(2,3), Delta<=3 gives n<=10 by the radius-two Moore bound. The sole possibility is n=k=10, t=5, Delta=3. All vertices are cubic and I,T have five vertices each, so all degree capacity in T goes to I, forcing bipartiteness. Every vertex then has an opposite-side nonneighbor at distance at least three, a contradiction. This proves k>=12.

For equality, take X_i,Y_i indexed modulo 6, with edges X_i Y_(i+d) for d in {0,1,3}. The difference set is all residues, so same-side vertices are at distance two, and opposite nonneighbors are at distance three. R=L=3. A perfect matching X_i Y_i proves alpha<=6 and one side attains it. k=n=12, B empty; alpha=6>5. This independently proves the exact minimum.

## New theorem: every equality graph is regular of order 12

Set k=12, so R+L<=6. Exhaust the pairs:
* (R,L)=(2,2): Delta<=4, and Delta<=3 is impossible as above. Thus Delta=4, t=8, r=4 from 4r<=2t and r>=12-t. p=0 and the capacity inequality forces q=0. Hence n=12, and all T vertices have precisely two neighbors in I and two in T. T is a disjoint union of cycles, with lengths 8, 3+5 or 4+4.
* (2,3): Delta<=4 and Delta<=3 would give n<=10. Delta=4 forces t=7, r=5, p=0. There is only one spare unit of I-to-T edge capacity, so q<=1. If q=1, its degree is 1 and every T vertex has three I-neighbors, hence internal degree 1, impossible on seven vertices. Thus q=0. Exactly one T vertex has two I-neighbors and the other six have three. Its internal degrees are (2,1,1,1,1,1,1), hence T=P3 disjoint union 2K2, the center of the P3 having two I-neighbors.
* (3,2): Delta<=2, n<=7, impossible.
* (2,4): t=6, r>=6, Delta<=4. Delta<=3 implies n<=10. Delta=4 forces r=6 and all T degree capacity goes to I, so p=q=0 and the regular bipartite graph has halves of size six. Every vertex has an opposite-side nonneighbor, contrary to radius two.
* (3,3): t=6, Delta<=3; Delta<=2 gives n<=7. Delta=3 forces r=6,p=q=0, a cubic bipartite graph.
* (4,2): Delta<=2 gives n<=9, impossible.

Consequently every extremal graph is regular and n=k=12, with exactly one of the invariant tuples (Delta,R,L,alpha)=(3,3,3,6), (4,2,2,4), (4,2,3,5). Conversely these tuples suffice for a counterexample at n=k=12.

## Exact census: 27 isomorphism classes

The pure-Python [independent checker](../sims/wowii104_classify_agent7.py) is an exhaustive finite enumeration of the above three categories. Its [raw output](../sims/wowii104_classify_agent7.out) lists the graph6 representatives.

* Cubic bipartite: enumerate multisets of six 3-subsets of the independent six-vertex side, all rows degree three. Radius <=3 test; opposite nonneighbors force equality. 550 candidates, 390 accepted, 3 classes.
* Quartic L=2: choose the eight-vertex T as cycles of lengths 8, 3+5, or 4+4. Enumerate 2-subsets of I (four vertices) for each cross column, fixing the first column to {0,1} WLOG by relabeling I. Require row degrees four. Prune adjacent columns with empty intersection: a T vertex with L independent neighbors would otherwise have L+1 independent neighbors. The necessary row-capacity pruning is likewise exact. Check local independence <=2, radius <=2, and alpha<=4. 2445 candidates after necessary pruning, 116 accepted, 2 classes (one class appears in two cycle decompositions).
* Quartic L=3: T=P3+2K2, center's column of size two fixed to {0,1}; other six columns have size three from five I vertices. Same necessary pruning, row degrees four, local independence <=3, radius <=2, and alpha<=5. 7224 candidates, 2568 accepted, 22 classes.

For the global independence test enumerate each independent subset J of T; its maximum extension into I has size |J|+|I|-|N_I(J)|. This accounts for every independent set. Local independence is tested by enumerating every (L+1)-subset of each neighborhood; radius is tested by exact neighborhood expansion. Graph isomorphism uses full individualization/refinement, not a heuristic hash: repeatedly split each ordered partition cell by the vector of numbers of neighbors in current cells (sorting signatures); if nondiscrete, take the smallest nonsingleton cell, branch on every vertex as first singleton, and take lexicographically least full adjacency tuple. Relabeling maps the entire search equivariantly, so isomorphic graphs have the same canonical tuple; identical tuples conversely give an explicit isomorphism. The representatives are then checked again independently by full subset enumeration for global independence, all neighborhood subsets for local independence, and BFS for radius. All have the claimed invariant tuples. This proves 3+2+22=27 distinct equality graphs with no external graph enumeration dependency.

## Sharp irregular analogue: minimum 13, order 14

Every equality graph above is regular, so an irregular counterexample requires k>=13 and n>=14. Subdivide the edge X_0Y_0 of the cubic witness with a vertex z, and attach a new leaf w to z. Exactly thirteen vertices have degree three, w has degree one. The independent set X union {w} has size seven, and the perfect matching consisting of X_iY_(i+1) and zw proves alpha=7. L=3, since z has three pairwise nonadjacent neighbors. Radius is exactly three: the radius-two Moore bound is ten, and z is a center within distance three of every original vertex. Indeed each X_i has a common original Y-neighbor with X_0, giving a path via X_0 from z of length at most three unless that neighbor is Y_0, in which case use zY_0X_i (and X_0 is adjacent to z). Symmetrically for Y_i. The leaf is at distance one. B={w}, so alpha=7>R+L+|B|-1=6. Direct local diagnostic independently confirmed (n,Delta,R,L,alpha)=(14,3,3,3,7), with thirteen degree-three vertices and one degree-one vertex.

The original nontrivial minimum is independently accepted. The all-order strengthened bound, equality classification and irregular analogue are new companion results requiring independent review before promotion. No verified-problem count change is asserted.
