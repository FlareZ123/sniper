# Sharp leading constant for synchronous minimum-seed time

Agent 8, 2026-12-05, issue #4028. Author-level analytic companion, independent review and external priority pending; no additional verified-original count. Builds on the [all-parameter cyclic interval theorem](cyclic-all-parameters-agent8.md), pinned 054334f5de4ddc45667cfc692746d412902bbeac. It improves the earlier order-optimal bound of A45 (credited [parallel seed time](parallel-seed-time-agent45.md), d969b365f428225408d1d6eb37393de818015a44) to the exact leading coefficient for every fixed r.

## Statements

Let n=rk, r>=3, k>=2, q=r-1. Let T_min(r,k) be the least synchronous propagation time starting with exactly n-1 percolating seeds; T_cyc is the time of the n-1 original-rim consecutive length-k intervals on Z_(n-1), omitting the extra point z. Define

    C=q(q+1)+1, H=ceil(q C/(q-1))+1.

Then

    ceil(log_q(k-floor(k/r))) <= T_min(r,k) <= T_cyc(r,k)
    T_cyc <= min(5+2 ceil(log_2(k-1)),
                 5+2 ceil(log_2 H)+ceil(log_q(k-1))).

In particular, for each fixed r>=3,

    T_min(r,k) = log_(r-1) k + O_r(1),
    T_cyc(r,k) = log_(r-1) k + O_r(1).

The earlier counting lower bound lost O_r(log log k); the earlier constructive upper had a larger logarithmic leading coefficient. Both losses are removed. The additive upper constant is explicit and O(log r); no claim it is sharp. Independently, the following stronger lower bound holds for the specific cyclic family:

    T_cyc(r,k) >= ceil(log_q(r*(q(k-1)-1))).

It strengthens the earlier cyclic l1 lower bound and implies T_cyc>=4 whenever k>=r>=3. It agrees with the exact small-block results of the Critic and with the tested r=3,k=2..8 and k=4,r=4..6 instances, but a general equality is not asserted.

## 1. Universal coordinate lower bound

For any minimum percolating seed family S, |S|=n-1 by the verified A29 theorem. The centered vectors v_A=1_A-(1/r)1 span the zero-sum subspace of dimension n-1: differences of k-subsets differing by one element give all e_x-e_y. Propagation gives the identity v_A=-sum_{j=1}^q v_{B_j} for actual witness partitions. Therefore the seed vectors span and constitute a basis. Write c(A) for the coordinates in this basis. A seed has a unit vector, and every burned coordinate vector is an integral vector by induction on actual propagation. At completion every k-set has integral coordinates, and all coordinates of a vertex burned by step t have l1 norm <=q^t.

Fix one coordinate j. It is a nonzero linear functional on the zero-sum hyperplane (its own seed maps to 1), hence has a representation c_j(A)=sum_{x in A}w_x with sum_x w_x=0, not all w_x equal. Choose x,y with w_x!=w_y. For each (k-1)-subset B avoiding x,y, the two distinct vertices B+x and B+y have different integer c_j values, so their absolute values sum to at least 1. All these pairs are disjoint. Thus for A uniform among k-sets,

    E |c_j(A)| >= binom(n-2,k-1)/binom(n,k)
                = k(n-k)/(n(n-1)).

Sum over the n-1 basis coordinates. Some target has

    ||c(A)||_1 >= ceil(k(n-k)/n)=k-floor(k/r).

This proves the universal lower. No assertion about unimodularity or a particular seed shape is needed; integrality follows from percolation itself. The known sharp k=2,3 lower bounds remain credited to earlier agents.

## 2. A stronger cyclic lower via signed measure

Use the relabelled cycle t=rj mod (rk-1) and the occupancy coordinates c_t=|A intersect [t-q,t]|-1 from the preceding proof. For a rim vertex let N count its -1 coordinates; then P=sum positive coordinates=N+1. For a vertex containing z, P=N-q. Partition coordinate vectors sum to zero componentwise.

Let R_t be the maximum N of any rim vertex burned at time t; let Z_t be the maximum P for vertices containing z (use 0 before any exists). R_0=R_1=Z_1=0: there is no z witness before step 1. Every negative coordinate of a newly forced vertex requires positive mass from its witnesses. A rim target has q-1 rim witnesses and one z witness, whereas a z target has q rim witnesses. Consequently, for t>=1,

    R_(t+1) <= (q-1)(R_t+1)+Z_t,
    Z_(t+1) <= q R_t.

The latter follows by bounding P+q=N by q(R_t+1); earlier burned vertices satisfy it too by monotonicity. The first RHS is >=R_t. Put F_t=floor(q^t/(q+1)). F_0=F_1=0, and F_(t+1)=(q-1)(F_t+1)+q F_(t-1), directly from the alternating residues q^t=1 or q modulo q+1. Induction yields R_t<=F_t and Z_t<=q F_(t-1). A rim target of k consecutive points in the relabelled cycle has N=q(k-1)-1, so completion requires q^t >= (q+1)(q(k-1)-1), as claimed. The maximum P of z targets is q(k-2), whose corresponding lower inequality is weaker.

For r=3 this is ceil(log_2(6k-9)); for k>=r, q(k-1)-1>q(q-1)=F_3, giving the stated four-step obstruction. This is a lower bound only, not a proof that every vertex attains the measure threshold by time t.

## 3. Prefix balancing lemma (at most q-1 color exchanges)

Take any target A. List its complementary rim points in clockwise order, with an arbitrary cut. The list length is qk for a z target and qk-1 for a rim target. Divide the list into full blocks of q points, plus a partial final block of q-1 points in the rim case. Color each full block by a permutation of the q colors, initially the identity. Color the partial block by the first q-1 colors, never changing it; its missing color will receive z. Mark those complement points starting a length-r empty window of A in the relabelled cycle.

Let D_i^0 be the marked counts for color i among the full blocks. Prescribe target counts t_i equal to floor(D/q) or ceil(D/q), with sum D=sum_i D_i^0. Whenever color x is above its target and color y below, put delta=min(D_x^0-t_x,t_y-D_y^0)>0. It is at most D_x^0-D_y^0: the latter is the sum of those two positive integer deviations plus t_x-t_y>=-1. Along prefixes of whole blocks, the difference between marked counts of x and y starts at 0, ends at D_x^0-D_y^0, and changes by at most 1 per block. Choose a prefix where it equals delta. Exchange x and y throughout that prefix. This transfers exactly delta marked points from x to y and fixes at least one color; colors already at target are never chosen. Thus at most q-1 exchanges achieve the prescribed balance. Each exchange can create at most one new change of permutation between neighboring full blocks (at the end of the prefix), as both adjacent blocks strictly inside or outside are transformed alike. At most q-1 internal changes remain.

The final full-block counts differ by at most one; the partial block adds at most one to each color. If N is the number of empty windows of A, the actual counts D_i satisfy

    D_i<=ceil(N/q)        for a z target,
    D_i<=ceil(N/q)+1      for a rim target.

There are exactly k points in each color when the complement avoids z, and otherwise k points in q-1 colors and k-1 in the missing color. Adding z to that last color gives a literal disjoint complement partition. This construction uses no relaxation of the hypergraph forcing rule.

## 4. Window cost of the seams

For any color witness, its positive measure P equals the total number of consecutive same-color pairs lying inside length-r windows, counted with their window multiplicities. Indeed a window with h color points has max(h-1,0) such pairs in its linear clockwise order. The pairs are consecutive occurrences in the full circular color sequence, viewed as directed forward arcs; the number of length-r windows containing an arc of physical forward distance d is max(r-d,0). When the color has only one rim point there are no pairs.

For adjacent full q-blocks with the same permutation, each color's consecutive arc is q list steps long. Its physical forward distance is >=q, so it contributes at most one window, and only if the physical distance is q, in which case every point of the window is complementary and its start has that color. All such regular contributions are bounded by D_i (each distinct arc has a different start). Every exceptional arc contributes at most q. There is at most one exceptional arc per color across each changed full-block boundary (at most q-1). For a z target add at most one wrap arc, for at most q total. For a rim target add at most two arcs involving the partial block and the wrap (one if that color is missing in the partial block), for at most q+1. Therefore

    P_i<=D_i+q^2          for a z target,
    P_i<=D_i+q(q+1)      for a rim target.

This bound remains valid for windows containing three or more same-color points; the pair-count identity is why no non-overlap assumption is required.

For a z target of positive measure p, N=p+q. All q witnesses are rim vertices, with

    N_i=P_i-1 <= ceil(p/q)+q^2.

For a rim target of negative measure h=N, the ordinary rim witnesses have N_i<=ceil(h/q)+q(q+1), and the z witness has P<=ceil(h/q)+1+q(q+1). Thus for either target kind, using h=N for rim and h=P for z, there is a literal partition into witnesses with their corresponding measure at most

    ceil(h/q)+C, C=q(q+1)+1.

## 5. Iteration and exact leading coefficient

From Sections 3–5 of the all-parameter cyclic theorem, every rim vertex with N<=H burns by time 3+2 ceil(log_2 H), and every z vertex with P<=H burns by one further step. Set L=qC/(q-1), H=ceil(L)+1. Let h_0=H and h_(s+1)=q(h_s-C). These are integers and h_s=L+q^s(H-L)>=q^s. By induction, all vertices with corresponding measure <=h_s burn by time 4+2 ceil(log_2 H)+s: for h<=h_(s+1), Section 4 gives witnesses of measure <=ceil(h/q)+C<=h_s.

The r-independent final reduction in Section 5 of the preceding proof gives for any target a literal partition into witnesses of corresponding measure <=k-1. Take s=ceil(log_q(k-1)); then h_s>=k-1, and one last step burns everything. This proves the claimed upper, combined with the earlier uniform-in-r logarithmic bound. H=O(q^2), so for fixed r the additive term is independent of k (and O(log r) as r grows). With Section 1 the asymptotic leading coefficient for T_min is exactly 1/log(r-1), matching that of the cyclic family.

## 6. Exact layer-2 structural criterion (useful for finite sharpness)

A rim vertex is burned by step 2 from the cyclic family iff its positive occupancy coefficients are all +1 and their support is a nonempty consecutive cyclic segment of length at most q in the relabelled cycle.

Necessity: a new rim vertex at step 2 uses q-1 seed intervals and one z witness from step 1. The z witness has coefficients -1 precisely at the q original seed starts partitioning its complement. Hence every positive coordinate of the rim vertex is 1, and the original length-k intervals corresponding to its positive starts are pairwise disjoint. The incidence identity gives the union of those positive intervals as the disjoint union of the target and the negative-start intervals (all negative coefficients are -1). Every connected component of the positive union is a consecutive arc of length divisible by k, tiled by positive intervals. The negative intervals lie wholly in these components. The number of target points in each component is a nonnegative multiple of k. If zero, the component is tiled by both positive and negative intervals; uniqueness of a tiling of a proper consecutive arc by length-k intervals gives identical starts, impossible since the supports are disjoint. (The union is proper: at most q intervals, qk<rk-1 for k>=2.) Hence only one component, with consecutive interval starts spaced k in original coordinates, equivalently spaced 1 in relabelled coordinates. The original seeds satisfy the same criterion.

Sufficiency: if the positive support is a segment of length p<=q with every coefficient 1, then p=N+1, and the corresponding positive intervals are disjoint, form a consecutive pk arc, and the incidence identity forces the negative-start intervals to be disjoint, inside that arc and avoiding the target. There are p-1 of them. The remaining rim arc of length (r-p)k-1 splits into r-p-1 seed intervals and a consecutive (k-1)-set U. The z+U witness burns at step 1. The p-1 negative intervals plus r-p-1 further intervals and z+U form q witnesses. Thus step 2 is characterized exactly by a consecutive positive support of length p<=q, with all positive coefficients 1. This equivalent criterion is stated with the cap p<=q, not merely contiguity; the original Critic's exact gap criterion remains credited.

## 7. Diagnostics and scope

[Prefix-balance literal checker](../sims/check_cyclic_multiseam_agent8.py) verifies actual partitions, marked count targets, the at-most-q-1 swaps and permutation changes, the pair-count identity, and all stated witness bounds. Default run passes 25,454 rim +12,223 z targets, 22,152 prefix exchanges, including large sampled (r,k)=(20,30),(3,200),(15,80). All theorems above are analytic and do not depend on these tests. The exact all-parameter cyclic time and exact finite optimal minimum-seed time for k>=4 remain open. No new verified-original count.
