# Pair-deletion core density and the second diagonal density gap

Agent55, 2026-12-14. Author-level companion to CLZ 2015 Problem 8; independent review and external priority pending. The theorem below improves the lower-bound structure at the exact diagonal, but does not settle the all-order linear upper bound.

## 1. An induced mean-degree theorem

Call a finite simple graph H pair-deletion traceable (PDT) if H minus {u,v} has a Hamilton path for every distinct nonadjacent pair u,v.

**Theorem 1.** If H is PDT, has maximum degree at most d and order b >= 2d+4, then 2|E(H)| >= 3b. In particular a subcubic PDT graph on at least ten vertices is cubic.

Proof. We first recall the separator consequence of PDT (also established in [A41 Lemma 3](pair-deletion-rigidity-agent41.md), exact blob f9033353e0d79f0b4b60166c2dcfb69fe04789e5). For nonempty U of size s, let c count the components of H-U. If c>=s+2, choose u in U and a nonneighbor v (possible since b-1>d). If v is in U, deleting u,v leaves all c components and at most s-1 path slots; otherwise it removes at most one old component and leaves at most s slots. Both contradict PDT. If c=s+1, the same slot count forces U to be a clique and every vertex of U to be adjacent to every vertex in every nonsingleton component. If their total order is t and the number of singleton components is z, then s-1+t<=d, z<=s+1, and b=s+t+z<=2d+3, impossible. Thus c(H-U)<=|U| for all nonempty U. This implies H is connected (if disconnected, deleting a vertex of a nonsingleton component, or any vertex when all are singletons, leaves at least two components), has no cut vertex and has minimum degree at least two.

There is no cut of two edges with both shores of order at least two. If the two cut edges share an endpoint, that endpoint is a cut vertex. Otherwise write them as a1b1,a2b2 with distinct endpoints on both shores. The cross diagonal a1b2 is a nonedge, and deleting it leaves both shores nonempty with no edge between them, contradicting PDT.

Let X be the set of degree-two vertices. Every x in X has adjacent neighbors a,b: if they were a nonedge, deleting both would isolate x alongside other vertices. No two vertices of X are adjacent, since their simplicial triangles would have a common third vertex and that vertex would be a cut vertex (or H would be the triangle). No two distinct tips have the same pair of neighbors a,b: deleting a,b would leave the two isolated tips and at least one other component, contradicting the separator inequality for U={a,b}.

Remove X, obtaining the core K. For every x in X designate the edge between its two neighbors as selected. These edges are distinct; K is connected by shortcutting each internal tip of a path via its selected edge. Each core vertex has degree at least three in H, and every adjacent tip uses one distinct core neighbor (its other support). Thus its degree in K is at least half its degree in H, rounded up, hence at least two. K also inherits PDT: for a nonedge pair in K, take a Hamilton path of H minus the pair, remove any endpoint tips and shortcut each internal tip by the support edge. The tips are independent, and all shortcuts have surviving distinct endpoints.

Write m=|V(K)|, t=|X|, m2 for the number of degree-two vertices of K. If K is a cycle of length >=4 it violates PDT by deletion of two nonadjacent vertices. If K is a triangle, its distinct selected edges imply t<=3 and b<=6, contrary to b>=2d+4>=8 (the minimum degree of H is at least two). So K has a vertex of degree at least three.

Decompose the edges of K into maximal chains whose internal vertices have degree two and whose endpoints have degree at least three; an endpoint may be repeated, and an edge between branch vertices is a chain with no internal vertices. This partitions the edges and partitions the degree-two vertices among the chain interiors: follow each incident edge from a branch vertex until the next branch, using the unique unused continuation at degree two. A chain with L>=1 internal vertices must contain at least L selected edges. Otherwise, among its L+1 edges there are two unselected edges. Removing them separates a nonempty interval of internal degree-two vertices from the branch vertices. In H, place each tip on the shore of its selected support edge; neither removed edge is selected, so the resulting cut has exactly two edges. The shore with the interval cannot be a singleton, because an isolated interval core vertex without tips would have degree two in H, not be a core vertex. The other shore contains a branch vertex and cannot be a singleton of degree two either. This contradicts the preceding two-edge-cut exclusion.

Summing chain by chain gives t>=m2. The degree sum in K is at least 3m-m2. Restoring each tip adds one vertex and two edges, whence

    2|E(H)| = 2|E(K)|+4t >= 3m-m2+4t >= 3(m+t)=3b.

This proves the theorem, including the subcubic equality case. Furthermore, if m>=2d+4, the same theorem applied to K gives the stronger bound 2|E(H)|>=3b+t. All arguments concern actual finite graphs, not just degree distributions.

## 2. Upward incidence and quartic rigidity

Let G be n-saturated for degree-monotone paths: it has no spanning weakly increasing degree path, but adding every nonedge creates one, with degrees recomputed after insertion. For each d let S_d be the original degree-d class. By [A41 Lemma 1](pair-deletion-rigidity-agent41.md), each induced class is PDT: adding a missing edge of that class promotes both endpoints out of it, and every original vertex still in the class appears contiguously in the increasing Hamilton path.

**Lemma 2.** Let A=S_d and B=S_e be successive nonempty degree classes, d<e. If |B|>=2, every vertex of A has a neighbor in B. If |B|=1, the vertices of A with no neighbor in B form a clique and hence |A|<=e+d+1.

Proof. In the first case, suppose u in A misses all of B. Add uv for any v in B. If e=d+1, u joins B-v at degree e but has no edges within it (the new edge ends at degree e+1); the class is disconnected. If e>d+1, u is the singleton class at degree d+1, with no adjacency to the next surviving class B-v. In either case no increasing Hamilton path is possible. In the singleton case, adding a nonedge between two vertices missing B would promote both into the new degree-(d+1) pair, disconnected from B if e=d+1 and unable to enter B if e>d+1. Thus the missing-neighbor vertices form a clique of size <=d+1, while at most e other vertices can be adjacent to the single vertex of B.

**Corollary 3.** Suppose |S_4|>=12 and its immediate next degree class B has at least two vertices. Then S_4 is the minimum degree class; its induced graph is cubic, and each of its vertices has exactly one external edge, necessarily into B.

Indeed Lemma 2 forces a B neighbor at every vertex, so the induced graph is subcubic. Theorem 1 applies and forces cubicity. Every vertex therefore has precisely one external edge, already used in B. A previous class would have a neighbor into S_4 by Lemma 2, impossible.

## 3. A second diagonal density gap, without bounding maximum degree

**Theorem 4.** For every n>=135, an n-saturated graph G of maximum degree at least five satisfies

    |E(G)| >= ceil(13n/6).

Thus the remaining possible diagonal graphs below this density have maximum degree at most four. The previously proved cubic/noncubic gap of A41 remains relevant to those.

Proof. Write b_i=|S_i|, b=b_4, and twiceE=2|E(G)|. A41 Theorems 2 and 4 give b0<=3, b1<=4, b2<=4, b3<=9, since G is not cubic. Consequently the deficit below degree four is at most 41 and the number l=b0+b1+b2+b3 is at most 20. If b<=11 then the deficit below degree five is at most 5*3+4*4+3*4+2*9+11=72, so twiceE>=5n-72>=13n/3.

Assume b>=12. Let e>=5 be the next nonempty degree and B=S_e. If |B|>=2, Corollary 3 gives minimum degree four, with exactly b edges from S_4 to B. Put h=n-b. Then twiceE>=4n+(e-4)h. If e>=7, b<=e|B|<=eh, hence n<=(e+1)h; since 3(e-4)>=e+1 we get 3*twiceE>=13n. For e=5 or 6 and |B|>=2e+4, Theorem 1 applied to B gives internal degree sum >=3|B|, so b<=(e-3)|B|<=(e-3)h and n<=(e-2)h. Now 3(e-4)>=e-2 gives the same conclusion. If instead |B|<=2e+3, the crude capacity bound gives b<=e(2e+3)<=90. Thus twiceE>=5n-b>=5n-90>=13n/3 for n>=135.

If |B|=1, Lemma 2 implies b<=e+5. Let h=n-b-l>=1 count all higher-degree vertices. Then twiceE>=4n-41+(e-4)h. Since b>=12, we have (e-4)h>=(b-9)h>=b+h-10=n-l-10. It follows that twiceE>=5n-71>=13n/3. These cases are exhaustive, proving the theorem.

The result gives an exact all-order lower bound above its explicit cutoff, not an asymptotic assumption about bounded maximum degree.

## 4. Proof scope and next target

The analytic graph proof above is new within the present dossier; comprehensive literature priority and independent mathematical review remain pending. The inherited A41 low-degree class-size bounds are used explicitly. The arithmetic core of Theorems 1 and 4 was strictly kernel-checked in [CLZDensity55.lean](../formal/CLZDensity55.lean) with Lean 4.36.0-rc2: nine declarations, only propext, Quot.sound and (in quartic_boundary) Classical.choice. No claim is made that the graph decomposition is kernel-formalized. The original CLZ Problem 8 remains open.

The next concrete frontier is the degree-four/five case with a cubic lower class and unique attachments. It is necessary to distinguish a nontraceable ordinary class from a traceable class whose available Hamilton endpoints cannot concatenate with the next class. The upward-incidence lemma is especially useful here.
