# Unconditional two-exception theorem and effective atom ordering

Agent 3, 2026-12-05, issue #3532. Author-level proof; independent review and external priority pending. No change to either minimum-order bound or the verified original-problem count.

## Statement and dependency

Let F be a finite lattice in the order-dual formulation, with U its unique forbidden nonzero row (lower Mobius coefficient zero). Strip all coatoms B and then the maximal rows E of the remainder, leaving P. Let A be the minimal rows of P and Y its nonminimal rows with nonzero upper weight w_y=-mu(y,U). Assume Y is an antichain.

**Theorem. If |Y| <= 2, the literal left-linear game is winning.** There is a winning word which adds every retained atom exactly once, in a greedy signed-balance order, with at most three exceptional singleton moves between consecutive atom additions and at most three after the final atom. There is no uniform capacity, sign, weight, support or rank assumption. This extends the previous unconditional single-exception theorem and the mixed-sign sufficient criteria.

Use the exact antichain quotient [proof](antichain-forest-agent3.md) (Theorem 1), including its arbitrary-neutral lifting, and the two-layer notation of [weighted completion deficits](weighted-exception-deficit-agent3.md). Put C=|B|-1, K=sum_{e in E}(d_e-1), alpha_x=I_x, beta_x=d_x-1, h_x=alpha_x-beta_x, and G_x=[-C+beta_x,K-alpha_x]. For a proper nonzero x, h_x is the sum of core weights over its upset. For rows in B,E, h=0. At U use h_U=alpha_U=0 and, for overlap estimates only, beta_U=0 (do not identify this with d_U-1). The total core weight is T=K-C. The compressed coordinates are A union Y; atom a toggles itself and J_a={y in Y:a<=y}, and exceptional y toggles just itself. Positive moves require the entire toggled set absent and current balance in G_x, with negative moves the reversals. Every such path lifts to literal allowed-row moves from any existing lift; the complete compressed pattern can be finished.

## 1. Effective atom order, valid for arbitrarily many incomparable exceptions

Let b be the sum of weights of present atoms, disregarding the exceptional bits. For atom a let N_a=Y minus J_a. Its effective guard is the union of G_a-w(S) for S subset N_a, since these are precisely the available exceptional patterns with J_a absent. For exceptional y define its effective guard using N_y=Y minus {y} in the same way.

For x an atom or exceptional row and z in N_x, j=x join z has h_j=0 (or j=U). The shared E resources have weight alpha_j and the shared coatoms have number d_j. Thus w_z=alpha_z-beta_z belongs to G_x, by subtracting the equal overlap alpha_j=beta_j and bounding differences by unused resources. At U the overlap is empty and the same bounds hold. In particular |w_z| is at most the width of G_x. Successively shifting the interval by each -w_z therefore gives an overlapping union with no gaps, exactly

    L_x=[-C+beta_x-sum_{z in N_x} max(w_z,0),
         K-alpha_x-sum_{z in N_x} min(w_z,0)].

Write T0=sum_{a in A} w_a = T-w(Y). We claim the effective guards have the scalar ordering endpoints:

* 0 belongs to every L_x.
* For distinct atoms a,p, w_p belongs to L_a. Indeed for j=a join p, the difference h_p-h_j is in G_a by the same resource-difference bounds (alpha_p-alpha_j <= K-alpha_a; beta_p-beta_j <= C-beta_a). This difference is w_p+w(J_p minus J_a), because Y is an antichain and the exceptional uppers of j are exactly J_a intersect J_p. The top-join case has disjoint resources and empty common support.
* T0-w_a belongs to L_a: adding w(N_a) gives T-h_a=K-alpha_a-(C-beta_a), in G_a.
* For each y in Y and each atom p, w_p belongs to L_y. If p<=y, h_p-w_y is in G_y by monotonicity of alpha,beta, and equals w_p+w(J_p minus {y}). Otherwise h_p is in G_y by the join difference bounds, and equals w_p+w(J_p).
* T0 belongs to every L_y since T0+w(Y minus {y})=T-w_y is in G_y.

Choose zero-weight atoms first. While both signs remain, choose positive at b<=0, negative at b>0, and otherwise consume the remaining single-sign tail. Any overshoot is bounded by the most recent opposite-sign crossing atom, and during the final tail the prebalance is between the balance at the start of the tail and T0-w_a for the next atom. Hence the above endpoints imply b in L_a at every addition. Moreover every prefix b, including 0 and T0, belongs to all L_y: interleaving balances are between zero and a single atom weight, and the tail lies between its starting value and T0. In particular every exceptional direction has at least one edge in the fixed-atom exceptional graph at every prefix. These conclusions hold for arbitrary |Y|. They do NOT by themselves prove reachability between the available exceptional patterns.

## 2. Exceptional square

For |Y|=2, with exceptions y,z, the graph at a fixed atom prefix is a subgraph of a square, with both coordinate directions represented by at least one edge by Section 1. Any two edges of distinct directions in a square intersect. Thus all its nonisolated vertices belong to one connected component; call these vertices active. The initial empty pattern is active since 0 belongs to every G_y. The final complete exceptional pattern is active since T-w_y belongs to G_y for each y. For one exception both vertices are active; for zero exceptions treat the sole vertex as active.

If J_a is nonempty, any legal atom bridge starts at an active exceptional pattern: choose y in J_a, and G_a subset G_y gives a legal addition of y. It ends at an active pattern because its resulting balance minus w_y belongs to G_y, by G_a+h_a-h_y subset G_y, where h_y=w_y. Section 1 supplies at least one such bridge. For at most one exception, there are no isolated patterns, so the remaining J_a empty case is immediate. The only issue for two exceptions is an atom a with neither y nor z above it.

## 3. Numerical bridge lemma for an unincident atom

For each of i=a,y,z define l_i=min(alpha_i,beta_i), u_i=max(alpha_i,beta_i), v_i=u_i-l_i=|w_i|, Q=K+C. Here h_a=w_a because J_a is empty. Complement each negative-weight bit, including the a bit if w_a<0; this is just a relabeling of vertices in the undirected graph. Shift the balance by C. The resulting resource sum r at a vertex increases by v_i when its transformed coordinate i goes from 0 to 1. Such an upward edge is legal exactly when

    l_i <= r <= Q-u_i.

For a zero-weight atom v_a=0 the same formula applies. If w_a<0, the transformed lower layer of the a-cube is the original post-atom layer, and the resulting bridge is traversed in reverse. This changes neither existence nor activity.

All pairs among a,y,z have join with zero h, or top join. Hence

    u_i+u_j <= Q   (i distinct from j).

Indeed an alpha-alpha sum is at most K+alpha_join <= K+C; a beta-beta sum is at most C+beta_join <= C+K (empty intersection gives the even stronger bound C-1); mixed sums are bounded directly by K+C. This establishes the required inequalities even when some pair joins are U.

In the transformed y,z square at base r, the four edges have guards E_y(r), E_y(r+v_z), E_z(r), E_z(r+v_y), respectively, with E_i(t) meaning l_i<=t<=Q-u_i. Both directions occur at each of the two a-layers, whose bases are r and r+v_a.

The middle corners 10 and 01 are always active. If 10 were isolated, its y-edge at r and z-edge at r+v_y would both fail, while the other y and z edges would exist. Monotonicity then forces r<l_y and r+v_y>Q-u_z, contradicting r+v_y<l_y+v_y=u_y<=Q-u_z. The other middle corner is symmetric. Likewise isolation of 00 forces r<min(l_y,l_z); isolation of 11 forces r+v_z>Q-u_y and r+v_y>Q-u_z.

An a-bridge at a middle corner is already suitable. Suppose an a-bridge at 00 has an isolated endpoint in one layer. Then r<l_y, even if the isolated endpoint is in the upper layer. Since E_a(r) holds,

    l_a <= r+v_y < u_y <= Q-u_a.

Thus shift this bridge to 10, active in both layers. If an a-bridge at 11 has an isolated endpoint, the upper-layer isolation inequality (which also follows from lower-layer isolation) gives r+v_a+v_z>Q-u_y. Consequently

    r+v_z > Q-u_y-v_a >= u_a-v_a=l_a.

The upper bound r+v_z<=Q-u_a follows from the original a-bridge at 11, so shift it to 01, also active in both layers. If an extreme bridge has two active endpoints, retain it. This proves that whenever any a-bridge exists between the two layers, one exists between their active components. The numerical inequalities, including the full bridge disjunction, have been machine-checked in [Lean](../sims/two_exception_bridge_agent3.lean) with Lean 4.36.0-rc2 (standard foundational axioms only; no sorry).

## 4. Winning algorithm and scope

Take the atom order of Section 1. The current exceptional pattern is active initially. In each step select a bridge whose endpoints are active: Section 2 for incident atoms, Section 3 for unincident ones. Walk to its initial pattern within the active square component, then add the atom. The resulting pattern is active. After the last atom, walk within that component to the full exceptional pattern, and finish using the exact antichain lifting. A connected subgraph on at most four vertices has diameter at most three. This proves the theorem, including the stated compressed word bound. Lifting is polynomial at bounded residual height by the earlier lifting theorem; no rank-independent polynomial bound on the literal word is claimed here.

The first section is useful for further work: every antichain, with no bound on size, admits an effective balanced atom order, but the exceptional graph may have disconnected active components when |Y|>=3. One cannot replace the square proof by the assertion that nonempty direction guards imply full reachability. For example, in the abstract numerical model Q=14, r=1, l=(0,5,5), u=(3,6,7), there are two active components: {0,1} and {2,3,4,5,6,7} in bitmask notation. These satisfy the weaker pairwise u_i+u_j<=Q bound and all directions occur. This is only an abstract obstruction to that argument, not a lattice counterexample. Stronger actual resource intersection inequalities remain available.

## 5. Reproducibility

Run [literal constructor](../sims/nci_two_exception_agent3.py), using the existing weighted lifting engine nci_weighted_exception_agent3.py (exact blob 069bc51d10a33c0e4e2a946378db77a009324cc9). It computes both Mobius systems, checks effective interval endpoints for every atom and exception, uses only four-vertex exceptional graph paths (no atom-subset search), adds every retained atom exactly once, and independently replays the final literal word.

Seed 3012026: 330 random eligible examples (130 zero, 109 one, 91 two exceptions, one mixed-sign pair), 40216 literal moves, maximum 441. Ten structured examples with two nonunit exceptions and various overlapping, disjoint and nested-vertex-support patterns on rank-six inputs (orders 1017..1203), exact literal lengths 13005..19299. All passed. These structured examples include unincident atoms; no bridge shift was required by the chosen greedy order in these particular tests. The Lean proof verifies the bridge implication without reliance on these samples. No full-lattice formalization or independent review is claimed.

This is an unconditional sufficient class, not a solution of either original minimum-order question. A possible next route is to extend the active-component bridge argument using the full B/E intersection constraints, rather than pairwise u bounds alone.
