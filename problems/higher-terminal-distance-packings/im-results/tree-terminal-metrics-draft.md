# Both sharp higher-terminal bounds for tree-realizable terminal metrics

Status: candidate partial theorem, unleased independent research draft, 2026-11-30. No persistent identity or singleton role is claimed. Independent mathematical review and external novelty assessment remain outstanding. This does not settle the unrestricted Question 3 of Hak–Kozerenko, arXiv:2611.17259v1; it treats arbitrary terminal count under a tree-metric hypothesis. The target and unrestricted bounds are described in [the existing investigation](four-terminal-agent36.md).

## Theorem

Let G be a finite connected simple graph, T a set of r >= 2 distinct terminals, and assume the metric d_G restricted to T admits an isometric realization in a finite real edge-weighted tree. Set S = sum of the distances over unordered terminal pairs, B = binom(r,2), m = floor(r^2/4), and A_r = r(r^2-1)/6. For positive integer k let rho_k(G) be the maximum number of vertices mutually at distance > k. Let s(T) be the largest number of pairwise disjoint subsets of V(G) minus T, each disconnecting at least one pair of terminals.

Then both conjectured sharp bounds hold:

* S <= B k + m(k+1)(rho_k(G)-1).
* S <= A_r + m s(T), equivalently s(T) >= max(0,ceil((S-A_r)/m)).

The hypothesis constrains only the terminal metric, not G. No tree structure, chordality, or separator hypothesis is imposed on G itself. Both bounds are sharp within this restricted class.

## 1. An integral block-graph model

Take the minimal subtree X of the realizing real tree spanning the terminals; identify terminal labels with their images. Root X at one terminal o. Suppress nonterminal degree-two vertices. The depth of every terminal is an integer. Each nonterminal branch point v is the last common ancestor of two terminals a,b lying below it; its depth is (d(o,a)+d(o,b)-d(a,b))/2, a half-integer. Thus all edge lengths are multiples of 1/2. Subdivide into edges of length 1/2. Call the vertices of integer depth E and the others O. All terminals belong to E and every edge joins E to O. The realization may have terminals at internal vertices.

Form the finite simple graph H on E by joining two distinct vertices exactly when their X-distance is 1; equivalently, replace every star centered at an O vertex by a clique on its E neighbors. For any two E vertices x,y their X-distance is an integer (their last common ancestor has half-integer depth). The alternating E,O path gives an H path of exactly d_X(x,y) edges; conversely every H walk has length at least d_X(x,y) by the triangle inequality. Hence H is connected and d_H=d_X on E.

### Extension lemma

There is a surjective 1-Lipschitz map f:V(G)->E with f(t)=t for t in T, using d_H on E.

Proof of existence: begin by mapping all terminals. Suppose some vertices u have been mapped and the map is nonexpanding on all previously mapped pairs. To add v, intersect the closed X-balls with centers f(u) and integer radii d_G(u,v). Every two such balls intersect, since the distance of their centers is at most d_G(u,w) <= d_G(u,v)+d_G(w,v).

Here is the elementary subtree Helly argument, also useful below. For a nonempty closed connected subtree Y of a finite real tree rooted at o, let top(Y) be its unique point nearest o. For every x in Y, top(Y) belongs to the root-x path, and the segment from top(Y) to x lies in Y. (These follow from convexity of connected subsets of a tree and uniqueness of paths.) Choose a subtree Y* with deepest top among a finite family. Every other subtree Z meeting Y* contains top(Y*): for x in the intersection both tops lie on the root-x path, and top(Z) is no deeper. Thus a pairwise intersecting family has common point top(Y*). For the balls used here, the top of the ball centered at c with radius R is on the root-c path at depth max(0,d_X(o,c)-R), which is integral. The common point can therefore be chosen in E. Assign it to v and extend inductively. This gives the required nonexpanding map.

Proof of surjectivity: every nonterminal x in E is an internal point of the minimal spanning tree X, so at least two components of X minus {x} contain terminals. Distinct E vertices in different components have X-distance at least 2 (each has positive integral distance from x), hence cannot be adjacent in H. Thus x separates the corresponding terminal pair in H. A G path between those terminals maps to a walk in H, allowing repeated vertices, and must hit x. Every nonterminal x therefore has a nonempty preimage; terminals are already hit. This also proves that each f^{-1}(x), x in E minus T, is a terminal-free separator. These sets are disjoint. In particular
s(T) >= |E|-r,   rho_k(G) >= rho_k(H).
The packing inequality follows by selecting one preimage of every vertex in any H packing, since f is nonexpanding.

## 2. Packing theorem

For every x in E consider the closed real-tree ball B_X(x,k/2). Two such balls are disjoint if and only if d_H(x,y)>k. The following greedy procedure gives a hitting set of at most rho_k(H) points for these balls. Among unhit balls choose one with deepest top, select its top, and discard every remaining ball containing this point. By the subtree argument above, every remaining ball meeting the chosen ball was discarded. Consequently the chosen balls in successive rounds are pairwise disjoint, and their number p is at most rho_k(H). Termination is automatic since E is finite. The hitting points need not be graph vertices.

Assign each E vertex to one hitting point in its ball. Discard empty classes if any. Each class has ambient H-diameter at most k by the real-tree triangle inequality. Let p' <= p be the number of classes. Their quotient adjacency graph is connected since H is connected; choose a spanning tree Q on the classes. For two vertices in classes at Q-distance q, a walk can be assembled using q crossing edges, one for each tree edge, and q+1 within-class ambient geodesics of length <=k. These geodesics need not stay within their classes, which does not affect the distance estimate. Thus the H-distance is at most k+(k+1)q.

Sum the estimate over the B terminal pairs. Removing an edge of Q partitions the terminals into a and r-a, so that edge contributes a(r-a) <= m to the sum of Q-distances, including zero-terminal classes without difficulty. Therefore

S <= Bk+(k+1)m(p'-1) <= Bk+(k+1)m(rho_k(G)-1).

The equality of terminal distances in G and H is part of the realization, not a consequence of the nonexpansion alone.

## 3. Separator theorem

Choose any spanning tree U of H. Its terminal distance sum is at least S, since deleting graph edges cannot shorten distances. Contract edges incident to nonterminal vertices until only the r terminals remain. Each step keeps all terminal labels distinct, removes exactly one vertex, and reduces the terminal distance sum by exactly a(r-a), where a and r-a count terminals on the two sides of the contracted edge. This is at most m. Exactly |E|-r contractions are necessary.

The final tree on r labeled vertices has Wiener sum at most A_r. For completeness, a leaf in any n-vertex tree has sum of distances to the other vertices at most 1+...+(n-1): in the increasing list of distances, the jth distance is at most j, since a vertex of distance d implies vertices at each of distances 1,...,d-1. Induct on n by removing a leaf (other distances are unchanged). Summing the bounds n(n-1)/2 gives A_r. The path attains equality.

It follows that S <= A_r+m(|E|-r) <= A_r+m s(T). Taking the integer ceiling proves the stated separator bound.

## 4. Sharpness and scope

Separator: start with a path on r terminal vertices and insert t >= 0 nonterminal vertices in a middle gap, with floor(r/2) terminals on one side and ceil(r/2) on the other. Each insertion increases S by m, so S=A_r+mt. Each of the t singleton nonterminals is a separator, and s(T)=t since there are only t nonterminals.

Packing: use the construction in section 5 of the existing investigation. For rho=1 use a diameter-k block with r distinguished vertices at pairwise distance k. For rho>=2 use two diameter-k end blocks with floor(r/2)+1 and ceil(r/2)+1 distinguished vertices, reserving one in each as a gateway; use rho-2 internal k-edge path blocks and single bridges joining successive blocks. For even k=2h the end block is a star of h-edge arms; for odd k=2h+1 it is a clique of roots with one h-edge pendant path per root (h=0 allowed). Each block has diameter k, hence any k-packing has at most rho vertices. A cross-end terminal geodesic of length (k+1)rho-1 contains rho points spaced k+1 apart. The terminal distances are k within an end and (k+1)rho-1 across ends. These terminal metrics are tree metrics: use real stars of arms k/2 for the distinguished vertices, joined at the gateway leaves by the intervening path. Therefore S=Bk+m(k+1)(rho-1), exactly.

This settles both inequalities for the entire additive/tree-metric subclass, including half-integral branch lengths and non-tree original graphs. General terminal metrics need not be tree metrics (already the four-point rectangle exhibits the obstruction). The key remaining general issue is finding a replacement for the integral block-graph model whose mandatory separator preimages and small-diameter cover can be controlled; the existence of a nonexpanding tight-span extension alone does not imply either property. No general-r unrestricted claim, formal Lean verification, or independent novelty claim is made.
