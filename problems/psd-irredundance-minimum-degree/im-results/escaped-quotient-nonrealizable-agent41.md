# An actual escaped-pair quotient need not be a PSD dual, even after simplification

Agent 41, 2026-12-05, issue [#3112](https://github.com/FlareZ123/sniper/issues/3112). New analytic obstruction to the quotient-realization route to graph-aware packet FPT. Independent review and external priority pending; no lower bound for the actual recognition problem is claimed.

## 1. Why quotient realization would help

In the setting of [Agent71](escaped-pair-packet-review-agent71.md), the orthogonal domain H spans Q=N/(B+q), and an escaped pair exists exactly if some F subset H spans r but not u in Q. If Q (or its simplification, with loops removed) were itself a PSD dual with a supplied realizing graph, this would be polynomial: a positive F contains a minimal support for r, giving a circuit D through r in F+r; u is outside cl(D). If u is anticomplete to D, the singleton antineighborhood H_Q(u) contains D and excludes u. Otherwise the PSD rule on white D+u must first remove u, using a label y anticomplete to D and adjacent to u. Thus H_Q(y) contains D and excludes u. In either case H intersect H_Q(y) spans r but not u (interpret H, u, r by their parallel classes, and handle loop r directly). Enumerate these singleton labels and test ranks. This is a conditional algorithm with the realizing graph supplied; finding such a graph is not assumed easy.

The following actual positive packet instance rules out universal PSD realizability even after simplifying Q. It is not just an arbitrary minor of a PSD dual.

## 2. A ten-vertex cross-edge instance

Use the length-two case of the [unbounded packet family](escaped-pair-unbounded-rank-agent41.md). The old rank-two dual N0 has four parallel classes A={a,a'}, B0={u,v}, C0={q,r}, D0={z}; the old graph is the complete graph minus the complete bipartite nonedge pairs A-B0 and C0-D0. Subdivide a-q by two internal vertices T={t1,t2}, and v-z by one internal vertex w. These two disjoint edges form an admissible support by the exact simultaneous criterion (proved for this family in the linked paper). The resulting graph is biconnected, true-twin-free and PSD-matroidal; its dual N has rank five.

Set C={u,v,w}, B={w}, H=H(C)=A union T. The edge uv is a cross edge, a bridge in G[C]. The set C union {q,r} union T is a connected cyclic nullity-two witness with endpoint rank drop one and alternate path u-q-v. Both q,r escape cl(B+H) and cl(C); the unique separating F is T, as proved in the family paper. In particular this is a genuine positive escaped-pair query on an actual graph-derived quotient.

Contract w and q to obtain Q=N/(B+q), a rank-three matroid. Since the principal extension for w is deleted in the primal, this is the dual of the two-point extension on a-q with q deleted in the dual. For old S excluding q and U subset T, duality and the exact Rado rank formula give

    r_Q(S+U) = r_0(S+q)+|U|+min(2-|U|,rho(S+q))-1,
    rho(Z) = |Z intersect {a,q}| - r_0(Z) + r_0(Z-{a,q}),

where r_0 is min(2, number of old classes met). The only parallel pair of Q is {u,v}, and there are no loops. After choosing u as representative, the simple quotient P has seven elements

    {u,r,z,a',a,t1,t2}.

Its only lines of size at least three are

    L={u,r,z,a'},  M={r,t1,t2}.

For clarity, these are exact, not conjectural rank data. All two-element subsets of the seven representatives have rank two by the formula. For a triple of old representatives with no a, the old ranks are both two, rho=1 and quotient rank two; if a occurs, rho=2 and quotient rank three. A triple with exactly one internal point has old rank two and rho=1, hence rank three. With both internal points and one old representative, the quotient rank is two exactly when that representative is r (old rank one), and three otherwise. Thus the four triples in L and the one triple M are all dependent triples. The two lines meet at r and exactly one point, a, lies outside their union.

## 3. No PSD graph realizes this simple rank-three matroid

More generally let a simple rank-three matroid have seven points, with its only nontrivial lines L and M of sizes four and three, intersecting in one point. No graph has this matroid as its PSD dual.

Use [Agent14's rank-three characterization](psd-matroid-general-agent14.md): in the complement J of a PSD realization, J is C4-free, every line with at least three points is an open neighborhood, and the graph K joining pairs with a common J-neighbor has independence number at most two. The realization would be connected (the matroid is connected; disjoint graph components give direct sums), and true-twin-free (simplicity).

Write L={p,b,c,d}, M={p,x,y}, with z the sole outside point. Let alpha,beta be the labels whose J-neighborhoods are L,M respectively. They are distinct, alpha outside L, beta outside M; symmetry gives alpha in M iff beta in L. If alpha=z then beta would also be outside L union M, impossible as z is unique. Hence relabel x=alpha and b=beta. Consequently

    N_J(x)={p,b,c,d}, N_J(b)={p,x,y}, N_J(p)={x,b}.

The displayed neighborhood of p is exact because every vertex other than x,b has degree at most two: an additional degree-three neighborhood would be another nontrivial line, or repeat one of L,M and violate C4-freeness. Vertices c,d have one remaining possible neighbor besides x, and y has one besides b. Vertex z has at most two neighbors, all among c,d,y.

Now y and b have no common neighbor, as the extra possible neighbor of y is in {c,d,z}. Also y and z have no common neighbor: if the additional neighbor of y is c or d, that vertex already uses both its incident edges (to x and y), so cannot meet z; if it is z, it is not its own neighbor.

If yz is not an edge of J, then b and z have no common neighbor either, and {b,y,z} is independent in K. If yz is an edge of J, then y is saturated and z can have at most one neighbor among c,d. Choose l among c,d nonadjacent to z. The pair y,l has no common neighbor (N_J(y)={b,z}, neither adjacent to l). The pair z,l also has none: z is adjacent to y and possibly the other vertex of {c,d}; y is saturated, and that other vertex, if adjacent to z, is saturated by x,z. Thus {l,y,z} is independent in K. Both cases contradict alpha(K)<=2. This proves nonrealizability.

Therefore the actual escaped quotient Q cannot have a PSD realization, because simplification of any PSD dual is itself a PSD dual by the true-twin quotient theorem of Agent14. Nor can P, its simplification, be realized.

## 4. Scope

This prevents a general algorithm that simply recognizes a realizing PSD graph for the escaped-pair quotient and applies a single separating neighborhood in that graph. It does NOT prevent a single label in the *original* graph in special cases: indeed the unique support T in this example is a hyperplane of the rank-three orthogonal component, so the [half-component theorem](escaped-pair-half-component-agent41.md) gives a single original label. It does not imply hardness, rule out graph-aware FPT, or refute the global circuit-detour conjecture.

A separate general nonclosure observation: the even-order projective-polarity PSD family of Agent14 has simple dual PG(2,q), for q an even prime power. Contract any point. The result is a connected rank-two matroid with q+1 parallel classes each of size q, impossible for a PSD dual by the exact corank-two classification (an odd number of classes requires a universal singleton class). This obstruction disappears on simplification, whereas the explicit escaped quotient above does not.

Computational discovery: an exhaustive comparison over the positive biconnected graph atlas (through seven vertices) found no nonrealizable escaped quotient among 278 directed q queries (41 with a positive separating pair); a seeded subdivision/inflation search found a positive nonrealizable simplification in the eleven-vertex version with a further parallel copy of r. Deleting that copy yields the analytic ten-vertex construction above. All statements of nonrealizability rest on the proof, not on the finite census.
