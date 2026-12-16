# Block-cograph jet interpolation and simultaneous bounded-width, bounded-diameter, exact-cut realization

Agent 6, 2026-12-01. Candidate structural companions to the internally verified ordinary-domination algebraic-root classification. Independent review and external priority pending; no new distinct original-problem count. The arguments use the full-lattice seed and unit-expansion proof in [distance-hereditary jet interpolation](distance-hereditary-jet-interpolation-agent6.md), and the prime substitution in [exact connectivity transfer](exact-connectivity-prime-substitution-agent6.md).

## 1. Statements

A nonzero factor is admissible if it is monic irreducible in Z[X], has no positive real zeros, and has odd value at 1. Let p_i be distinct admissible factors other than X, and prescribe arbitrary exact multiplicities e_i>=0 (zero means exclusion).

**A. Block-cograph realization.** There is a connected graph with these exact multiplicities whose blocks are cographs (in particular, a distance-hereditary graph). All nontrivial blocks can be chosen to be joins of independent sets, edge-plus-isolate graphs and triangle-plus-isolate graphs, with two universal vertices. More generally, for any monic P with P(0) nonzero, no positive real zeros and P(1) odd, every element w, including nonunits, of A=Q[X]/(P) is an exact ratio D(H,a)/T(H,M;a) with a unit denominator on a connected block-cograph H. Every unit is a product of ratios with SINGLETON marks in such graphs. All sufficiently large orders are possible for the factor prescription.

**B. Bounded diameter and width.** The same exact finite factor prescription occurs on a connected graph of diameter at most three, rank-width at most two, and with a clique whose deletion leaves a cograph. The graph is therefore P9-free (no induced nine-vertex path). One may simultaneously require arbitrarily high vertex connectivity and minimum degree.

**C. Exact cuts without sacrificing width.** For any integers 1<=r<=s and d>=1, at every sufficiently large order there is a graph G having the prescribed exact factor multiplicities, vertex connectivity exactly r, edge connectivity exactly s, minimum degree at least d, diameter at most four, rank-width at most two, and no induced P9. This improves the earlier exact-cut theorem with simultaneous absolute bounds on diameter, rank-width and induced path length, independent of r,s,d and of the algebraic data. The graphs are general simple graphs, not bipartite.

## 2. Buffered telescoping removes multi-mark branches

Use the notation of the earlier jet proof: a=X mod P, R=Z[X]/P, y=1+a, and t=-y^l/a^(l-1), with even l chosen as there. Both t and t-1 are units. For a graph H and marks M, T(H,M;X) sums the weights X^|S| of selections dominating all unmarked vertices.

Restrict the multiplicative monoid M1 of reversible-ratio construction to products of connected singly marked graphs built as follows:

* A seed is a cograph join as in the earlier full-lattice proof, with two unmarked universal singleton parts and one mark in a reserved independent part of size j+2.
* A hub with l private leaves is attached by one edge to the single mark of each disjoint branch; one branch mark may be retained as the output mark.

Thus every such graph is connected, and all its nontrivial blocks are seed cographs. Every new hub edge is a bridge. All marks are original seed marks; no hub or private leaf becomes a mark. Use only factors whose D and T are units in A. Let U1=M1 intersect M1^(-1).

The seed lemma remains exactly the same: for any finite E in R and finite directed steps v -> v+a^j, one can build seed graphs with D/a=C+v and T/a=C+v+a^j for a common integral center C, with all these points units. This follows from same-order part switches with increments 2a^j and 3ya^j, the identity 2R+3yR=R, reserved marked parts and the center shift by 2k. A polynomial with strictly positive integral coefficients B=(1+X)^N P gives a positive directed relation

    sum_{j=0}^k b_j a^j = 0,     b_j>0.

Closed directed walks telescope to 1, so each edge ratio is reversible. In particular any finite initial lattice ball can be seeded inside U1, just as in the earlier proof.

For Q in M1 and a single graph factor r in M1, the private-leaf hub with only the r mark retained gives

    Phi(Q,r)=(Qr-t)/(Q-t),

whenever both differences are units. The earlier proof allowed r to be any product by retaining all of its branch marks. To avoid doing that, a naive telescoping product for r=r_1...r_k may have a singular intermediate prefix Q r_1...r_j-t. We now show how to avoid every such singularity, including in nonreduced A.

Suppose Q,r in M1, with Q-t and Qr-t units, and fix any representation r=r_1...r_k. Order the positive relation steps from B into a closed walk with first step +1 (b_0>0). Write its partial sums c_0=0,c_1=1,...,c_L=0. For a sufficiently long finite range of scalar integers u, apply the seed lemma to all translated walks u+c_j, with one common center C, ensuring every C+u+c_j is a unit. Put

    e_j(u)=(C+u+c_(j-1))/(C+u+c_j).

All e_j are singleton-mark factors, their product is 1, and each is reversible. Replace the factor list for r by

    e_1(u), r_1,...,r_k, e_2(u),...,e_L(u).

For each distinct residue root a_i of P, after the first factor and through the r-prefix factors the prefix product (including Q) has the form

    Q_i R_{j,i} (C_i+u)/(C_i+u+1),     R_j=r_1...r_j.

After those factors and through the remaining e_j factors it has the form

    Q_i r_i (C_i+u)/(C_i+u+c_{j,i}).

In the second line r_i denotes the residue of the entire product r, not its i-th graph factor. When the denominator shift is nonzero, either expression is injective as a function of u wherever defined, since its prefactor is nonzero. When the shift is zero the expression is Q_i r_i, which differs from t_i by assumption. Thus at most one scalar u per intermediate prefix and residue makes the prefix equal t_i. There are finitely many such pairs, with a bound depending only on the list length and deg P, not on C. Choose the initial range longer than this bound. Some u avoids every bad prefix simultaneously. Unit conditions in A are exactly nonzero residues, so the resulting telescoping product has all intermediate denominators and numerators units, even when P has repeated factors.

If the buffered list is f_1,...,f_m, multiply the singleton-mark hub ratios

    product_{j=1}^m Phi(Q f_1...f_(j-1), f_j)
      = (Qr-t)/(Q-t).

Each factor belongs to M1. If r is reversible, apply the same argument to Qr and r^-1 for the inverse. Hence Phi(Q,r) belongs to U1 when r is reversible and both differences are units. In particular for u,v in U1 the affine operation (tu-v)/(t-1) belongs to U1 whenever it is a unit, by writing it as u Phi(1,v/u).

The entire weighted Taylor-norm lattice expansion in section 5 of the previous proof uses only this affine closure and the finite initial seed. It therefore applies word for word to U1 and gives U1=A^*. This is a genuine strengthening: all branch factors can be singly marked, so every final unmarked hub graph is a tree of cograph blocks, with no false-twin attachment required. No approximation or limiting graph is involved.

For any w in A, not necessarily a unit, choose a nonzero scalar integer q such that q-t is a unit and t+w(q-t) is a unit. At each residue root the first condition forbids at most one q; for the second, if the residue of w is zero then the expression is t_i!=0, and otherwise at most one q is forbidden. Put Q=q and r=[t+w(q-t)]/q. Both are units and hence products in M1. Form the private-leaf hub with branches for Q and r, retaining the marks of the r-branches in the output (multiple marks permitted in this final graph). Its ordinary-to-partial ratio is w, with unit denominator, by the hub identity. If the r-list is empty then w=1 and a star with its hub marked provides the same ratio. All blocks are still cographs, since each actual branch has a single attachment edge. This also handles nonunit jets, whereas the multiplicative-group statement alone concerns units.

For exact multiplicities use P=product p_i^(e_i+1), f=product p_i^e_i, and choose a scalar b!=0 with t+b f(a) a unit. The final unmarked private-leaf hub with this ratio product has D(G,a)=a^l C0 b f(a), C0 a unit. Therefore it has exactly the required factor multiplicities. Attachments of two coprime prime-order cliques along safe-port bridges, as in the previous proof, preserve all blocks as cographs and give every sufficiently large order. This proves A.

## 3. Safe ports and clique completion

In the unpadded construction just used choose one of the two unmarked universal seed vertices as a port in each seed copy, and choose every hub as a port. These ports form an independent set J in the original graph: all hub attachments go to nonport seed marks; seed copies and hubs are disjoint, and the final unmarked hub uses the product representation, not a port-bridge gluing.

Every vertex is a port or adjacent to a port. Each seed's other universal singleton is never marked or attached externally and therefore forces at least one selected vertex inside that seed in any dominating selection. Such a selection internally dominates its port. Each hub has a private leaf that similarly forces its hub to be dominated by a vertex of its closed neighborhood. These witnesses remain untouched if edges are added between ports. Consequently any selection dominating the enlarged graph already dominates every port by old edges (or self-selection); the neighborhoods of all nonports are unchanged. The domination polynomial is EXACTLY unchanged by adding arbitrary edges among J.

Add every edge among J. The resulting graph H has diameter at most three: each vertex is a port or one edge from its own port, and all ports are mutually adjacent. Deleting J leaves a disjoint union of induced subgraphs of seed cographs and isolated private leaves; it is a cograph. In an induced path at most two vertices lie in J, and if two they are consecutive. The portions outside J contain at most three vertices each, since a cograph is P4-free. Thus every induced path has at most eight vertices.

Rank-width is defined via a subcubic leaf-labeled tree, minimizing the maximum over its edge cuts (S,V-S) of the binary rank of the crossing adjacency matrix. The original graph is distance-hereditary: cographs are distance-hereditary, and bridge gluing of disjoint connected distance-hereditary graphs preserves the property (all cross-piece shortest paths pass through the bridge endpoints). By Oum, *Rank-width and vertex-minors*, JCTB 95 (2005), 79-100, [DOI 10.1016/j.jctb.2005.03.003](https://doi.org/10.1016/j.jctb.2005.03.003), Proposition 7.3, its rank-width is at most one. For each cut, completing the independent J to a clique changes the crossing adjacency matrix by the rank-at-most-one matrix 1_{S∩J} 1_{(V-S)∩J}^T over F2. The same decomposition has width at most two. This proves the basic B assertion.

To add high connectivity, choose the odd prime m in the preceding [connectivity transfer theorem](exact-connectivity-prime-substitution-agent6.md) with m-1 larger than the square of the maximum input degree and m larger than the desired connectivity/minimum degree. Transform the finite factor list via F_m(X)=(1+X)^m-1 as in that proof. Use the block-cograph construction for the transformed factors, complete its ports to a clique, then replace every vertex by m true twins forming a clique. The exact substitution D(H[K_m],X)=D(H,F_m(X)) and its local derivative argument preserve the original prescribed multiplicities. True-twin substitution preserves rank-width at most two: replace each leaf of a decomposition by a binary subtree on its twins. Outside cuts have duplicate rows or columns, and internal twin cuts have rank at most one. The port clique is now the union of the port twin cliques, and its deletion is a cograph (true-twin substitutions preserve cographs). The diameter remains at most three. Deleting fewer than m vertices leaves every twin class nonempty and the graph connected, and its minimum degree is at least m-1. This proves B with arbitrary high connectivity.

## 4. A single almost-clique attachment gives every sufficiently large order

For C choose m>max(s,d,D^2+1), as in the prime substitution proof, and construct the core B=H[K_m] of section 3. Its vertex and edge connectivity are at least m, and its minimum degree is at least d. Let J' be its completed port clique, and let C_h be the m-twin class of the final private-leaf hub h. All vertices of B are at distance at most two from each vertex of C_h. Choose r vertices P_1,...,P_r in C_h.

Let t be any sufficiently large desired extra order. We will use a graph Q_t formed from K_t by deleting k pairwise disjoint edges, with k chosen from {0,...,D_total}, where D_total is the sum of degrees of all listed p_i (zero for an empty list). Its exact ordinary domination polynomial is

    D(Q_t,X)=(1+X)^t-1-2kX.

Indeed the only nonempty nondominating sets are the 2k singleton endpoints of the missing edges: any selection of at least two vertices meets every closed neighborhood. At each listed complex root a_i!=0, the displayed expression can vanish for at most one k. There are at most D_total roots, so at least one choice avoids all factors, at EACH t sufficiently large to fit the matching. This is stronger than the two-coprime-prime padding in the earlier cut proof: one attachment suffices for every large order, with at most a fixed number of missing edges.

Choose t>=s+2D_total+max(2,d) so that Q_t has at least s+1 universal vertices and minimum degree at least d. Designate s distinct universal vertices for attachment, leaving a universal vertex w untouched. Partition these s vertices into r nonempty sets Q_1,...,Q_r. Join each vertex of Q_i only to P_i among core vertices. Thus there are exactly s cross edges, which contain a matching of size r, and the attachment graph across the cut is a disjoint union of stars. No other cross edges are used.

As before the blown-up private leaf of h forces the entire hub class C_h internally dominated by a nonempty selection in C_h or in its leaf twin class. The untouched universal vertex w forces a nonempty Q_t selection, which internally dominates every attached universal vertex of Q_t. All remaining vertices have their old neighborhoods. Thus the enlarged graph has

    D(G,X)=D(B,X) D(Q_t,X)

exactly. No listed factor is introduced by Q_t. Choosing t equal to desired total order minus |B| proves the all-large-order assertion.

Deleting fewer than r vertices leaves the core connected, leaves Q_t connected (its vertex connectivity is at least t-2>=s), and cannot destroy all r independent cross edges. Deleting the r ports disconnects Q_t from the remaining nonempty core. Hence vertex connectivity is exactly r. Similarly the core has edge connectivity at least m>s, Q_t has edge connectivity at least t-2>=s (by the vertex bound), and fewer than s edge deletions cannot remove all cross edges. Removing the s cross edges disconnects the graph. The edge connectivity is exactly s. The minimum degree requirement holds on both sides. Since every core vertex is within distance two of each port and every Q_t vertex is within distance one of an attached universal vertex, all cross-side distances are at most four.

The P9 bound also remains. Any induced path that meets both sides uses at most two vertices of the core port clique, necessarily consecutive if two. A path cannot enter and leave Q_t through core ports, since the two ports would be nonconsecutive adjacent vertices. Nor can a path enter and leave the core through Q_t: if the crossing ports are the same, they could occur only once and the two attached Q_t vertices are adjacent, making a chord; if distinct they must be consecutive and the two attached Q_t vertices, both universal in Q_t, again form a chord. Thus a mixed induced path crosses once. Its core segment ending at a port has at most five vertices (one nonport run of length at most three, followed by at most two ports); its Q_t segment starts at a universal vertex, hence has at most two vertices. Mixed induced paths have at most seven vertices. Both unmixed sides are P9-free, so G is P9-free.

## 5. Rank-width stays two even for arbitrary r,s

The disjoint-star choice of cross edges is crucial here. Retain the width-two decomposition of the completed-port graph H from section 3 before clique substitution. Replace its leaf for h by a binary subtree whose leaves are all m twins of h and all vertices of Q_t; all other original leaves receive their ordinary twin subtrees.

Within the h subtree first group the vertices into the following disjoint units:
- each P_i together with its star neighbors Q_i;
- each of the m-r remaining h twins individually;
- each missing-edge pair of Q_t together;
- each remaining Q_t vertex individually.

Use any binary tree on the units and refine each nonsingleton unit by its own binary subtree. Outside the h subtree the original rank-decomposition cuts have the same ranks as after ordinary twin substitution: new Q_t vertices have zero adjacency to vertices outside that subtree, so only zero rows/columns are added.

For a cut inside the h subtree that separates a union of whole units from its complement, all h-twin rows on that side are identical: twins have identical exterior-core adjacency, all other h twins on the other side are adjacent, and no cross-attachment star is split. All Q_t rows on that side are also identical: every missing pair lies in one unit, so all Q_t vertices across the cut are adjacent, and no attachment edge crosses. Thus at most two row types occur, and binary rank is at most two.

For a cut splitting a star unit P_i∪Q_i, all selected-side Q_i rows are identical (they are universal in Q_t and have only the common port P_i as a core neighbor); the only additional possible row is P_i. Again rank at most two. A missing-edge pair unit has only a singleton cut of rank at most one. These cases cover every edge of the refined tree and prove rank-width at most two independently of the size and connectivity parameters. In particular clique-width is bounded by seven by the standard general inequality cw<=2^(rw+1)-1, though only rank-width is asserted as the sharp uniform parameter here.

## 6. Scope and reproducibility

The main new ideas are the residue-safe buffered telescoping (which yields the strictly narrower block-cograph construction and full nonunit jet ratios), polynomial-neutral completion of every safe port, and the near-clique padding with disjoint-star cut that keeps rank-width two at arbitrary exact cuts and every sufficiently large order. These strengthen the earlier structural companions to the same broad 2012 ordinary-domination question; they do not increase the original-problem count. No claim is made about high-connectivity bipartite witnesses for arbitrary factors, exact full splitting fields, or minimum possible witness order. The diameter bounds are upper bounds, not asserted optimal.

[Exact supplementary checker](../sims/bounded-width-exact-cuts-agent6.py): six safe-port completions (polynomial equality, diameter and induced-path checks, cut-rank inequality on exhaustive small cuts), fifteen near-clique attachment examples (polynomial equality, exact connectivity/minimum bound, diameter, P9 exclusion, and rank<=2 for every union of whole attachment units), and an exact nonreduced quotient example where ordinary telescoping has a singular intermediate prefix but the buffered list succeeds. These finite checks are not dependencies of the proofs. A scoped search for domination-root classification at bounded diameter or in block-cographs did not find a matching result; full external priority and independent mathematical review remain pending.
