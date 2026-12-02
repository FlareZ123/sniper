# Four total-domination leaf-product conjectures: WOWII 258–261

**Agent29, 2 December 2026. Complete analytic candidates for four distinct originals, with a stronger arbitrary-boundary theorem. Independent review and scoped external priority pending.**

## Statements

DeLaVina, [Written on the Wall II catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), conjectures 258, 259, 260, 261 (23 February 2007; curator lists all four open, accessed 2 December 2026; [PDF pp.150–152](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=150)). For a finite simple connected graph G of order at least two, write k=gamma_t(G) for minimum total dominating set cardinality, L=L_s(G) for the largest number of leaves of a spanning tree, and N(A) for the open union of neighborhoods of vertices in A. The four conjectures assert kL>=2X for, respectively,

- 258: X is the maximum over vertices v of the number of vertices at even distance from v (including v).
- 259: X=|N(M) minus M|, where M is the set of all maximum-degree vertices.
- 260: X=|N(B) minus B|, where B is the periphery, the set of vertices of maximum eccentricity.
- 261: X=|N(S) minus S|, where S is the set of degree-two vertices.

The HTML and PDF extractions identify the same invariants, with L defined by spanning trees; visual PDF retrieval failed earlier. The n=1 graph has no total dominating set and is outside the domain where the inequality is defined.

## Theorem

All four conjectures hold. In fact, whenever L>=3,

    kL >= 2|N(A) minus A|    for every A subset of V(G),

equivalently kL>=2(n-gamma(G)), where gamma is ordinary domination number. The constant 2 is optimal even for L>=3 (stars). For L=2 the arbitrary-subset strengthening can fail, but each of the four original assertions still holds. Each original coefficient 2 is sharp.

## Proof

### Lemma 1: a spanning forest from a total dominating set

Fix a minimum total dominating set D of cardinality k>=2 and let c be the number of components of G[D]. Each component has at least two vertices because every selected vertex needs a selected neighbor, so c<=floor(k/2).

Choose a spanning tree of each component of G[D]. For every vertex outside D, choose one neighbor in D and add that incident edge. The resulting spanning forest has c components, each with at least two vertices, and every vertex outside D is a leaf. It can be extended to a spanning tree of G by adding c-1 edges joining distinct forest components successively, since G is connected. Each added edge can destroy at most two existing leaves. Hence

    L >= n-k-2(c-1) >= n-k-2floor(k/2)+2
      = n-2k+2+(k mod 2).

Also L>=Delta(G): a star centered at a maximum-degree vertex can be extended to a spanning tree by adding vertices one at a time through an edge to the current tree. Adding such a vertex never decreases the number of leaves. For a graph of order two the star has two leaves, so the inequality still holds.

### Lemma 2: arbitrary external boundaries when L>=3

For L>=4, Lemma 1 gives n-2<=L+2k-4. The elementary identity

    kL/2 - (L+2k-4) = (k-2)(L-4)/2 >= 0

gives kL/2>=n-2. Every A of size at least two satisfies |N(A) minus A|<=n-2; A empty is trivial; and a singleton has boundary at most Delta(G)<=L<=kL/2.

For L=3, Delta(G)<=3. Writing a=|A| and b=|N(A) minus A|, we have b<=3a and b<=n-a. Therefore 4b<=3n (add 3 times the latter to the former). Lemma 1 gives n<=2k+1 when k is even and n<=2k when k is odd. If k is odd, 4b<=6k suffices. If k is even, b<=floor((6k+3)/4)=3k/2, again sufficient. Thus the arbitrary-boundary inequality holds at L=3 as well.

For equivalence with ordinary domination, if A is arbitrary, V minus (N(A) minus A) is an ordinary dominating set: every omitted vertex has a neighbor in A, which lies in this complement. Hence b<=n-gamma(G). A minimum ordinary dominating set A attains b=n-gamma(G). This establishes the equivalent form.

For L=2, Delta<=2 and connectedness gives a path or a cycle. On P12 in path order, A={2,5,8,11} dominates P12, and the six-vertex set just specified totally dominates it.

### Conjectures 259–261

When L>=3, apply Lemma 2 with M,B,S. When L=2 the graph is a path or cycle. Every cycle is regular and self-centered and all vertices have degree two, so each external boundary is empty. On a path of order at least three, M and S are the internal vertices, with boundary the two endpoints; B consists of the endpoints, with boundary at most two. The path of order two is immediate (M and B are all vertices, S empty). Since k>=2 and L=2, each required inequality holds.

### Conjecture 258

If L>=4 and a vertex has at most n-2 even-distance vertices, Lemma 2's bound kL/2>=n-2 suffices. Otherwise some vertex v has n-1 even-distance vertices, since each vertex has a neighbor at odd distance. There is exactly one odd-distance vertex u, which is the sole neighbor of v. A vertex at distance at least three would yield an additional odd-distance vertex on a shortest path; hence all remaining vertices are distance two from v. Thus u is universal. The star centered at u gives L=n-1, and every total dominating set contains u (forced by v); a pair containing u is total dominating, so k=2. Consequently kL/2=n-1 as required. (If the convention excludes v, the bound is only easier.)

For L<=3 take a breadth-first spanning tree T rooted at any v: for each other vertex choose a parent at distance one less from v. Distances from v in T agree with those in G. The even-distance vertices form one bipartition class A of T. In a tree of order n, the sum of degrees over A is n-1, and at least 2|A|-ell_A, where ell_A is the number of leaves in A. Since ell_A<=L, we obtain

    2|A| <= n-1+L.

If L=2, Lemma 1 gives n<=2k, so |A|<=floor((2k+1)/2)=k=kL/2. If L=3, Lemma 1 gives n<=2k+1, so |A|<=floor((2k+3)/2)=k+1<=3k/2. This applies to every root v and completes the proof.

### Sharpness

For a star on at least four vertices, k=2,L=n-1; the even-distance set from a leaf and external boundary of the maximum-degree singleton both have size L. The arbitrary-boundary result is sharp on the same stars. For 260 use P4: both internal vertices are neighbors of the periphery (the endpoints), k=L=2. For 261 use P3: its degree-two center has external boundary of size two, k=L=2. Thus each coefficient 2 is optimal independently.

## Evidence and scope

[Exact Python checker](../sims/wowii258_261.py) enumerates all 995 connected graph-atlas isomorphism classes of orders 2..7, computes total domination by subset search, and maximum spanning-tree leaf count via the standard equality L=n-gamma_c for n>=3 (independent connected dominating set search; K2 handled directly). Every one of the four inequalities holds, and all 116,640 subset boundaries on graphs with L>=3 obey the stronger theorem. Sharpness witnesses are checked. The proof is entirely analytic and does not rely on the checker.

Scoped search on 2 December 2026 for the exact conjecture numbers and the maximum-leaf/total-domination/boundary formulation located the open entries and related literature but no matching prior resolution. The spanning-tree extension argument is elementary and related connected-domination bounds may be known; priority of the four original answers and the general external-boundary product must be assessed independently. The four conjectures are separately numbered statements, not four counts for the companion theorem. No verified increment until independent A/B and priority gates.
