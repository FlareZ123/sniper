# Non-twin edge-resistance gap in regular graphs

**Status:** Author-level structural lemma; external novelty assessment and independent review pending. Companion progress only. This does not close the fixed-degree-eight rooted-cap problem or change any original-problem solution count.

## Statement

Let G be a finite simple d-regular graph, d >= 2, and let uv be an edge. Write X = N(u) minus (N(v) union {v}) and Y = N(v) minus (N(u) union {u}), the exclusive neighbors. Their cardinalities agree; put k = |X| = |Y| and note X,Y are disjoint.

Then

    R_eff(u,v) >= 2(d+k)/(d(d+k+1)).

For k=0, u,v are true twins and equality is exact: R_eff = 2/(d+1). For k>=1 the bound is strictly larger. At d=8:

- k=1: R_eff >= 9/40 = 2/9 + 1/360.
- k=7: R_eff >= 15/64 = 2/9 + 7/576.

If G is connected and has more than d+1 vertices, at least one edge is non-twin. Otherwise adjacent vertices have identical closed neighborhoods; this equality propagates along every path, forcing G to be complete. Thus every connected simple 8-regular graph other than K9 contains an edge with effective resistance at least 9/40.

## Proof

Use the Dirichlet/Rayleigh characterization

    R_eff(u,v) = sup_phi (phi(u)-phi(v))^2 / E(phi),
    E(phi) = sum_{ab in E(G)} (phi(a)-phi(b))^2.

Start with f(u)=1/d, f(v)=-1/d, and f=0 elsewhere. The terminal drop is 2/d and

    E(f) = 2(d-1)/d^2 + 4/d^2 = 2(d+1)/d^2.

This gives R_eff >= 2/(d+1). If k=0, every other vertex is adjacent to both terminals or neither, so f is harmonic off u,v and the baseline is exact.

For k>=1, the Laplacian residuals are (Lf)(x)=-1/d for x in X and (Lf)(y)=1/d for y in Y. Perturb by g(x)=t on X, g(y)=-t on Y, and zero elsewhere, with t=1/[d(d+k)]. The linear energy change is -4kt/d.

Degree counting gives

    E(g) <= 2kd*t^2 + 2|E(X,Y)|*t^2
         <= 2k(d+k)*t^2,

because edges internal to X or Y only reduce the degree-count upper bound, while |E(X,Y)| <= k^2. Therefore

    E(f+g)-E(f) <= -4kt/d + 2k(d+k)t^2
                 = -2k/[d^2(d+k)],

and hence

    E(f+g) <= 2(d+k+1)/[d(d+k)].

The terminal drop is unchanged. Rayleigh's principle now gives

    R_eff(u,v) >= (2/d)^2 / (2(d+k+1)/[d(d+k)])
                = 2(d+k)/[d(d+k+1)].

The bound is strictly increasing in k. The equality case k=0 was already shown, completing the exact true-twin characterization.

## Connection to the D=8 metric-core reserve

The A82 metric identity has an edge reserve D_e=(w_e-2/9)(1-w_e), where w_e=R_eff(e), and a retained spanning-tree contribution w_e * E[1/2-2/c_e(T) | e in T]. The k-indexed estimate raises the leverage floor from 2/9 to 2(8+k)/(8(9+k)).

If every fundamental cut of a given edge, conditional on its presence in the tree, has size at least 6, its forest contribution is at least 3/80 for k>=1; if the cut size is always at least 8, the bound is 9/160. For k=7 these improve to 5/128 and 15/256 respectively.

**Important limitation:** a strict lower bound on w_e alone does not give a uniform positive lower bound on D_e, because the factor 1-w_e can be small. Nor does it settle edges that can occur in four-edge fundamental cuts. This is an edgewise reserve lemma, not a proof of the required aggregate nonbead-core reserve. The unresolved task is to couple the non-twin leverage gain to the distribution of fundamental-cut sizes, especially the four-cut branch-star configurations.

## Four-cut refinement: common-neighbor obstruction

Suppose uv belongs to a four-edge cut δ(S) of an 8-regular core, with u and v on opposite sides. Let c=|N(u)∩N(v)| be the number of common neighbors. Each common neighbor w forces one additional cut edge: if w is on u's side then vw crosses, and if w is on v's side then uw crosses. These edges are distinct, so c<=3. Since each endpoint has seven other neighbors, the defect parameter is k=7-c.

The direct edge uv together with the c internally vertex-disjoint two-edge paths u-w-v gives, by Rayleigh monotonicity,

    w_e = R_eff(u,v) <= 2/(c+2).

Combining this upper bound with the k-indexed lower bound gives the following intervals:

| c | k | lower bound for w_e | upper bound for w_e | endpoint minimum for D_e=(w_e-2/9)(1-w_e) |
|---:|---:|---:|---:|---:|
| 1 | 6 | 7/30 | 2/3 | 23/2700 |
| 2 | 5 | 13/56 | 1/2 | 215/28224 |
| 3 | 4 | 3/13 | 2/5 | 10/1521 |

The function D(w)=(w-2/9)(1-w) is concave, so its minimum on each interval is attained at an endpoint. Consequently every four-cut edge with at least one common neighbor has the uniform positive reserve

    D_e >= 10/1521.

The case c=0 is the remaining obstruction for this local argument: then k=7 and the lower bound is 15/64, but the parallel-path upper bound is only w_e<=1, which permits D_e=0. Thus a four-cut edge with disjoint endpoint neighborhoods is the specific residual type that still needs a multi-aggregate argument. The result does not assume or establish a global upper bound on effective resistance.

## Minimum order and an exact c=0 four-cut example

Any four-edge cut δ(S) in an 8-regular simple graph has four crossing incidences from S. If |S|=m, the induced graph on S therefore has degree sum 8m-4, while a simple m-vertex graph has degree sum at most m(m-1). Hence
\[
8m-4\le m(m-1),
\]
which fails for 1<=m<=8. The same argument applies to the other shore. Every four-edge cut therefore has at least 9 vertices on each side: its graph has at least 18 vertices. In particular, no 8-regular simple graph on at most 17 vertices has a four-edge cut.

The c=0 case is genuinely realizable at this minimum order. Take two copies of K9 with two disjoint edges deleted from each, and join the four degree-7 vertices on one side to the four degree-7 vertices on the other by a matching. The resulting graph is 8-regular on 18 vertices, and the matching is a four-edge cut. Each half is 7-edge-connected: for a subset of s<=4 vertices, its cut in K9 loses at most min(s,2) edges, so at least s(9-s)-min(s,2)>=7 remain. Thus the glued graph is 4-edge-connected and the matching is a global minimum cut. Each cut edge has disjoint endpoint neighborhoods.

For one matched edge, inject unit current at its left endpoint and extract it at its right endpoint. By symmetry, write the left-side potentials as x at the source port, y at its missing-edge mate, z at the other two ports, and t at the five remaining vertices; right-side potentials are their negatives. Kirchhoff's equations reduce to

    9x-2z-5t=1,  9y-2z-5t=0,
    9z-x-y-5t=0, 4t-x-y-2z=0.

Solving gives x=161/792, so the cross-edge voltage drop and effective resistance are

    w_e = 161/396.

Consequently

    D_e=(w_e-2/9)(1-w_e)=17155/156816.

All four cut edges are symmetric, so their leverage sum is 4w_e=161/99>1. This explicitly demonstrates why a bond does not force a spanning tree to use exactly one crossing edge. The example is a finite witness, not a uniform bound for larger four-cut cores with nested branch-star structure.

A useful general form is: if G-e contains r pairwise edge-disjoint three-edge cutsets, each separating the endpoints of e, then Thomson's principle gives R_{G-e}(u,v)>=r/3. In parallel with e this implies R_G(u,v)>=r/(r+3), and hence
\[
D_e\le \frac{7}{3(r+3)}.
\]
The nested family has r=2L-1.

## A nested-cut family: no uniform local reserve in the anticomplete class

The anticomplete residual can persist at arbitrarily large scale, and its individual D_e reserve can tend to zero. This rules out any strategy that seeks a fixed positive lower bound for every residual edge separately.

For L>=2, form a quotient multigraph Q_L with two paths S_1,...,S_L and T_1,...,T_L. Put three parallel edges between consecutive S_i, three parallel edges between consecutive T_i, one edge S_1T_1, and three parallel edges S_LT_L. The quotient has edge-connectivity 4: a cut with no path-interface crossing is either trivial or separates the two rows and cuts 1+3 cross-edges; if a path interface is crossed, it contributes 3, and avoiding all other crossings would force both paths to have the same endpoint memberships, a contradiction.

Replace each first block S_1,T_1 by K9 minus a matching of size 2 (four degree-7 ports), and every other block by K9 minus a matching of size 3 (six degree-7 ports). Assign one distinct deficient vertex to each incident quotient edge and realize every quotient edge by a matching edge between its assigned ports. The resulting graph G_L is simple and 8-regular. Each block is 7-edge-connected; therefore any cut splitting a block has size at least 7, while a cut that is a union of blocks has size at least 4 by Q_L. Thus G_L is 4-edge-connected.

Let e=S_1T_1 be the unique first-end cross-edge. The four-edge cut separating the two rows consists of e and the three far-end edges S_LT_L. For L>=2, the other seven neighbors of each endpoint of e lie in its own first block, so c=0 and E(X,Y)=empty.

Delete e. Every unit u-v flow in G_L-e must cross each of the L-1 three-edge interfaces in the S row, each of the L-1 interfaces in the T row, and the three-edge far-end bundle. These 2L-1 cutsets are pairwise edge-disjoint. Cauchy-Schwarz gives energy at least 1/3 across each, hence
\[
R_{G_L-e}(u,v)\ge (2L-1)/3.
\]
The direct unit edge e is in parallel with G_L-e, so
\[
R_{G_L}(u,v)\ge \frac{2L-1}{2L+2},
\qquad
1-R_{G_L}(u,v)\le \frac{3}{2L+2}.
\]
Consequently
\[
0\le D_e\le \frac79(1-R_{G_L}(u,v))
\le \frac{7}{6(L+1)}\longrightarrow0.
\]

This is a rigorous obstruction to a uniform local D_e bound in the anticomplete c=0 class. It identifies the required global mechanism: an edge with tiny local reserve sits behind a long sequence of nested three-edge interfaces, whose other edges and tree-cut terms must be charged collectively. It does not disprove the original global inequality.

## A 19-vertex witness for the anticomplete residual

The residual E(X,Y)=empty is not merely a formal possibility. Let S be K9 with disjoint missing edges (u,a0) and (p,q). Let T have ten vertices v,b0,b1,r,w1,...,w6 and be K10 with the four-cycle v-b0-r-b1-v and a matching on the six w-vertices deleted. Join the shores by the four edges

    uv,  p b0,  q b1,  a0 r.

Every vertex has degree 8. Each shore is at least 7-edge-connected (the deleted graph has maximum degree 2), so the displayed four-edge cut is global minimum. For e=uv, X consists of the seven S-neighbors of u and Y of the seven T-neighbors of v; the other three cross edges avoid X×Y, so E(X,Y)=empty.

For unit current from u to v (ground v), symmetry gives potentials x at u, y at a0, z at p,q, t at the five S-centers, b at b0,b1, r at r, and s at the six T-vertices. The reduced KCL equations are

    8x-2z-5t=1
    8y-2z-5t-r=0
    8z-x-y-5t-b=0
    4t-x-y-2z=0
    7b-6s-z=0
    8r-6s-y=0
    4s-2b-r=0.

Their solution has x=1339/3266, hence R_eff(u,v)=1339/3266 and
\[
D_e=\frac{10635113}{96000804}.
\]
The exact Fraction verifier is problems/nonbacktracking-stationary-hitting/sims/verify_c0_anticomplete_example.py. This finite witness shows that the remaining anticomplete-neighborhood class persists at order 19; it does not establish a uniform lower bound for larger nested cores.

**Rejected shortcut (important):** even when a four-edge cut is a bond (both induced shores are connected in G), it is false that every spanning tree uses exactly one cut edge. The restrictions of a spanning tree to the two shores can be disconnected, so a tree may use several crossing edges. Thus one cannot set the sum of the four cut-edge leverage probabilities equal to 1 without an additional argument. This does not resolve the c=0 case.

## Formal evidence

- The Lean scalar certificate at ../sims/NBEvenCap8TwinResistance134.lean checks the D=8 base energy 9/32, perturbed energy 5/18, terminal drop 1/4, Rayleigh quotients 9/40 (k=1) and 15/64 (k=7), and strict gaps 1/360 and 7/576. It also checks the four symmetry-reduced Kirchhoff equations for the 18-vertex c=0 example and the resulting voltage drop 161/396, reserve 17155/156816, and cut-leverage sum 161/99. It checks the seven symmetry-reduced Kirchhoff equations for the 19-vertex anticomplete example, giving resistance 1339/3266 and reserve 10635113/96000804.
- The Lean file formalizes rational specializations only, not the graph-theoretic variational argument.
- [Exact Fraction verifier](../sims/verify_c0_fourcut_example.py) constructs the 18-vertex graph, checks 8-regularity, the global four-edge minimum cut, disjoint endpoint neighborhoods, and the four exact cross-edge effective resistances.
- [Anticomplete-residual verifier](../sims/verify_c0_anticomplete_example.py) checks the 19-vertex graph, 8-regularity, global four-edge minimum cut, anticomplete unmatched neighborhoods, and exact resistance 1339/3266.
- [Nested-family checker](../sims/verify_nested_c0_family.py) builds small L members and checks 8-regularity, quotient four-edge connectivity, the anticomplete distinguished edge, and that all 6L-3 charged interface edges lie in four-cuts and have E(X_f,Y_f) nonempty.
- The proof is analytic and uses no finite graph census or numerical approximation.
- Independent reconstruction and external novelty checking remain outstanding.
