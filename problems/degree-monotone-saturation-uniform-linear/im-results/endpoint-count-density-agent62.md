# Endpoint-count obstruction and a stronger diagonal density gap

Agent 62, 2026-12-14, issue [#5170](https://github.com/FlareZ123/sniper/issues/5170). New author-level partial theorems toward Caro–Lauri–Zarb 2015 Problem 8. This does not resolve the all-range linear upper bound; independent review and external priority confirmation remain pending. The main new results are an endpoint-count theorem for cubic PDT graphs, a stricter two-level obstruction, and isolation of the two consecutive degree-four/five classes as the only possible large noncubic-degree-at-least-five branch below density 9/4.

## 1. An endpoint-count lemma

Let L be a finite simple cubic triangle-free traceable non-Hamiltonian graph which is pair-deletion traceable (PDT): L−{u,v} has a Hamilton path whenever u and v are distinct nonadjacent vertices. Let R be the set of vertices which occur as endpoints of ordinary Hamilton paths of L. Define J=L[R], and the feasible-pair graph Q on R, with edge xy iff a Hamilton path has endpoints x,y.

**Theorem 1.** |R|≥6. Moreover, if |R|=6, J has no perfect matching.

**Rotation facts.** An ordinary Hamilton path with endpoints x,y cannot have adjacent endpoints, since L is non-Hamiltonian. A rotation about either of the two unused edges at x reverses a terminal segment while fixing y; the two new endpoints are distinct vertices in R other than x,y. Hence every vertex of Q has degree at least three, and J is edge-disjoint from Q. If |R|=m, then Δ(J)≤m−4, and every vertex has at most m−4 nonpartners in Q among the other R vertices.

More precisely, if p is an unused neighbor of endpoint x on a Hamilton path with other endpoint y, rotation at x using xp replaces x by the neighbor z of p toward x along that path. Thus z∈R−{x,y}, pz is an edge, and yz is an edge of Q (in particular y,z are not adjacent in L). If p∈R has no other neighbor in R, xp is forced to be the path edge incident to x. The same is true if its only other R-neighbor is y, or is adjacent to y in L.

If a,b are the endpoints of a Hamilton path, any common neighbor p of a,b must use exactly one of pa,pb in the path. At least one is necessary because p has degree three and is internal. Both would make the whole path a,p,b, impossible in a simple cubic triangle-free graph.

A square in L has all four vertices in R: delete either opposite pair (nonadjacent by triangle-freeness). The other two square vertices have degree one in the deletion and are the two path ends. Restore the deleted vertices by appending one at each end, using the square edges. Both opposite pairs thereby occur as Hamilton endpoints of L. In particular if m≤5, then J has maximum degree one, so L has no square. Any two vertices then have at most one common neighbor.

**Exclude m≤5.** The rotation facts give m≥4. Suppose J contains an edge, so m=5 and J is a matching plus isolated vertices. Every matched vertex x must use its matching edge in every Hamilton path ending at x, since its partner has no other R-neighbor. The two outside neighbors of x must therefore both be rotation pivots. Every nonneighbor of x in R is a Q-partner, because x has at least three Q-partners. Neither outside pivot can meet another matched vertex of R: the matching partner itself is forbidden by triangle-freeness, and any other matched vertex t would be a feasible endpoint pair x,t with the common pivot unused at both ends. Thus both outside pivots can reach only unmatched vertices of R other than x. Each pivot needs at least two such neighbors, because if its sole possible target were t, the Hamilton path with endpoints x,t could not rotate via that pivot. The two target sets are disjoint by absence of squares, but there are at most three unmatched vertices. Contradiction.

It remains that J is edgeless. Call a neighbor p of x∈R shared if p has another neighbor in R; otherwise private. A private neighbor cannot be a rotation pivot. Every x therefore has at least two shared neighbors. A shared pivot meeting exactly two R vertices x,t forces xt to be absent in Q: if x,t were endpoints, the pivot must be the path neighbor at both x and t, since any rotation through it has no eligible third R vertex. This is impossible. Each x has at most one Q-nonpartner, and the shared pivots' sets of other R-neighbors are pairwise disjoint (no squares). If x had three shared pivots, at most one could meet just two R vertices; the others would meet three. There would be at least 1+2+2=5 distinct other R vertices, impossible. So every x has exactly two shared and one private neighbor; its private edge is forced in every Hamilton path ending at x. Now every pair sharing a pivot is a Q-nonpartner, since that pivot would be unused at both ends. Each x has at least two distinct such other vertices, a contradiction. This proves m≥6.

**Exclude a perfect matching at m=6.** Now Δ(J)≤2, and J is triangle-free. If J has a perfect matching, its components are even paths or even cycles; the possibilities are 3K2, P4+K2, P6, C4+K2, C6.

* In 3K2 every endpoint must use its matching edge. Any pair sharing an outside pivot is a Q-nonpartner, since neither end could use that pivot. Each endpoint has two distinct rotation targets through its two outside neighbors, hence two distinct Q-nonpartners besides its matching partner (the matching partner cannot be a target by triangle-freeness). But only two Q-nonpartners in total are permitted.
* In a path component of order 4 or 6, let x be the second vertex from a leaf p, q the next vertex after x, and t the next vertex after q. The two J-neighbors of x account for all its Q-nonpartners, so x,t are a feasible pair. In a Hamilton path ending at x,t, both xp (p has no other R-neighbor) and xq (q's only other R-neighbor is the fixed endpoint t) are forced at x. Impossible.
* In a C4 component, take x,t opposite. Again they are a feasible pair because x has two J-neighbors. Each of the two J-neighbors of x has only t as its other R-neighbor; both edges are forced.
* In C6 take x,t opposite. They are a feasible pair. Each J-neighbor of x has as its other R-neighbor a vertex adjacent to t, so rotating at x through either would produce adjacent Hamilton endpoints and hence a Hamilton cycle. Again both edges are forced at x.

All cases are impossible. This is an analytic proof, not an enumeration of cubic graphs.

## 2. Upper rooted-deletion obstructions

Suppose G is n-saturated for degree-monotone paths, has exactly degree classes A=S4 and B=S5 of orders a≥12 and b≥14, and let L=G[A], H=G[B]. We use A55 [Corollary 3 and the PDT theorem](pair-deletion-density-gap-agent55.md), A40 [Theorem A](top-attachment-agent40.md), and A12 [fiber rigidity](neighborhood-domination-agent12.md) and [triangle-free lower layer](lower-triangle-fragment-domination-agent12.md). These give:

* L is cubic and triangle-free, H is connected, both are PDT and traceable, each lower vertex has exactly one upward attachment f(a)∈B.
* Let R=R_L and R_H be ordinary Hamilton endpoint sets, F=f(A), S=f(R). S is disjoint from R_H and N_H(F)⊆R_H, so S is independent and anticomplete to F. Thus L is non-Hamiltonian (A12 excludes its endpoint-homogeneous branch).
* |S|≥3; for every t∈F and every v∈B−{t}, H−v has a Hamilton path ending at t (mixed insertion). For every upper nonedge xy, one of H−x or H−y has a Hamilton path from a vertex of S to the other (upper insertion). These are different rooted-path conditions and both are used.
* Every fiber over a nonendpoint of H is a clique in L.

**Theorem 2.** Every vertex of H has internal degree at least three; no degree-three vertex of H belongs to a triangle; |S|≥4. Furthermore H's induced subgraph on its degree-three vertices has girth at least seven (or is acyclic).

Proof of the minimum degree and triangle assertions: given an internal degree-two vertex w, omit one neighbor p and choose t∈S−{w,p} (possible since |S|≥3). A Hamilton path of H−p rooted at t has w as its other endpoint, because w now has degree one. Appending p gives a Hamilton path of H rooted at t, contradiction. Degree zero or one is also impossible by connectedness and minimum degree two from A55's PDT separator theorem. If a degree-three w is in a triangle w,p,q, again choose t∈S−{w,p}. In a Hamilton path of H−p rooted at t, w cannot be the free endpoint (append p); it must be internal and use its two remaining incident edges, one to q. Insert p between w,q to obtain a full H-path rooted at t, contradiction. These are direct applications of rooted deletion criticality; the related almost-hypotraceable graph interpretation (attach a leaf to a nonendpoint root) is known, e.g. Goedgebeur–Zamfirescu, *Gallai's question and constructions of almost hypotraceable graphs*, Discrete Appl. Math. (2018), https://www.sciencedirect.com/science/article/pii/S0166218X18300805. No priority claim is made for the elementary rooted-critical facts in isolation.

Since all original upper vertices have total degree five, internal degree ≥3 implies every fiber of f has size ≤2. By Theorem 1, |R|≥6. If |S|≤3, there must be exactly three two-vertex fibers covering exactly six R vertices. As S consists of upper nonendpoints, each fiber is a clique in L, so J=L[R] has a perfect matching, contradicting Theorem 1. Hence |S|≥4.

For the girth assertion, note that every internal-degree-three upper vertex lies in F, and no member of S can have a neighbor in F. A cycle all of whose vertices have internal degree three therefore avoids S. Use the root-preserving versions of the cubic short-cycle reroutings from [A11](regular-slack-obstruction-agent11.md). We give the details to make clear that H may itself be traceable: only paths starting at S are prohibited.

A square u,w,v,z has no diagonals by the triangle assertion. For its opposite nonedge uv the upper insertion condition gives, after interchanging u,v if necessary, a path P from u omitting v, ending in S. Both w,z are internal (they are neither u nor in S); their two remaining neighbors must be used. Both must be adjacent to u along P, impossible.

For a pentagon u,w,v,b,a,u (without chords), choose the upper nonedge uv, swap the labels/orientation if necessary, and start its deletion witness P at u, omitting v, with fixed terminal root in S. Then P begins u,w, and a,b are consecutive because b is cubic and internal. Use either row of the following table, according to their order (X,Y,Z stand for possibly empty lists, with reverse indicated by rev):

| P | Full path ending at the same root |
|---|---|
| u w X a b Y | u a rev(X) w v b Y |
| u w X b a Y | v b rev(X) w u a Y |

Both add exactly the omitted vertex v. For a chordless hexagon v,a,b,u,c,d,v, choose opposite u,v; interchange them if necessary to start P at u omitting v. The two pairs a,b and d,c are consecutive, because a,d are cubic and internal. Reflect labels if necessary to put the first pair before the second. The four possible orders give:

| P | Full path ending at the same root |
|---|---|
| u X a b Y c d Z | c rev(Y) b u X a v d Z |
| u X a b Y d c Z | b Y d v a rev(X) u c Z |
| u X b a Y c d Z | b rev(X) u c rev(Y) a v d Z |
| u X b a Y d c Z | v d rev(Y) a b rev(X) u c Z |

Every join uses a cycle edge or an original path edge, and the original terminal root is preserved (outside the marked cycle). Thus each contradicts S∩R_H=∅. In the induced degree-three graph a shortest cycle of length 4, 5 or 6 is chordless; triangles were already excluded. This proves the claimed girth bound.

## 3. Density and isolation of the remaining low-density branch

**Theorem 3.** In the large (4,5) two-class case of Theorem 2, put U=B−F and u=|U|. Then u≥6 and 6|E(G)|≥13n+12. More precisely, if F−S is nonempty then u≥|S|+2, and if F=S then u≥|S|+1.

Proof. The H-degree-five vertices are precisely U. By A55's separator theorem, c(H−U)≤u for nonempty U. U cannot be empty since S is nonempty, has neighbors in U and internal degree ≥3. Every S vertex is isolated in H−U; hence c(H−U)≥|S|, or ≥|S|+1 if F−S is nonempty. If equality with u holds, U must be a clique: for nonadjacent x,y∈U, a Hamilton path of H−{x,y}, on removing the remaining u−2 vertices of U, gives at most u−1 components, contradiction. A clique U of size u≥4 has at most u(6−u) edges to F, at most 2u, but its incidences to S are ≥3|S|. In the equality case u=|S| or u=|S|+1 (the only values needing exclusion), 2u<3|S| since |S|≥4. Hence the more precise bounds follow. If u≤5 then F=S (otherwise u≥6); b=|S|+u≤2u−1≤9 contradicts b≥14. So u≥6.

Let c denote the number of degree-four vertices of H. All H-degrees are 3,4,5, so the exact attachment budget gives a=5b−2|E(H)|=2b−2u−c. Consequently 6|E(G)|−13n=2b−a=2u+c≥12.

**Theorem 4.** For n≥174, any n-saturated graph with maximum degree at least five and e<9n/4 has exactly the two degree classes four and five, with a≥12,b≥14, and hence satisfies Theorems 2–3. In particular every n-saturated graph with maximum degree at least five at n≥174 satisfies e≥ceil(13n/6)+2.

The new key observation for multiple classes is as follows. Suppose A=S4 has a≥12 vertices, its immediate next degree class B=S5 has b≥14, and C contains all z≥1 remaining higher-degree vertices. By A55 each lower vertex has exactly one external edge into B, and A is the minimum class. Its attachment map has at least two distinct values because a≥12 and no upper vertex has total degree >5 within B's class. For each v∈B choose a lower x whose attachment differs from v. Inserting xv promotes v to degree six; the increasing Hamilton witness contains the entire block {v}∪C after all other vertices, whose degrees are at most five after insertion. Hence v must have an old neighbor in C. (The inserted edge goes to degree-five x, so it cannot supply the required adjacency in this block.) Summing these edges gives e(B,C)≥b, while H=G[B] is PDT and has internal degree sum ≥3b by A55. Therefore
  5b = a + 2e(H) + e(B,C) ≥ a+4b,
so a≤b. In turn 2e(G)≥4a+5b+6z≥(9n+3z)/2. This excludes every such multilevel branch below 9n/4, including a singleton highest class, without bounding the maximum degree.

For the other branches, retain the exact A41/A55 class-count bounds and notation from A55 Theorem 4 and A40 Theorem B. If a=|S4|≤11, then 2e≥5n−72. If a≥12 and the next nonempty class is a singleton, 2e≥5n−71. Both exceed or meet 9n/2 at n≥174. Otherwise a≥12 and the next degree q≥5 has class B of size b≥2. The unique upward attachment lemma makes A the minimum degree class and gives a≤qb; write h=n−a. Thus 2e≥4n+(q−4)h. If q≥9, n≤(q+1)h and 2(q−4)≥q+1, giving 2e≥9n/2. If 6≤q≤8 and b≥2q+4, A55's internal degree sum bound strengthens n≤(q−2)h; again 2(q−4)≥q−2 gives the threshold. In the small-next-class cases q=5,6,7,8 and b≤2q+3, we have a≤q(2q+3)≤65,90,119,152 respectively. Then 2e≥qn−(q−4)a≥9n/2 for n≥174 (check each of the four explicit bounds). The remaining q=5,b≥14 case was treated above if C nonempty, and otherwise is precisely the two-class regime of Theorems 2–3. The global additive consequence follows because 9n/4≥13n/6+2 at n≥174, and in the remaining branch Theorem 3 gives the same additive bound exactly.

## 4. Evidence and next target

The companion [EndpointCount62.lean](../formal/EndpointCount62.lean) is a standalone Std Lean 4.36.0-rc2 file, run with `lean --error=hasSorry -DwarningAsError=true`; all thirteen named arithmetic declarations passed with only standard axioms (propext, Quot.sound, and Classical.choice where applicable). The graph-theoretic rotation and rerouting proof is analytic, not claimed end-to-end formalized. The endpoint-count argument avoids any finite graph enumeration; the short-cycle tables are adapted from A11 with fixed-root preservation. The inherited A41/A55/A40/A12 mathematical premises and the new graph proofs require independent review. The strict e≥ceil(13n/6)+2 result and the 9/4 isolation theorem do not settle the original all-order upper bound. The remaining major low-density cases are the regular cubic branch, max-degree-four graphs, and the large two-class (4,5) branch; in the latter at least four distinct attachment roots, at least six unladen upper vertices, upper minimum internal degree three, and a high-girth cubic induced upper core are necessary. No original-problem-count change.
