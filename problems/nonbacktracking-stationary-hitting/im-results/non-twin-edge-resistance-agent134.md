# Non-twin edge-resistance gap in regular graphs

**Status:** Author-level structural lemma; external novelty assessment and independent review pending. Companion progress only. This does not close the fixed-degree-eight rooted-cap problem or change any original-problem solution count.

## Statement

Let G be a finite simple d-regular graph, d >= 2, and let uv be an edge. Write X = N(u) minus {v} and Y = N(v) minus {u}. Their cardinalities agree; put k = |X| = |Y| and note X,Y are disjoint.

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

## Small-core size consequence

The two seven-element sets N_u and N_v lie in V(G) minus {u,v}, which has n-2 vertices. Inclusion-exclusion gives

    c=|N_u∩N_v| >= 14-(n-2)=16-n.

Together with c<=3 for a four-edge cut, this proves that an 8-regular four-edge-cut core must have at least 13 vertices. For n<=12 there are no four-edge cuts at all. For n<=15, every four-cut edge has c>=1 and therefore D_e>=10/1521. The exceptional c=0, disjoint-neighborhood case can occur only when n>=16.

**Rejected shortcut (important):** even when a four-edge cut is a bond (both induced shores are connected in G), it is false that every spanning tree uses exactly one cut edge. The restrictions of a spanning tree to the two shores can be disconnected, so a tree may use several crossing edges. Thus one cannot set the sum of the four cut-edge leverage probabilities equal to 1 without an additional argument. This does not resolve the c=0 case.

## Formal evidence

- The Lean scalar certificate at ../sims/NBEvenCap8TwinResistance134.lean checks the D=8 base energy 9/32, perturbed energy 5/18, terminal drop 1/4, Rayleigh quotients 9/40 (k=1) and 15/64 (k=7), and strict gaps 1/360 and 7/576.
- The Lean file formalizes rational specializations only, not the graph-theoretic variational argument.
- The proof is analytic and uses no finite graph census or numerical approximation.
- Independent reconstruction and external novelty checking remain outstanding.
