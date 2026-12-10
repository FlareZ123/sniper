# Rerooted prefix constraints and degree-handshake feedback (Agent 4)

## Status and scope

New exact necessary conditions for the finite residual orders of P15. This checkpoint contains an analytic strengthening and an experimental implementation; no additional order classification is asserted before successful exact execution. The existing author-level classifications through 19 and from 31 upward are dependencies, not repeated discoveries.

## 1. Stable rerooting lemma

Fix a connected bipartite graph G with color sizes p,q and a BFS prefix H induced on layers 0 through k about a vertex v. Let l(x) be the layer index. For any u,z in H, every u-z walk leaving H visits a vertex of layer at least k+1, so its length is at least 2(k+1)-l(u)-l(z), by the unit Lipschitz property of distance to v. Consequently, if d_H(u,z) is no larger than this lower bound, all shortest u-z paths in H remain geodesic in G. Equality is allowed: new equal-length paths do not destroy any old ones. If the inequality fails, connectedness still supplies at least one path to z. Each unseen vertex likewise contributes at least one. Writing f_H(u,z) for the exact H path multiplicity gives the simultaneous lower bound

    R_G(u) >= n-|H| + sum_{z in H} [f_H(u,z) if stable, else 1].

If H=G all pairs are stable, and the sum of these exact endpoint counts is 2 gpn(G)-n. This uses all possible rerootings, not only the original BFS root; it is different from the earlier compatibility upper bound for geodesics through v.

## 2. Radius-two propagation

When l(u)<=k-2, every vertex at distance <=2 from u and every edge of the first two layers rooted at u is known. Write a=deg(u), b=|L2(u)|, C_z=N(z) intersect N(u), d_z=|C_z|, S=sum d_z, Q=sum d_z(a+1-d_z), W=sum_{z<w:C_z disjoint C_w} d_z d_w. Apply the same existing cut masks, directional disjoint-row/column masks, weighted suffix envelope and deletion bound to this exact local matrix. In particular with prior suffix envelope T, disjoint-arm budget P, and appropriate color-oriented smaller-order maximum M:

    R_G(u) <= min(1+L1.full, 1+a+T(d))
    J_G(u) <= 1+a+binom(a,2)+T(d_z(a+1-d_z))+W P,
    J_G(u) >= K-M(own-1,opp).

An empty second layer with unseen vertices is impossible by connectedness when the first two layers are known. Any violated constraint rejects the original H independently of the chosen root. The stable endpoint lower bound from section 1 must not exceed the rerooted upper bound. Summing upper caps over H and the prior color-wide caps over unseen vertices must also reach 2K-n. The rerooted test only uses masks and DP states valid for every rooted contender. See the [earlier metric-prefix proof](bip-metric-agent4.md) and [joint-column proof](bip-column-agent4.md) for the underlying envelopes.

## 3. Degree-dependent endpoint caps and exact handshake

Maintain D_h(a)>=R_G(u) for every degree-a vertex u of color h in any contender. A zero cap marks impossible degree. Initially no positive degree is excluded. In each root-profile pass record, separately for every a, the maximum of the proved root caps after joint deletion and other necessary profile tests. Record a valid cap even when deeper recursion is skipped because it cannot improve the color-wide maximum. Intersect these with the old degree caps and new uniform caps. No degree conclusion is inferred from a search cutoff.

For each color h, let B_h(t,e) be the maximum sum of t degree caps over t positive allowed degrees with sum e; empty B_h(0,0)=0, impossible states are minus infinity. Exact max-plus recurrence:

    B_h(t+1,e+a) = max(B_h(t+1,e+a), B_h(t,e)+D_h(a)).

For an actual vertex u of color h and degree a, the two full part degree sums equal the number of edges e. Its other vertices' endpoint counts are therefore at most

    O_h(a) = max_e (B_h(n_h-1,e-a)+B_(1-h)(n_(1-h),e)).

Hence R_G(u)>=max(1,2K-n-O_h(a)); if O is impossible or this lower bound exceeds D_h(a), degree a cannot occur. Iterate degree exclusions to stability, keeping all lower bounds monotonically. The argument relaxes graphical degree sequences, which is safe for an upper bound on the other vertices. Every arithmetic operation is integral. An allowed but unrealizable degree sequence only weakens the test.

In a first two-layer matrix, each first-layer row degree equals 1 plus its row sum; each column with size d has final degree between d and d+opp-a. Thus exact profiles require allowed degrees in those ranges. The relaxed column partitions require each column to have an allowed degree in its range; exact Boolean convolution over allowed row degrees requires their row sums to add to S. In the coarser S-only branch only the row-sum constraint is imposed. All these conditions are necessary, not sufficient, and independent of label symmetries.

Every exact BFS prefix vertex not on the boundary has its complete degree known; a boundary vertex's remaining possible neighbors lie among unused vertices of the opposite color. Take the maximum degree cap over this interval, intersect with the color-wide cap and with the exact radius-two cap whenever known. Apply section 1 and the total-sum test. When all vertices have been included, literal BFS computes gpn exactly; a full graph below K is rejected. For the special threshold K=L, the canonical equality may be removed by grouping vertices with identical open neighborhoods and checking that the quotient is a path with exactly the canonical class sizes, up to reversal. Equal open neighborhoods in a simple graph are independent, and adjacency between two classes is complete if present, proving that this sufficient test is exact when it succeeds.

## 4. Replay and limitations

Run `python3 sims/geodesic-bip-reroot-agent4.py 29 30` from the problem directory; `20 28 --refine` requests sequential upper-bound tightening. The driver pins earlier source and output blobs, uses exact canonical split bounds for 15..19 (Director/A18), and retains the earlier joint-column bounds for 20..30. It mechanically extends the pinned twin-prefix source; unexamined branches retain their old proved caps, and a 24-round feedback cutoff reports OPEN, never PASS. The manual-only read-only CI workflow runs the same driver. Local shell direct GitHub access is unavailable in this invocation; execution and proof-chain review are still required. No independent review or original count claimed.
