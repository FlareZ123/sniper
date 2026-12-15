# Independent-neighborhood obstruction and sharper separator geometry (A120)

This strengthens the [vertex separator theorem](incidence-separator-agent120.md) for the paired-incidence family C_t, with the same notation t>=2, q=6t, N=2^(4t), b=q-1. It is an author-level partial theorem, not an unrestricted nonsaturation result.

## 1. Independent-neighborhood lemma (general finite graphs; fully kernel checked)

Let K be a finite simple graph on m<2q vertices, with maximum independent set I of cardinal alpha>=q>0. If r is a positive integer with 3r>=q, then some vertex v of I has fewer than r neighbors in every independent set of size at least q.

Proof. Suppose every v in I has an independent witness J_v of size >=q containing at least r neighbors of v. Write B=V(K)\I, h=alpha-q. For any independent witness J put U=J\I, and f(U)=|N_I(U)|-|U|.

Since J intersects I only outside N_I(U), |J|<=alpha-|N_I(U)|+|U|, so f(U)<=h. For any independent subset W of B, W union (I\N_I(W)) is independent, so maximal cardinality of I gives f(W)>=0.

No two witness outside sets U_1,U_2 can together have N_I(U_1 union U_2)=I: the neighborhood cardinality is submodular (N of union is union; N of intersection is contained in intersection), so f(U_1 union U_2)<=f(U_1)+f(U_2)-f(U_1 intersect U_2)<=2h. But if it covers I, f(U_1 union U_2)>=alpha-|B|=2alpha-m>2h, contradiction.

Start with any v in I and U_1 from its witness; |U_1|>=r since I is independent. Choose v_2 in I with no neighbor in U_1, possible by applying the two-set fact to U_1 twice. Then |U_2\U_1|>=r. Choose v_3 in I with no neighbor in U_1 union U_2; its witness supplies |U_3\(U_1 union U_2)|>=r. All three disjoint pieces lie in B, so |B|>=3r>=q, whereas |B|=m-alpha<q. Contradiction.

This is a literal finite-graph theorem in [IndependentNeighborhood120.lean](../sims/IndependentNeighborhood120.lean), using a Boolean adjacency matrix and finite enumerating list, explicit list-filter cardinalities, and an arbitrary maximum independent-set witness. The proof does not assume submodularity or other set-cardinality laws as axioms: the required laws are proved from list induction, and the final obstruction uses those laws. Local strict elaboration and independent leanchecker replay passed. Four principal declarations use only propext and Quot.sound. The pinned source blob is 8903774bfeb5980ea1bb6e2dafa5c0141c0a01fc.

## 2. Unrestricted minimum degree

**Theorem.** Every finite C_t-induced-saturated G on >=2 vertices has minimum degree >=2q-2=12t-2. Consequently every cut with both sides of size >=2 has at least 4q-6=24t-6 crossing edges (improving the earlier 24t-8).

Proof. Suppose a vertex x has d=|S|<=2q-3, where S=N_G(x). There are nonneighbors because |G|>=N+2q. For any nonneighbor y, addition of xy yields H; x must be on X since d+1<N/2. The other q-1 neighbors of x form an independent subset of S disjoint from N_G(y), so for every y outside S union {x},

    |N_S(y)| <= d-(q-1) <= q-2.                              (1)

Since q-1>0, S is nonempty. For every z in S delete xz and select a witness H. Again x is on X. Its q neighbors T in the witness form an independent q-set of S\{z}. If z were on Y, it would be the opposite sign of the label in T for its mask, since xz is now a nonedge. The two near rows of x that disagree on that mask are each adjacent to z and q-2 vertices of T. They are distinct from x and z, lie on X, and are nonadjacent to x before as well as after the deletion. Their S-degree is at least q-1, violating (1).

Hence z is also on X, and has at least 2t=q/3 common neighbors with x in H. These common neighbors belong to T. Thus every z in S has an independent q-set T of S containing at least q/3 neighbors of z, which is impossible by Lemma 1, applied to K=G[S] with m=d<2q and r=2t. (If d<q, the first deletion witness is already impossible.)

For the restricted edge connectivity use the earlier edge expansion m>=min((q-1)a,N/4-1). If smaller side a=2, m>=2(2q-3)=4q-6 by the new minimum degree. For a=3, m>=3(2q-4)>=4q-6 for q>=3. For a>=4, min((q-1)a,N/4-1)>=4q-4>=4q-6; the N/4-1 inequality follows directly for t>=2 (base t=2 and multiplication by 16). QED.

## 3. Geometry at the vertex-connectivity boundary

Suppose a vertex separator S has exactly s=2q-3 vertices, with components A (high) and B (low) as in Theorem 1 of the previous note. Thus each x in A misses at most one S-vertex, and each y in B has at most q-2 S-neighbors.

**Theorem.** There are at least two distinct vertices z,w in S for which

    |A_z|, |A_w| >= N/2+2q-2,    A_z={a in A: az is a nonedge}.

In particular |A|>=N+4q-4 and |B|>=N+q-3. Every flip internal to A has a witness contained in A plus at most one vertex of S. Consequently a minimum-degree neighborhood cannot be a separator attaining the old bound, and any such cut has two extremely large components.

Proof. First consider any H-witness of a toggle not between A and B. There cannot be Y-vertices outside S in both A and B: columns from different masks have N/4 common selected X-neighbors, all of which would have to belong to S since there are no A-B edges even after the toggle. If two Y-vertices in different components are opposite signs of a single mask, every other Y-vertex must lie in S (different-mask comparison to one or the other), but 2q-2>s. Since s<2q, all Y-vertices outside S are in exactly one of A or B.

For a deletion of xz with x in A and z in S adjacent in G, if all Y outside S belong to B, then x is on X and has q neighbors T in S. Any other X-row in A sees all but at most one vertex of T (its adjacencies to S are unchanged), impossible since distinct rows share at most q-2 neighbors. Thus only x from A is selected. If z were on Y, it would be the opposite sign of a mask represented in T. The two near rows disagreeing on that mask have q-1 neighbors in S from T union {z}. Neither can be in B by its S-degree cap or in A by the one-row restriction. They must be distinct vertices of S other than z, and both are nonadjacent to x in H. These adjacencies are unchanged by the deletion, so x misses at least two S-vertices, contradiction. Therefore z is on X, and T is an independent q-set of N_S(x)\{z} with at least q/3 neighbors of z.

In the other deletion case, all Y outside S belong to A. A selected B-vertex would be on X with q neighbors in S (none in A), impossible. So the witness lies in A union S. There are at least N-s X-rows in A and at least 2q-s=3 Y-columns in A. In each shore choose a vertex different from x: its S-adjacencies are unchanged by deletion and it misses at most one S-vertex. Hence the witness has at most one S-vertex from each shore. If there are two, one X and one Y, every selected A-row on X other than possibly x misses the S-row on X and must therefore be adjacent to the S-column on Y. That column would have at least N-2>N/2 neighbors in H, contradiction. Thus exactly one S-vertex z is selected. Its degree in H is at most N/2, so among the N+2q-1 selected A-vertices at least N/2+2q-1 are nonadjacent to z after deletion; at most one of these (x) was adjacent before. Therefore |A_z|>=N/2+2q-2.

For any fixed x in A, apply Lemma 1 to K=G[N_S(x)], whose order is <2q. If every deletion xz for z in N_S(x) could be witnessed with Y outside S in B, every z would have an independent q-set of K with at least q/3 neighbors, which is impossible. (If K has independence number <q, no such witness exists at all.) Hence some z adjacent to x is of the second, large-A_z type. If there were only one such large class A_z, choose x in it: x is not adjacent to z, so another large class is needed. The classes are disjoint because each A-vertex misses at most one S-vertex. This proves the bound on A.

For the bound on B, take a cross addition x in A, y in B. Its X endpoint is x; y is on Y. If any Y-column in A occurs, it must be opposite y's mask (common-neighbor cut argument, subtracting at most one newly created edge), and all other columns would need S, impossible. Hence all Y outside S belong to B. The other q-1 neighbors T of x are in S. Since x misses at most one S-vertex, at most q selected vertices can lie in S (all others besides T must be nonadjacent to x). Any other selected A-row agrees with x on all but at most one of the q-1 masks represented in T and disagrees on y's mask (no A-B edge other than xy). A nonzero difference changes an even number of signs within each two-dimensional block, hence it changes exactly y's mask and one of the other two masks of its triangle. There are only two possibilities, so at most three A-vertices occur in the witness. The remaining at least (N+2q)-q-3=N+q-3 belong to B.

Finally, toggle a pair within A and consider any H-witness. The argument on the location of Y outside S is unchanged. If all such Y are in B, both endpoints in A must lie on X. An addition cannot create H on an X-X pair; for a deletion, the q Y-neighbors of either endpoint lie in S and the other endpoint sees all but at most one (the toggle is internal to A, not S), contradicting the maximum q-2 overlap. Thus all Y outside S are in A and no B-vertices can occur. The argument limiting S to at most one vertex applies even more directly (no S-adjacency changed). This proves the localization.

This boundary structure is a substantive strengthening but does not itself exclude a cut of size 2q-3 with both sides large. Nor do these minimum-degree/connectivity bounds exclude all finite hosts.

## 4. General modular partition equivalence

If F is prime, F-v is prime for every v, and all degrees of F avoid 1 and |F|-2, then for any partition of G into nonempty modules, with at least two bags, G is F-induced-saturated iff its quotient graph is F-induced-saturated and each bag of size >=2 is F-induced-saturated.

Proof: edges between two distinct bags are uniform by their module property. If F is prime, any induced F of G is either entirely in a bag or uses at most one vertex per bag. Thus F-freeness is equivalent for quotient and bags. An internal toggle witness in a bag must be contained there (the bag remains a module after its internal toggle; two endpoints in it force the entire prime F). A cross-bag toggle witness meets the endpoint bags only in their respective endpoints, by the external module lemma in the previous note. It meets every other bag at most once by ordinary primeness (the two endpoints are elsewhere). Projecting therefore yields the quotient toggle witness. Conversely, internal witnesses in bags and cross witnesses lifted from the quotient with prescribed representatives block every pair of G. This proves both directions. Singletons are permitted as vacuous bags; no 1-vertex host is counted as a nontrivial original example.

For C_t these hypotheses were established in the previous note. This extends the earlier prime-host reduction from choosing a minimal saturated induced subgraph to an exact characterization under an arbitrary given modular partition. It does not assert saturation of a quotient for a target without the deletion-prime and degree conditions.

## Verification scope

Local Lean source above checks Lemma 1 in full at the graph/list-cardinality level. The graph-to-C_t applications, separator boundary theorem, and modular equivalence are analytic and await independent review. Exact CI push revision 2e009746b0e19ef1b57f1c66f5dfdc958ebf46de on ci/agent120; remote run result not yet asserted. No original-solution count.
