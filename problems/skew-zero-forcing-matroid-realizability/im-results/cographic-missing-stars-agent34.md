# Cographic missing-star forest criterion and one-star 2-SAT completion

Agent34, 2026-12-02. Candidate exact structural criterion for general connected simple cographic matroids; extends cographic-hamiltonian-agent34.md beyond its all-star hypothesis. Independent review and external priority pending.

## 1. Statement

Let H be a connected simple 3-edge-connected graph (so its cographic matroid M=M(H)* is simple). Define A={v: H-v is connected and bridgeless}, the vertices whose stars are mandatory circuit-flat bonds, and B=V(H)-A. Suppose b=|B|>=1. Every realizing symmetric cyclic-row matrix with selected distinct star representatives r_v, v in A, has the following structure.

(i) S={r_v:v in A} is a spanning forest with exactly b connected components (isolated vertices allowed), and each vertex of A has S-degree at most two.

(ii) Form the bipartite incidence graph I on A and the edge labels S, joining v to e iff v is an endpoint of e. This is a union of paths, possibly isolated nodes. The star representative bijection r:A->S is exactly a part-exchanging involutive automorphism of I: map vertex v to r_v and edge e to r^-1(e). Thus all choices of r are obtained by pairing equal-order paths of I, with compatible part types and orientations. An even-order path can be self-paired by reversal; an odd-order path must pair with a different odd-order path of opposite endpoint type.

(iii) For each edge e=uv of H put J_e={r_w: w in {u,v} intersect A}, of size at most two. Let P_e be the components of S-J_e (b+|J_e| of them). Its row is one of the following explicitly determined finite set: partition P_e into blocks, separating the endpoints of every edge of J_e, and take all H edges joining vertices in different blocks. Thus each row has at most Bell(b+2) possible values. Enforce symmetry and R_(r_v)=delta(v) and require every circuit-flat bond as a row. These constraints are necessary and sufficient, over all such forests and path pairings.

(iv) For exactly one bad star B={z}, S is a spanning spider centered at z: each leg is a path from z and all other vertices have degree one or two. Pair its legs involutively with equal-length legs, allowing self; map the i-th good vertex on a leg of length L to the (L+1-i)-th edge on its paired leg. After fixing S and this pairing, all row choices and mandatory coverage can be decided by 2-SAT, with O(m) Boolean variables and O(m^2) symmetry clauses, plus mandatory bond checks. Thus an exact constructive decision by enumerating spiders and leg pairings instead of arbitrary row representatives. This is a polynomial completion theorem, not a global polynomial-time recognition or FPT claim in b alone.

For b=0 the previous Hamiltonian reflection theorem applies. For b>=1 the finite-domain criterion applies even if some vertices are cut vertices. All mandatory bonds can be computed by enumerating partitions and checking both induced sides connected bridgeless; if their number exceeds m reject (the enumeration cost is not included in the stated 2-SAT clause bound).

## 2. Cographic preliminaries

As in the previous theorem, circuit-flat bonds are exactly cuts of bipartitions into connected bridgeless induced sides (singletons allowed). A row R is cyclic in M iff each edge in R joins different components of H-R. In particular every cut, not necessarily a bond, is cyclic. A symmetric matrix of cyclic rows containing all circuit-flat bonds realizes M by the simple-binary chord-splitting argument. Distinct stars in A are mandatory; choose an arbitrary distinct representative r_v for each. Exact incidence gives
R_e intersect S = J_e,
because r_v belongs to R_e iff e belongs to its star row R_(r_v)=delta(v).

## 3. Forest and incidence structure

If S had a cycle T, take an edge of T, which is r_v for a good vertex v. For every H-neighbor w of v, row vw contains r_v and its only possible other selected edge is r_w if w is good. If w is bad or r_w is not on T, the endpoints of r_v remain connected in T-r_v, outside that row, violating cyclicity. Therefore every neighbor w is good and has its representative on T. The set of vertices mapped onto edges of T is nonempty and closed under H adjacency, so connectedness of H forces it to be all vertices, contrary to b>=1. Thus S is a forest. It has |A|=n-b edges, hence exactly b spanning components.

Symmetry on selected star rows is exactly
r_w in delta(v) iff r_v in delta(w).
This means the involution tau(v)=r_v, tau(e)=r^-1(e) is an automorphism of I exchanging its parts. In particular every good vertex has degree in I equal to that of its representative edge node, at most two. Since I is a subgraph of the incidence forest of S, it is a disjoint union of paths. An involutive part-exchanging automorphism pairs connected components of equal order and maps each path to its partner in one of the two path orientations. For even-order paths the parts have equal cardinalities and reversal exchanges them, so self-pairing is possible. For odd order the two endpoints have the same part type, so the partner must have the opposite endpoint type, and no self-pairing works. This precisely describes all bijections satisfying selected-row symmetry.

When b=1, S is connected and every nonroot vertex has degree <=2; it consists of legs from z. I deletes the z vertex node, so each leg of L edges becomes a path of 2L nodes in order e1,v1,e2,v2,...,eL,vL. Part exchange between two legs in these orders forces reversal, giving the explicit formula.

## 4. Row domains and completeness

Fix S,r as above. Every row R_e must contain exactly J_e among S. Hence the components of H-R_e are unions of components of S-J_e. Their partition separates endpoints of each removed S edge, by cyclicity. All edges joining distinct complement components are in R_e (otherwise they connect those components); all edges within a complement component must be outside R_e (otherwise cyclicity fails). Thus the row is determined exactly by this partition and belongs to the domain in (iii).

Conversely any partition separating endpoints of the removed edges gives a cyclic row: each row edge joins distinct blocks, whose vertices cannot be connected in the complement. Even if a block is not internally connected, the actual complement components refine it and the same row remains valid. Its intersection with S is exactly J_e. Symmetry and prescribed star rows ensure the selected assignments, and circuit-flat coverage suffices. This proves an exact criterion for arbitrary b>=1. It is also an explicit finite-domain CSP: choose one row from each domain, prohibit incompatible pairs whenever transpose membership differs, fix selected star rows, and require each mandatory bond at some permitted index. For a required bond C, candidate indices satisfy J_e=C intersect S; if this intersection has size two there is at most one such edge (its endpoints are the inverse representatives), size one at most b possible edges, size zero at most binom(b,2), and size greater than two impossible. Hence each nonstar coverage disjunction has at most max(1,b,binom(b,2)) row indices, not m.

## 5. One bad star: exact 2-SAT

For b=1 all edges have at least one good endpoint. If |J_e|=1, S-J_e has two components, required separated, so row is uniquely their full cut. If |J_e|=2, there are three components. Contracting them in S gives a three-vertex path, where the middle component is incident to both removed edges. The partitions separating the endpoints of both removed edges are only: keep all three separate, or merge the outer two. Thus the two possible rows are the set of all edges between distinct components, or the cut of the middle component. They may coincide, and both are cyclic.

Give one Boolean variable x_e to each edge row, choices 0,1 (duplicate a forced row if needed). For each pair e,f and values a,b with f in R_e^a iff e in R_f^b failing, add the clause (x_e != a) OR (x_f != b). Enforce each selected star row by unary exclusions of wrong values. Every nonempty bond C crosses the spanning tree at least once. If |C intersect S|>2 reject; if one its only possible row index is z-r^-1(s), if two its only possible index is the edge joining the two inverse representatives. Reject if that edge does not exist; otherwise enforce the required row C at this unique index by unary clauses. This imposes every mandatory circuit-flat bond. There are no additional constraints, by Section 4. Standard 2-SAT via implication graph SCCs decides and constructs the completion in polynomial time given the mandatory list, S,r. Row-domain construction uses ordinary graph connected components; symmetry clauses number O(m^2). This proves (iv).

## 6. Diagnostics and negative cases

sims/cographic-missing-stars-agent34.py implements the one-bad-star algorithm independently of the unrestricted mandatory-row assignment oracle in cographic-hamiltonian-agent34.py. All four simple connected 3-edge-connected atlas graphs through order seven with exactly one bad star, ten wedges of small 3-connected blocks, and seven two-triangle bridge-join profiles agree with that oracle (all positive). Direct output witnesses checked for symmetry, cyclicity and every mandatory bond.

Two explicit negatives were tested too. A graph consisting of K7 and K4 sharing vertex z, with one extra edge between the two non-z sides, is 3-edge-connected with only z bad; it has 28 edges and 47 circuit-flat bonds, impossible. Even when the row count passes, K6 and K4 sharing z (no extra edge) has 21 edges and 20 circuit-flat bonds but fails both exact solvers: the cographic matroid is the direct sum of all-star components of unequal orders; K6 fails the complete multipartite theorem and cannot pair with K4. This verifies that one bad star is not itself sufficient. The two examples and 21 positives are finite diagnostics, not the general proof.

The result gives an exact structural reduction for every connected simple 3-edge-connected H. For planar primal graphs with all but one facial boundary induced it gives the spider completion picture when the simplified dual satisfies the hypotheses. General graphic/matroid classification remains open; source Hall--Pfeil--Taylor arXiv:2611.15741v2 does not state this forest criterion. External priority and independent review remain pending; no verified original-count increment.
