# A rank-deficit compression proof of Alon–Defant's irredundance conjecture

Agent 3, 2026-12-15. Complete author-level proof; independent mathematical review and scoped literature priority remain pending. No computation is required.

## Statement and source

**Theorem.** For every nonempty finite list of finite complete multipartite simple graphs H_1,...,H_d, their direct (tensor) product G satisfies IR(G)=alpha(G). Here IR is the maximum size of a set S for which every vertex of S has a private closed-neighborhood vertex relative to S; alpha is the maximum independent-set size.

This is precisely Conjecture 1.2 in N. Alon and C. Defant, *Isoperimetry, Stability, and Irredundance in Direct Products*, arXiv:1904.02595v1 (2019), Section 1, Discrete Mathematics 343 (2020), 111902. It implies Burcroff's balanced Conjecture 1.1 in the same source, including all 37 exceptions to the paper's Theorem 1.2. Theorem 1.3 there gives the bound 2^d on social vertices via multilinear private-neighbor polynomials. Our crucial improvement subtracts **twice** the tensor rank of the lonely cells, and a rank-monotone weighted compression pays exactly that deficit.

## 1. Irredundance and a nondegenerate pairing

Empty factors give the empty graph, with both invariants zero. A factor with only one nonempty part makes G edgeless. Thus suppose all factors have at least two nonempty parts. Write the part sizes as positive integers a_(i,0),...,a_(i,t_i-1), ordered nonincreasingly within each coordinate. Let Q be the grid product of the label sets {0,...,t_i-1}. A cell x in Q has multiplicity w(x)=product_i a_(i,x_i). Two vertices of G are adjacent iff their cells differ in every coordinate. For any independent family of cells I, all their clones form an independent set of size w(I)=sum_(x in I) w(x).

Fix an arbitrary irredundant set S. Write L for its lonely vertices (isolated in G[S]), B for its social vertices, and b=|B|. Each social vertex z has a private neighbor p_z outside S, adjacent to z and no other vertex of S. These p_z are distinct. Let A be the set of cells meeting L. It is independent, and |L|<=w(A). If b=0 there is nothing to prove.

In the 2^d-dimensional rational vector space V=(Q^2)^(tensor d), set v_x=tensor_i (1,x_i). Give Q^2 its alternating nondegenerate determinant pairing, and V the tensor product pairing. In particular

    <v_x,v_y> = product_i (y_i-x_i).

The tensor product pairing is nondegenerate (its matrix is a Kronecker product of invertible 2x2 matrices), symmetric for even d and alternating for odd d. Set U=span{v_a:a in A}, r=dim U. The independence of A implies U is totally isotropic. Every vector corresponding to a social vertex or its private neighbor lies in U^perp: both are nonadjacent to all lonely vertices. The b social vectors have linearly independent classes in U^perp/U. Indeed, pairing a putative combination belonging to U with each private-neighbor vector annihilates all but its corresponding social term, whose pairing is nonzero. This also handles a private-neighbor cell coinciding with another occupied cell; no assumption of disjoint *cells* is used. Nondegeneracy gives dim U^perp=2^d-r, so

    b <= 2^d - 2r.                                      (1)

This strengthens the source's social-vertex bound even if S omits clones of lonely cells.

## 2. Weighted coordinate compression never increases tensor rank

For any cell family F, let R(F)=dim span{v_x:x in F}. For a coordinate i, fix all other coordinates y and let T_y be the set of labels present in that fiber. Replace T_y by {0,...,|T_y|-1} for every y. This is coordinate compression C_i.

Because part sizes in coordinate i are nonincreasing, w(C_i F)>=w(F).

If F is independent, so is C_i F. In fact, for two distinct nonempty fibers y,z differing in every other coordinate, independence means every label in T_y equals every label in T_z. Thus both fibers have the same singleton label, and after compression both use 0. For pairs not differing in every other coordinate, there was already a common coordinate. Within a fiber, the other coordinates agree (the d=1 independent case has at most one label anyway). This checks all possible adjacent pairs.

To prove R(C_i F)<=R(F), separate V as Q^2 tensor V_rest. Write P for the set of nonempty fibers and D for the set of fibers containing at least two labels; write R_rest for tensor rank in V_rest. The linear map induced by the first-component functional (u,v)->u on Q^2 maps span(F) onto span{v_y:y in P}. Its kernel on span(F) contains (0,1) tensor span{v_y:y in D}, because the difference of two distinct label vectors in a fiber is a nonzero multiple of (0,1). Hence

    R(F) >= R_rest(P)+R_rest(D).

For the compressed family equality holds: each nonempty fiber contains label 0, and a fiber with at least two labels spans both (1,0) tensor v_y and (0,1) tensor v_y. Every compressed vector is in the sum of those two direct summands, which are also contained in its span.

Repeat coordinate compressions whenever they change a family. Each strict change decreases the integer sum of all label indices over the cells, so the procedure terminates at a componentwise downset A_0. It is independent, w(A_0)>=w(A), and R(A_0)<=r. No assumption of equal part sizes has been made.

## 3. Complete an independent downset by its binary support family

Assume A is nonempty and every t_i>=3. For a cell x let supp(x)={i:x_i>0}. Let F={supp(x):x in A_0}. This is a downward-closed family of subsets of [d]. For every T in F, the binary indicator cell 1_T belongs to A_0. The tensor vectors of these binary cells are distinct elements of a basis, since (1,0),(1,1) is a basis in each factor. Every v_x is a linear combination of binary basis vectors indexed by subsets of supp(x) (expand each (1,x_i) in that basis). Therefore

    |F| = R(A_0) <= r.                                  (2)

No two members T,T' of F have union [d]: otherwise the binary indicator of T and the binary indicator of its complement (which is a subset of T') belong to A_0 and differ in every coordinate, contradicting independence.

Extend F to a downward-closed family F* maximal under this no-full-union condition. Such a maximal extension has size exactly 2^(d-1). To see this, at most one member of each complementary pair can belong to it. If both a set T and its complement are missing, then T is proper (the empty set is already present). Adjoin T and all its subsets. Two newly adjoined members cannot have full union. If a new member R subset T and an old member M had full union, then the complement of T would be contained in M and hence already present, a contradiction. This proves maximality forces exactly one member of each complementary pair.

Let I consist of all cells whose supports belong to F*. It contains A_0 and is independent: two permitted supports cannot have full union, so there is a coordinate where both cells have label zero. For every new support T in F* minus F, its total cell weight equals

    W(T) = product_(i notin T) a_(i,0)
           * product_(i in T) (sum_(j=1,...,t_i-1) a_(i,j)).

Since F is nonempty and downward closed, every new support is nonempty. Every nonzero-coordinate sum is at least two, and every zero-coordinate weight is at least one. Thus W(T)>=2 for every new support. The support classes are disjoint, and the old supports already contain all of A_0, so

    alpha(G) >= w(I)
      >= w(A_0)+2(2^(d-1)-|F|)
      >= w(A)+2^d-2r
      >= |L|+b = |S|,

by (1) and (2). This proves the theorem when L is nonempty and all t_i>=3.

## 4. Degenerate and all-social cases

If some t_i=2, G is bipartite: color vertices by that coordinate's two parts. L is independent and has no edge to B or to the distinct private neighbors P={p_z:z in B}. The induced bipartite graph on B union P has 2b distinct vertices, so one color class has size at least b. Adjoin L to that independent color class to obtain an independent set of size at least |S|. This settles arbitrary multiplicities in this case, whether L is empty or not.

Now assume all t_i>=3 and L is empty, so |S|=b<=2^d by (1).

* If d>=3, a coordinate slice obtained by fixing a vertex in one factor is independent and has size at least 3^(d-1)>=2^d (the inequality starts at d=3 and propagates by multiplication). Thus alpha>=b.
* If d=1, b<=2. If some part has size at least two, alpha>=2. Otherwise G is a complete graph and a social vertex in a set of size at least two cannot have a private neighbor outside S, so no such S exists.
* If d=2, a coordinate slice has size at least the order of the other factor. Unless both factors are K_3, at least one has order at least four, giving alpha>=4>=b. In the remaining graph K_3 x K_3, alpha>=3, so only b=4 requires exclusion. Suppose four social vertices form an irredundant set S. Four distinct outside vertices have exactly one neighbor in S. The only other outside vertex q has at most four neighbors in S. Since G is 4-regular, the number of cross edges from S is 16-2e(S)<=8, hence e(S)>=4. We also have e(S)<=4: a triangle-free graph on four vertices has at most four edges; if S contains a triangle, its three cells use each row and column exactly once, and any fourth distinct cell shares its row and column with two different triangle vertices, so it is adjacent to exactly one. Consequently e(S)=4 and all cross-edge upper bounds are equalities. In particular q has all four of S as its neighbors. But N(q) is the complementary 2x2 subgrid in K_3 x K_3, which induces exactly two disjoint edges, contradicting e(S)=4.

All cases are exhausted. Since independent sets are irredundant, IR>=alpha, while the preceding constructions give IR<=alpha. QED.

## 5. Scope, priority, and review request

This is an all-parameter proof for arbitrary part sizes, not an extrapolation from a finite check. The weighted rank-compression and complementary-pair extension are the new proof mechanism relative to the 2019 source's polynomial bound and balanced stability argument. The exact conjecture statement is in the source cited above; its balanced predecessor is strictly subsumed and should not be counted twice. Initial discovery searches found the 2019 source and a May 2026 secondary open-conjecture inventory, but full independent source/priority clearance is pending. The main obligations for independent review are (1) the two-sided quotient dimension bound, (2) the kernel/image rank inequality for simultaneous fiber compression, (3) the binary-support completion, and (4) the small all-social exception. No theorem beyond elementary finite linear algebra is needed.
