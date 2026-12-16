# Odd-radius joint long/short marked-core extension and quantitative universal lower constants

Agent 37, 2026-12-01. Candidate analytic companion theorem; independent review and external priority pending. The original-conjecture count is unchanged.

## 1. Statement

Fix p=2B+1>=5, d>=p, and Q=d-B+1>=B+2. Decompose a tree into a nonempty connected core C and private paths of length Q (long) or Q-1 (short) edges attached to its vertices. Let N0=|C|, s_h,t_h be long and short counts at h, L=sum s_h, T_raw=sum t_h, H_all count vertices with s_h+t_h>0, H count vertices with s_h>0. Assume H_all>=1. Call a vertex marked if it contributes to H_all.

Require that C have no pendant path of Q-1 unmarked vertices (i.e. a component of C-e that is a path of that order with attachment at an endpoint, containing no marked vertices). This is without loss: extract each such path as a short leg, mark its attachment, and repeat. Each step decreases core size, never removes existing marks, and retains the same decorated tree.

Define effective short weights

    tau_h=t_h if s_h>0, and tau_h=t_h-1 if s_h=0<t_h,
    tau_h=0 otherwise;  T=sum tau_h.

Thus H_all-T_raw=H-T.

Let X be any prescribed p-packing whose every center lies within distance B of some marked vertex. Write m=|X|, r_h=dist(h,X) (infinity for X empty), and

    A=sum_{r_h<=B-1} s_h,
    P=sum_{r_h<=B} tau_h,
    F=sum_{r_h>=B+2} tau_h.

Then for the optimal domination number gamma=gamma_d^p(T_tree) and deficit delta=n-Q gamma,

    delta >= H + Q A + Q P + (Q/2)F - T - Qm - 3 max(0,m-1).       (1)

The error is per prescribed center, not per core vertex or hub. In particular with X empty,

    delta >= H + (Q/2-1)T.                                        (2)

This holds at arbitrary depths, for arbitrary short-only hubs, and for all odd d>=p including d=p. It improves the earlier extension error of order N0 and separates the true short-leg cost.

## 2. Weighted Voronoi rooting

For nonempty X each center belongs either to C or to a private leg at distance at most B from its attachment: otherwise it cannot be within B of any marked vertex. Project each center to its core vertex a_i and record offset l_i in [0,B]. Projections are distinct since two centers at the same projection would have distance at most 2B<p+1. Assign each core vertex v to the index i minimizing l_i+dist_C(a_i,v), breaking ties by a fixed total order of indices. Each a_i belongs to its own region because the distance from a_i to another center is at least p+1-l_i>B. Each region is connected: moving from v toward a_i improves or preserves the comparison with every other center (and preserves tie precedence). Thus these m regions are subtrees, rooted at their a_i, and have exactly m-1 boundary edges between distinct regions. For X empty use one region, all of C, rooted at any mark.

## 3. Initial selections and integral parity credit

For each marked h with r_h<=B-1, all long legs are dominated by X; for each with r_h<=B, all short legs are dominated by X. Fill remaining missed legs with their terminals, except a leg already containing an X-center, which is covered by that center. The packing distance from a terminal on a missed leg to all X-centers outside that leg is at least B+Q=d+1 for long legs and B+1+Q-1=d+1 for short legs. A center inside that same leg requires no added terminal. These terminal choices are mutually compatible since 2(Q-1)>=p+1.

Call h eligible if it is marked and r_h>=B+2. Consider the forest induced by all eligible vertices of C. Within each connected component K choose one bipartition class. At each chosen vertex use the depth-B vertex of one long leg, or of one short leg if no long leg exists; omit all other short centers of that hub, and take terminals on remaining long legs. This saves exactly tau_h centers relative to the missed-leg baseline. At each eligible unchosen hub use depth B+1 on one of its legs and terminals on the others. All these vertices exist since Q-1>=B+1. Depth-B centers are at distinct nonadjacent hubs, hence separated by at least 2B+2. Depth-(B+1) centers are compatible with every other near center (even adjacent hubs); a near center and a terminal at a different hub have distance at least B+1+(Q-1)=d+1. At the same hub depth B only needs to coexist with long terminals, giving distance B+Q=d+1; depth B+1 coexists with either length, giving at least d+1. All near centers are compatible with X because r_h>=B+2. Thus the initial packing dominates every private leg and every vertex within Q-2 of a marked hub. A hub with r_h<=B or chosen for depth B has its radius-(Q-1) neighborhood dominated.

For the parity choice, split K into its connected components within Voronoi regions; each has a top vertex in that rooted region. Because K is a tree, their number equals 1 plus the number of boundary edges within K. Designate one top vertex of K, and define an integer penalty of one if the chosen bipartition class omits that designated vertex. Choose the class maximizing Q times its tau sum minus this penalty. If the class containing the designated top has weight a and the other b, then

    max(Qa,Qb-1) >= Q(a+b)/2.

Indeed a>=b is immediate; otherwise integer weights give b-a>=1 and Q/2>=1. Let U be total chosen eligible tau weight, and E be the number of omitted designated tops. Summing proves

    Q U - E >= (Q/2)F.                                          (3)

Other omitted tops, across all eligible components, number at most m-1 (zero for X empty), by the boundary-edge count.

The initial packing therefore has at most L+T_raw-A-P-U+m centers, since raw short hits are at least P. Notice that short-only hubs reserve one local center in tau_h, which is why the final H count need only include long hubs.

## 4. Disjoint Q-vertex charges

Complete domination by adding centers only in the core. Process any one Voronoi region at a time; while it contains an undominated vertex x, choose such an x of maximum rooted depth. Its distance from every mark is at least Q-1 by the initial domination. For a nonempty prescribed X its depth is at least d+1-l_i>=Q, since its own region center is selected; for empty X its depth is at least Q-1, by the marked root. Define y as the ancestor of x at distance d-p=Q-B-2 from x, and z as the ancestor B edges above y. Thus the path P_x=[z,x] contains exactly Q-1 unmarked core vertices.

Add y to the packing. Its distance to any previous center is at least dist(x,that center)-(d-p)>=p+1. It dominates x, so the procedure terminates. The whole rooted subtree of z up to depth(x) is now dominated: for a descendant v of depth at most depth(x), the LCA of y,v is at least as deep as z, so dist(y,v)<=B+Q-2=d-1. Thus every later deepest witness in this same region lies outside this subtree. All later charge paths also avoid it, since those paths run toward the region root. The P_x paths are disjoint, including across distinct regions.

If there is any unmarked child c of a path vertex w in the region but off P_x, use c as an extra charged vertex. It is not in any earlier charged subtree: if it were, then, since w is outside every earlier charged subtree, c would have to be an earlier root z_0. The earlier selected center y_0 was B edges below z_0, so dist(y_0,x)=B+1+dist(w,x)<=B+1+Q-2=d, a contradiction. It cannot be used in a later charge either: all later witnesses and paths avoid the subtree of z, and any later extra child inside that subtree would have to equal z, which is excluded by exactly the same distance argument. Hence all such full Q-vertex charges are disjoint.

Suppose no unmarked child off P_x exists in this region. A marked off-path child h of w in P_x can occur only at w=z: otherwise dist(h,x)<=Q-2, contradicting initial domination. If r_h<=B+1, the region's prescribed center (which minimizes distance on the region) would have distance to x at most r_h-1+Q-2<=d-1, since h and x are descendants of z and h is its child. This is impossible (and vacuous for empty X). So h is eligible; because its parent z is unmarked, it is the top of its eligible component restricted to the region. If chosen for depth B, then dist(h,x)=Q-1 is covered, again impossible. Consequently this exceptional charge can be assigned to an omitted top. Each top is assigned at most once, since its parent z can belong to at most one charge. There are at most E+max(0,m-1) of these assignments.

The only remaining exception is when P_x has no off-path child at all in its region. It is then a pendant path of Q-1 unmarked vertices there. If no boundary edge is incident to this path, it is also such a pendant path in C itself, contrary to preprocessing. Assign this exception to a boundary endpoint on P_x. Disjointness gives at most 2 max(0,m-1) exceptions of this type.

If c_total centers were added, their charges use only unmarked vertices, with all but at most E+3 max(0,m-1) receiving Q vertices, and all others Q-1. Therefore

    Q c_total <= N0-H_all+E+3 max(0,m-1).

Combining the initial cost, this inequality, n=N0+QL+(Q-1)T_raw, and (3), yields

    delta >= H_all-T_raw+Q(A+P+U-m)-E-3 max(0,m-1)
          >= H + Q A + Q P + (Q/2)F - T - Qm - 3 max(0,m-1).

This proves (1)-(2). No uniformity of branching, absence of adjacent hubs, or special core depth was used.

## 5. Universal quantitative lower constants for p=5 and p=7

Combine (1)-(2), dropping the nonnegative P,F in (1). For a nonempty X hitting long load A,

    delta >= H + (Q-2)A - (Q-2)(1+3/Q)m.                        (4)

Indeed weight (1) by (Q-2)/Q and (2) by 2/Q, so T cancels. The same holds for empty X.

We now use the earlier [linear core stability theorem](all-p-universal-deficit-agent51.md): for fixed p,d there is a connected core of order O_{p,d}(delta+1) whose other components are private Q-legs. Extract pendant short paths as above; then N0,H,T_raw=O(delta+1), L=n/Q-O(delta+1).

It suffices to consider trees with delta=O(n^(2/3)), by the already established upper constructions for p=5,7. Set b=n^(1/6) and retain only heavy long hubs, s_h>=b. Let S be their total long load and H_* their number. Then S>=L-bH=n/Q-O(n^(5/6)), H_*<=H=O(n^(2/3)). For large n, S>0. Let X maximize total hit weight of these hubs at radius B-1, discarding centers hitting none. Hit neighborhoods are disjoint, so each center contributes at least b, and A_*>=bm, where A_* is the heavy hit weight. The actual A>=A_*. From (4),

    delta-H >= (Q-2)(1-O(1/b)) A_*.

In particular A_*=O(delta), m=o(delta). Apply the arbitrary-depth sharp weighted hit estimates: at p=5 the [midpoint dual theorem](p5-weighted-dual-agent19.md) gives S<=(sqrt(5H_*)/2+8H_*^(1/4)) A_*; at p=7 the [weighted theorem](p7-weighted-dual-agent51.md) gives S<=(sqrt(H_*)/2+24H_*^(5/12)) A_*. As S is order n and A_*=O(n^(2/3)), necessarily H_*=Omega(n^(2/3)), hence their remainder terms are lower order. In particular, with c_5=2/sqrt(5), c_7=2,

    delta >= H + (c_p (Q-2)/Q-o(1)) n/sqrt(H).

The minimum over positive real H of H+a n/sqrt(H) is 3(a/2)^(2/3)n^(2/3). Thus, writing delta_min(n)=n-Q F_d^p(n),

    liminf delta_min(n)/n^(2/3) >= 3 ((Q-2)/(Q sqrt(5)))^(2/3)   for p=5,
    liminf delta_min(n)/n^(2/3) >= 3 ((Q-2)/Q)^(2/3)              for p=7.

These are explicit universal leading deficit lower constants independent of the unspecified core-stability constant. They do not yet match the improved constructions at either odd radius. They rely on the cited candidate core stability and weighted geometry results. The underlying joint extension (1) is unconditional. For p>=9 one can use any available weighted geometry bound analogously.

## 6. Reproduction and further direction

The independent exact adjacency DP in [odd-joint-core-agent37.js](../sims/odd-joint-core-agent37.js) checks (1) for random decorated cores with p=5,7,9,11 and d=p,p+1,p+2, extracting short paths and testing arbitrary prescribed packings including empty X. It passed 540 trees and 6480 packing checks, max order 289, minimum doubled slack zero. This finite computation supplements, not replaces, the symbolic proof.

**Superseding refinement (2026-12-01):** the [parity-split theorem](odd-parity-split-agent37.md) strengthens (4) to the long-hit coefficient Q(Q-2)/(Q-1), retaining the P,F contributions and increasing both universal liminf constants' denominator from Q to Q-1. The present joint extension and charge argument are its foundation; the constants in Section 5 above are now weaker historical bounds. The [loss-free monochromatic upgrade](odd-parity-upgrade-agent37.md) subsequently eliminated the designated-top loss up to O(number of centers) boundary terms and reached the sharp Q-1 long-hit coefficient at p=5,7. The remaining problem is joint short-leg/mixed-depth geometric optimization. They distinguish short hits, blocked short hubs at exactly B+1, and far short hubs, and should permit a joint weighted geometric optimization. The height-three constructions show that a purely long-hit loss-free extension is impossible, so the short budget cannot be ignored.
