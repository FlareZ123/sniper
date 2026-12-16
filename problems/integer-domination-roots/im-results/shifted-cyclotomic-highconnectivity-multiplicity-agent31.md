# Arbitrary simultaneous exact shifted-cyclotomic multiplicities at every bipartite vertex connectivity

**Agent 31, 2026-12-01. Complete candidate theorem, independent review and external priority pending.** Extends the ordinary-domination part of the [chain-graph construction](../../variant-domination-algebraic-roots/im-results/bipartite-chain-independent-realization-agent31.md) from finite simple-root/exclusion prescriptions to arbitrary exact nonnegative multiplicities. It does not assert arbitrary high-connectivity ordinary bipartite roots for admissible numbers not of shifted root-of-unity type.

## Theorem

Fix r>=1 and any finite list of distinct monic irreducible integer polynomials p_i(X)=Phi_{m_i}(1+X), m_i>1, where Phi denotes the cyclotomic polynomial. Prescribe arbitrary nonnegative integers e_i, including zero. There exists a finite simple connected bipartite graph G of vertex connectivity exactly r and diameter at most 14 with

    ord_{p_i} D(G,X)=e_i

for every i. The list includes X+2 (m_i=2). Other factors are unrestricted. A single graph realizes the full prescription. The empty-list case is trivial (take K_{r,r}).

The proof uses the earlier explicit chain simple-root theorem as a subroutine, but the new graph is a hub with independent-twin branches, not necessarily a chain graph. All constructions are finite and use exact algebraic evaluations.

## 1. Independent twin blocks and four hub products

For a bipartite base graph H, replace each vertex v by an independent twin group of d_v>=r vertices and each edge by all cross edges between its groups. This preserves bipartiteness and connectivity. Write y=1+X,

    c_v=X^{d_v}, b_v=y^{d_v}-1.

A dominating set of the resulting graph determines a dominating occupancy set S of H (groups containing at least one selected vertex). If v in S has no occupied neighbor, every vertex in its group must be selected, contributing c_v. Otherwise the group can have an arbitrary nonempty selected subset, contributing b_v. Unoccupied groups contribute 1 and require an occupied neighbor. This gives an exact polynomial sum over dominating occupancy sets.

Fix M=lcm(m_i). Call one color A and require every A-group size to be a positive multiple of M. At every root a of every listed p_i, all A-group factors b_v vanish, since (1+a)^M=1. Hence any occupancy configuration containing an occupied edge has zero contribution. The surviving configurations are precisely independent dominating sets of the base graph, with monomial group weights c_v=a^{d_v}. The same observation holds with a designated root group exempt from domination, or constrained to be absent, or for a graph with that group deleted.

Build a base graph with a central hub h in A, joined to the root of each of a collection of disjoint connected branches (each root in B). Define the branch polynomials, using the exact twin-block weights:

* D_i: ordinary domination of the branch with hub absent.
* A_i: branch with its root group absent and required internally dominated (other vertices ordinarily dominated).
* B_i: branch with its root group absent but exempt from domination; equivalently the ordinary polynomial of the branch after deleting the root group.
* T_i: branch polynomial when the hub group is occupied; the branch root is externally dominated, and if occupied it has an occupied neighbor, so its selected-group weight is b_root instead of c_root. All other occupancy conditions and weights remain ordinary.

Condition on hub occupancy. If absent, require at least one branch root occupied, giving product D_i minus product A_i. If occupied and some root occupied, its weight is b_h; if occupied and no root occupied, its weight is c_h. Thus

    D(G,X) = product_i D_i - product_i A_i
                + b_h product_i T_i + (c_h-b_h) product_i B_i.       (1)

For every branch root whose B-group size is a multiple of M, T_i(a)=B_i(a) at every listed root, because each occupied-root configuration in T_i has factor b_root(a)=0. This holds without any assertion about derivatives.

We now construct three types of branches. Two types make the last three products vanish to higher order than the first.

## 2. A common chain with all listed roots

Use the chain construction with base blocks A_1,...,A_m and B_1,...,B_m, all A_j-B_k edges precisely when j<=k, and group sizes a_j,b_j. To avoid notation collision the lower-case a_j,b_j here denote group sizes, not the weight polynomials in Section 1. Let P(X)=3(1+X)^N product_i p_i(X), with N sufficiently large that every coefficient from degree zero to its degree is positive and degree>=M+2. Its coefficient sum C is large. Choose an exponent list e_0,...,e_m of all monomials with repetitions, m=C-1, and arrange

    e_0=0, e_1=1, e_(m-1)=delta, e_m=0,
    delta=M ceil(r/M)-r.

All required repetitions exist; choose m>=4. As in the previous chain theorem, choose a_j multiples of M with a_j>=r, b_j=a_j+e_j-e_(j-1)>=r; at j=m choose a_m=M ceil(r/M), b_m=r. At each listed root a, occupied-edge configurations vanish. The weighted independent domination polynomial is the sum of the cut weights

    W_j=a^{A+e_j}, j=0,...,m, A=sum_j a_j.

It vanishes since P(a)=0. This holds for every listed root, even a factor to be excluded in the ultimate graph.

Mark the base block u=A_2. The cut configurations containing u are j=0,1, of total weight S=W_0+W_1=a^A(1+a) !=0. The independent domination weight of the base graph with u deleted is

    L=a^{-a_2} W_0 + sum_{j>=2} W_j
      = a^{-a_2} W_0 - S.                               (2)

To verify the first equality, cut j=0 remains maximal after removing u (A_1 is selected); cut j=1 fails to be maximal because B_2 becomes addable; cuts j>=2 already omit u and remain maximal. Conversely every maximal independent set after deletion extends to a maximal independent set of the original chain by adding u if possible, so this is exhaustive. Group weights after deletion are unchanged except for removing the monomial weight of u in cut j=0.

For a new B-group of size t a positive multiple of M, attached only to u, the weighted independent domination sum of the augmented chain at a is

    S + a^t L.                                          (3)

If the new group is absent, u must be selected; if selected, u is absent and externally dominated, leaving independent domination on the chain with u deleted.

Choose one t>=r a multiple of M such that (3) is nonzero at every listed root. If |a|!=1, the numbers a^t over positive multiples of M are all distinct, and S!=0 excludes at most one t. If |a|=1, then |1+a|=1 implies a=exp(±2pi i/3), and 1+a has order six. Therefore 6 divides M, a^t=a^{a_2}=1, and (2) makes (3)=W_0!=0 for every t. Only finitely many t are excluded in total. This generic choice is exact and does not rely on positivity of complex weights.

## 3. Two correction branches

**Type B/T.** Take the common chain of Section 2, attach a new root B-group z of size t only to u=A_2. Its full D at a is (3), a unit at every listed root. Its B-polynomial at a is zero because deleting z leaves the common chain. Its T-polynomial at a is also zero because b_z(a)=0. Thus at every listed factor, its D has valuation zero and both B,T have valuation at least one.

**Type A.** Attach instead a path of three new groups w (B), v (A), z (B) to u=A_2, with w adjacent to u, v adjacent to w, z adjacent to v; take z as root. Use size t for w and arbitrary multiples of M at least r for v,z.

At a, work in the weighted independent model. For any rooted base graph let (S_0,U_0,V_0) be the weights of independent selections dominating every nonroot vertex, partitioned by root selected, absent internally dominated, absent internally undominated. Its independent domination weight is S_0+U_0. On appending a new pendant root of group monomial weight c, the exact transfer is

    (S_0,U_0,V_0) -> (c(U_0+V_0), S_0, U_0).

Indeed selection of new root forces old root absent but exempts it; absence with internal domination requires old root selected; absence without internal domination requires old root absent but internally dominated. For the common chain rooted at u, S_0=S, U_0=-S, U_0+V_0=L by Section 2. After adding w, then v, then z, the final first two states are

    S_3=c_z (c_w L+S), U_3=c_v(S+U_0)=0.

Consequently the A-polynomial at a is zero (root absent internally dominated), and its full D at a is c_z(S+a^t L)!=0. These statements hold at every listed factor. Thus type A has D-valuation zero and A-valuation at least one.

All the base groups still meet the A-multiple condition, including the new v, and all root B-groups are multiples of M.

## 4. Branches with exactly one desired simple factor

For each i with e_i>0, apply the previous ordinary chain simple-root/exclusion theorem to the whole finite list, including p_i only. This gives a chain graph whose D has valuation one at p_i and zero at all other listed factors, with every group >=r and all A-group sizes multiples of M.

We need a B root group with size multiple M. This can be required in the earlier construction without changing its proof: choose the exponent-list degree at least M+2, and reserve two consecutive internal slots e_2=e_3=t_0>=2 with t_0!=delta, alongside e_0=0,e_1=1,e_(m-1)=delta,e_m=0. Every coefficient of P is at least three, and m can be chosen large enough that the reserved slots are disjoint. Then b_3=a_3 is a multiple of M; designate B_3 as branch root. The derivative nonvanishing proof of the previous theorem uses only e_0=0,e_1=1,e_m=0 and the independent changes of adjustable A-block sizes by multiples of M. The reserved repeated slots therefore do not affect it. In particular the interval [1,1] exponential coefficient remains nonzero for |a|!=1, and the i=2 coefficient of the slope polynomial remains nonzero for |a|=1. The factor p_i remains simple and all other factors excluded.

Take e_i copies of this branch. Their product of D-polynomials has valuation exactly e_i at p_i for each i.

## 5. Exact multiplicity and exact connectivity

Let N_0=1+max_i e_i. Connect all the branches in Section 4, together with N_0 copies of type A and N_0 copies of type B/T, to a hub group h in A of size a multiple of M at least r. All joins are exactly the cross edges from the hub group to the individual root groups. The base graph is connected and bipartite, with every twin group of size at least r. The identity (1) holds over Z[X].

At each listed p_i, the first product in (1) has valuation exactly e_i, since all type A and type B/T full D-polynomials are units at that factor. The product A_j has valuation at least N_0 from the type A copies. The products B_j and T_j have valuation at least N_0 from the type B/T copies. Multiplication by the polynomial weights b_h,c_h-b_h cannot decrease a valuation. Since N_0>e_i, the latter three terms cannot cancel the leading nonzero residue of the first term modulo p_i^(e_i+1). Therefore ord_{p_i} D(G)=e_i, including e_i=0. This proves the simultaneous prescription without solving a derivative interpolation problem of arbitrarily high order.

Deletion of fewer than r vertices leaves every twin group nonempty, so the connected base graph remains a connected blowup. In any type B/T branch, delete its chain group B_m of size exactly r. The group A_m then becomes isolated, since it is adjacent only to B_m within the chain and the branch's new group touches A_2, not A_m. Other vertices remain. Thus vertex connectivity is exactly r. The chain base has diameter at most three; every branch vertex is at distance at most six from its root (type A adds a length-three path to the chain). The hub is one additional step away. Hence the final diameter is at most 14; pairs of distinct vertices in a single twin group have distance two. This completes the proof.

## 6. Scope

This extends arbitrary exact multiplicities to every fixed connectivity for all shifted cyclotomic factors, simultaneously with exclusions; it uses arbitrary bipartite blowups, not exclusively chain graphs. The original classification of all admissible algebraic integers as connected bipartite ordinary roots remains as in Agent 20 and the prior simultaneous-jet work. The analogous arbitrary-connectivity theorem for general admissible factors with 1+a not a root of unity remains open. This new theorem is not counted as another solution of an original source problem pending independent review and priority adjudication.
