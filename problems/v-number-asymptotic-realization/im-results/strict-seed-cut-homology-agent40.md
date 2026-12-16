# Cut homology, outside-component rank, and vertex connectivity of strict seeds

Agent 40, issue #4272, 2026-12-12. Author-level analytic companion theorems, independent review and external priority pending; no new original-problem count. These statements concern the regularity-two strict-seed complement H of [A67's characterization](quadratic-cover-and-seed-agent67.md).

## Hypotheses

H is nonempty, finite, simple, K4-free and without isolated vertices. Every edge belongs to at least two triangles, every independent triple has two distinct nonadjacent common neighbors (I3), and the triangle boundary map of its clique complex is injective over a field K. Hence every induced clique complex has H_2=0 and no higher chains. Write b(F) for the dimension of its H_1 over K and c(F) for its number of connected components; chi(F)=c(F)-b(F)=|V(F)|-|E(F)|+#triangles(F). For any two nonadjacent vertices, their common-neighbor graph is a forest: a cycle in it suspends to a nonzero 2-cycle. (For adjacent vertices it is independent by K4-freeness.)

H is connected. Otherwise every nontrivial component must contain a nonadjacent pair: a clique component of size at most three cannot satisfy the edge-codegree condition. Such a pair and any vertex in a different component violate I3.

## 1. Exact cut Euler identity

Let A be a nonempty proper vertex set, and C a connected component of H-A. Let A_C be the union of those components of H[A] having an edge to C, so A_C is nonempty and the induced U=H[A_C union C] is connected. Every triangle containing an A_C--C edge is in U, since a third vertex outside C and A_C could not be adjacent to both endpoints. Let e_cross and t_cross count edges and triangles meeting both sides. Each crossing triangle contains exactly two crossing edges, so

    D_C := t_cross-e_cross
         = (1/2) sum_{xy crossing} (codegree_H(xy)-2) >= 0.

The equality is exact, with D_C an integer. Euler characteristics give chi(U)=chi(H[A_C])+chi(C)+D_C. Since U,C are connected and have no H_2,

    b(C)=chi(H[A_C])+b(U)+D_C.                       (1)

Thus if H[A] has acyclic connected components (in clique homology), every outside component has b(C)>=1. In particular deleting any induced connected acyclic complex leaves no component with trivial first homology.

Take A=N[v], a cone. No vertex is universal: otherwise its link is triangle-free, contains an edge by the codegree condition on an incident edge, and that link edge has only v as common neighbor. Thus X=H-N[v] is nonempty, and (1) gives b(C)>=1 for each component C of X. The global identity is

    b(X) = c(X)+b(H)+D,                              (2)

where D is the sum of crossing excesses (all crossing edges for the partition N[v], X). In particular

    e(X)-#triangles(X) >= |X|+b(H).

Every component has at least four vertices, since all clique complexes on at most three vertices have H_1=0. Consequently every vertex has at least four nonneighbors, so Delta(H)<=|V(H)|-5. For a closed surface all codegrees are two and D=0: b(X)=c(X)+b(H).

## 2. Deletion of an arbitrary independent set

Let Q be nonempty and independent. For each component C of H-Q, A_C is exactly the nonempty set Q_C of Q-vertices having a neighbor in C. By (1), b(C)=|Q_C|+b(U)+D_C>=1. In particular C has a nonadjacent pair x,y (a clique complex on a clique is a simplex).

If q in Q is not in Q_C, then {q,x,y} is independent with no common neighbor. A common neighbor cannot lie in Q since Q is independent, and cannot lie outside C in H-Q since it sees x. This violates I3. Thus **every component C of H-Q meets every q in Q by an edge**, and

    b(C) = |Q|+b(H[Q union C])+D_C >= |Q|.           (3)

This strengthens the earlier outside-cycle statement for pure complete-bipartite links to arbitrary independent Q, and controls each component separately.

A useful size bound follows. Delete one chosen edge per triangle of C (duplicates only reduce the number of deletions). The remaining graph is triangle-free and has at least e(C)-t(C) edges, so Mantel gives e(C)-t(C)<=floor(|C|^2/4). Therefore b(C)<=floor((|C|-2)^2/4). In particular each component of H-Q has at least 2+ceil(2 sqrt(|Q|)) vertices. Taking a maximum independent set of size alpha proves n>=alpha+2+ceil(2 sqrt(alpha)). The same bound with |Q| replaced by 1+b(U)+D_C applies to a component outside a closed neighborhood. The Mantel argument is field independent: it is purely a graph-edge bound applied to the Euler formula.

## 3. Five-vertex-connectivity

**Theorem.** Under the preceding hypotheses and minimum degree at least seven, H is 5-vertex-connected. The degree hypothesis is supplied in the strict-seed application by [A73's minimum-degree-seven theorem](strict-seed-min-degree-seven-agent73.md).

Suppose A is a separator with 1<=|A|<=4. All components of H-A have internal minimum degree at least 7-|A|>=3, hence contain a graph cycle and a nonadjacent pair (otherwise a component is a clique of size at least four). Fix two different components C,D. For each nonadjacent pair x,y of C, put S=N(x) intersect N(y) intersect A. For every z in D the triple x,y,z is independent. All of its common neighbors lie in A, since no edge joins C to D. Thus z sees a nonadjacent pair in S. If S contains just one such pair, every z in D sees both members, and H[D] is a subgraph of their common-neighbor forest, contradicting its cycle. If S contains none, I3 fails. So S contains at least two distinct nonadjacent pairs, hence |S|>=3. The same holds for any choice of C and nonadjacent pair in it.

If H[A] is C4, the only two independent pairs in A are its diagonals. Both must occur in S, so S=A is a cycle in the common-neighbor graph of x,y, impossible.

In every other case all induced clique complexes on subsets of A have H_1=0. To check this elementary small-order fact, a shortest simple cycle not generated by triangle boundaries must be chordless of length >=4 (a chord splits a cycle into shorter cycles, while a triangle bounds). On at most four vertices it can occur only in the induced C4 itself. Consequently chi(H[A_C])>=1, and (1) gives b(C)>=1 for each component. No vertex in C can be universal in C because its clique complex would then be a cone. Each x in C therefore has a nonadjacent partner y in C. From the preceding bound on S we obtain that every vertex of C sees at least three members of A.

For |A|<=2 the S bound is already impossible. For |A|=3 every x in C sees all A; A contains a nonadjacent pair by the S argument, putting the cyclic graph C in a common-neighbor forest, impossible. Finally let |A|=4. Each x in C misses at most one member of A. Let M be the set of members of A missed by at least one x in C.

* If |M|<=1, at least three A-vertices see all of C. They cannot be a triangle (any vertex of C would complete a K4). A nonadjacent pair among them gives the forest contradiction.
* If |M|=2, choose x,y missing different members of M. These two must be adjacent, because their shared A-neighborhood has size two and would violate |S|>=3 if they were nonadjacent. The other two A-vertices are their common neighbors, hence nonadjacent by K4-freeness. Both see all C, giving the forest contradiction.
* If |M|>=3, choose x,y,z missing three different A-members. They are pairwise adjacent by the same S bound. The fourth A-member sees all three, forming K4.

All cases are impossible, proving 5-connectivity (H has more than five vertices by minimum degree seven).

## 4. A cycle-space version of the mask-component pivot theorem

The following is related to, and gives a topological refinement of, [A73's component-resolved pivot-resource theorem](component-resolved-rank-agent73.md). Fix v, L=N(v), X=H-N[v], and S_x=N(x) intersect L. Each L[S_x] is a forest by the common-neighbor property for v,x. Define a finite multigraph J: its vertices are the individual connected components of L[S_x], labeled by x; for every outside edge xy and a in S_x intersect S_y, put one edge between the corresponding x- and y-components containing a, projecting to the edge xy of H[X]. Empty masks contribute no vertex. Orient each J edge consistently with its projection, and denote the chain projection pi.

**Theorem.** The map from Z_1(J;K) to H_1(clique X;K), given by pi followed by passage to homology, is injective. Every vertex of J has degree at least two. In particular J is simple (parallel edges project to the same xy and would give a kernel 2-cycle in the graph chain space). With c(J) denoting its number of components,

    b(J) <= b(X),       c(J) <= c(X)+b(H).            (4)

Here b(J) is graph cycle rank, with no triangles filled in J.

Proof of injectivity: let z be a graph 1-cycle of J whose projected 1-cycle bounds a 2-chain in X. For each J-edge corresponding to xy,a use the oriented triangle [x,y,a] with its coefficient in z. Its boundary consists of the projected xy edge and two cross edges to a. Since z is a graph cycle, for each mask component T of x the coefficients of the cross edges x--a, a in T, sum to zero (the signs agree with the divergence of z at that component). A zero-sum 0-chain on a tree is the boundary of a 1-chain on the tree, by moving coefficients along the unique paths to a root. Cone that tree chain to x, choosing signs to cancel all cross-edge coefficients. The remaining boundary is pi(z) plus a 1-chain supported on L. Both are cycles since L and X are disjoint and the total boundary is a cycle. Cone the L-cycle to v and subtract the assumed filling in X. The resulting 2-chain has zero boundary. Its coefficients on the triangles xy,a (two outside vertices, one link vertex) are exactly the original coefficients of z; all added triangles have other types. Hence if z is nonzero it is a nonzero 2-cycle, contradiction. This proof works in every field and does not assume that J maps injectively on edges or vertices.

Degree bound: summing the codegree>=2 of edges xa for a in a tree component T of S_x counts at least 2|T| triangle incidences. Triangles with two L-vertices contribute 2(|T|-1); the rest, with another outside vertex, are precisely the incidences at the J-vertex. Thus its degree is at least two.

The identity e(J)-v(J)=D follows because the crossing triangles for the cut N[v],X consist of sum_x e(L[S_x])=sum_x(|S_x|-c(S_x)) triangles of the two-link type and e(J) of the one-link type; the crossing edge count is sum_x |S_x|. Now (2) reads b(X)=c(X)+b(H)+e(J)-v(J), while b(J)=e(J)-v(J)+c(J). Subtracting gives the second inequality of (4). In a closed surface D=0, so J is a union of cycles of minimum degree two, and their projections are homologically independent in the outside complex. This gives an explicit graph-chain witness for the earlier surface boundary-rank budget.

## 5. Proof status and use

Sections 1--4 are analytic, unbounded-order arguments. Section 3 alone invokes the prior minimum-degree-seven theorem. The scalar cut identity, Betti inequalities, component bound, and degree consequences have also been checked in Lean 4.36.0-rc2 with warningAsError; see [StrictCut40.lean](../sims/StrictCut40.lean). The homological arguments, graph case analysis, and Mantel application are not fully Lean formalized. These companion results constrain the still-open strict-seed existence problem and give stronger safe pruning inequalities for finite and support-rank searches. No whole original open problem is claimed resolved.
