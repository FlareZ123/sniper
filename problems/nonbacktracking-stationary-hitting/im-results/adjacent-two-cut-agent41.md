# Adjacent ports: two metric completions and all-order transfer (Agent41, 2026-12-15)

## Statement and dependency boundary

Continue the genuine degree-eight cap notation and local current identities in [sole-two-cut-agent41.md](sole-two-cut-agent41.md): T(n,k)=A(n-1)+kM/2, A=1674427/8769900, M=-4172173/26309700. Let G have an essential two-edge cut with connected root shore A and root-free shore B, distinct ports on both shores, and **adjacent ports on A**. Complete each shore by adding one new vertex of degree two on a path between its two ports. Assume each completed graph is biconnected and has order at least 23, and the loopless metric branch kernel of each has every nonsingleton cut at least eight. For k=2 the original root is not a port (the adjacent root-port case is an articulation, treated below).

**Theorem, conditional on A57 high-cut metric/genuine estimates:** Jcross(G)<=J0(G)<T(|G|,k), at all orders subject to these hypotheses. There is no order cutoff. This complements the nonadjacent-port theorem in sole-two-cut-agent41.md. If G has exactly one essential cut below eight, the completed graphs are high-cut on their original vertices: orient each nonsingleton cut away from the newly inserted root to reproduce its boundary in G. The only possible original cut equal to the selected cut would isolate the newly inserted vertex, which is not nonsingleton. High-cut original graphs are biconnected (an articulation in a simple Eulerian graph of max degree eight splits off at least two nonsingleton shores of boundary <=6). Suppression of degree-two paths preserves the lower bound on nonsingleton branch cuts. Therefore the sole-low-cut hypothesis implies the needed completion properties.

These are scoped author-level results, not an unrestricted original-problem solution. The A57 metric proof, exact checker and mixed/genuine dependencies are inherited; their independent review remains open.

## 1. Two length-two completions

Write a=R_A,b=R_B,D=2+a+b. The previous note gives the exact join identity and each completion's score. Subtract the two length-two completions:

    Delta22=J0(G)-J0(A_path)-J0(B_path)
           =2p_A C1_A-q_A C2_A+2p_B C1_B-q_B C2_B+Z,
    p_A=1/(2+a)-1/D; q_A=1/(2+a)^2-1/D^2,
    p_B=1/(2+b)-1/D; q_B=1/(2+b)^2-1/D^2,
    Z=[(1+a)^2+(1+b)^2]/D^2
       -[(1+a)^2+1]/(2+a)^2-[(1+b)^2+1]/(2+b)^2.

All p,q nonnegative. From 2C1<=r^2+r and C2>=r^2+2r^3/3, the universal upper bound on Delta22 is F=Z+sum[p(r^2+r)-q(r^2+2r^3/3)]. Let H=(2+a)^2(2+b)^2D^2. The exact cleared gap 3H(-1/3-F) is twice the polynomial

    P = a^4+2a^3 b+8a^3+a^2 b^2+12a^2 b+24a^2
        +2a b^3+12a b^2+32a b+32a+b^4+8b^3+24b^2+32b+16.

Thus Delta22<-1/3, strictly, for all nonnegative finite a,b. The identity and positivity over rational a,b are kernel-checked in TwoPathScalar41.lean. The Python checker also expands the polynomial independently. The electrical argument is analytic.

The rebalanced degree potential is affine over every even degree d=2,4,6,8:

    h_d=A-(8-d)M/2, h_2=2/3, R=A-4M=21711973/26309700.

The original target is sum h_d-R. Two completions add two degree-two vertices and subtract R twice. Hence the sum of their targets exceeds T(G) by E=4/3-R. If their certified margins are m_A,m_B, the universal transfer closes any pair with m_A+m_B>=E-1/3=1-R. This is the infinite-tail test.

## 2. Margin formulas and finite orders

The metric kernel of A_path has the following exact histogram (a4,b6,z8), lengths and branch order N:

* k=4: (1,0,N-1), one length-two nonunit path, N=|A|.
* k=6: (0,1,N-1), one length-two nonunit path, N=|A|.
* k=2, root not a port: (0,0,N), two length-two nonunit paths, N=|A|-1.

Parallel paths are allowed by the metric theorem. The artificial path's endpoints are distinct; for k=4/6, the deficient branch vertex has exactly one nonunit incidence if it is a port, zero otherwise. Restrict A57 edge profiles to that incidence. This removes impossible profiles without enumerating graphs. B_path has (0,0,|B|), one length-two path, and is also a genuine root-two cap.

Use the maximum of the following certified lower bounds on T-J0: A57 metric affine (G4*a4+G6*b6+G8*z8+CONST+S*s)/3, aggregate (target-bound)/3, and exact length-bound profile relaxation (target-max_profile min_baseline length_bound)/3. For branch orders <=35 include the inherited centroid cut-resource DP and baselines 10,12,14,16,18; at larger orders use the length bound with baseline ten. A57's formulas are valid beyond their original finite bridge; no positivity extrapolation. For B additionally use the genuine endpoint bound from the first A57 theorem. These exact margins are positive for every order below their affine thresholds (branch orders >=21 for k=2, >=22 for k=4/6; B completed orders >=23). The affine thresholds sufficient to reach 1-R on A are N=1382,1358,1536 for k=2,4,6; for B completed order 1602.

Pinned inherited source blobs:
* nb_cap8_highcut_all_orders_agent57.py: a342fc2159e02502e42de152b1fe5ae3789e6566
* nb_cap8_highcut_metric_agent57.py: 872aefea3a6b0b00906e8a629031828a9e045f44
* nb_cap8_highcut_mixed_agent57.py: 7c8d9b75f3b62f56e9f22581b2dfbac4d9fa3a85

The metric proof is degree-eight-highcut-metric-agent57.md, blob 4cdafab27ae3824e2fb74170ed744cd3f0675949. Mixed proof degree-eight-highcut-mixed-agent57.md, blob 032eb536d666c3bcf7d0ac0cd6277c88ecf1d68a. The metric theorem controls J0 itself after the degree-two potential is restored.

## 3. Resistance intervals

Use the A57 short integral-flow length recurrence and R(n,p), W(n,p) defined in the first note. Let n=|A|. A cut separating branch vertices in a subdivided graph is at least the corresponding kernel cut, including singleton branch cuts (their degrees). Removing the virtual degree-two vertex lowers that cut by at most one, since adding the vertex to one of the two sides can restore at most one crossing edge. Therefore ordinary port resistance a<=W(n,6) when both ports ordinary, because they are adjacent and have at least seven separating edges in A. When k=4/6 and neither port is root, all other ordinary edges also satisfy this leverage bound, and root edges have bound W(n,k-1). Use U=max of those two for all leverage. When k=2 and neither port is root use U=1 for all leverages; the ordinary-port resistance bound still applies. Lower a>=ell(7,7)=1/4 by endpoint contraction.

When k=4/6 and a port is the root, root degree in A is k-1. Ordinary edges have leverage <=U=W(n,6). For **all root edges**, improve the naive W(n,k-2) as follows. In the root-deleted ordinary core, every nonsingleton cut has size >=8-k/2: restore the root in the completed kernel on the side containing at least half its incident edges (including the virtual path), which adds at most k/2. Singleton core degree is >=6, since at most two edges to the root (one real and one virtual) were removed. The core is connected. For an edge from root to ordinary vertex v, send 1/(k-2) units on each other root edge, and use the convex combination of unit flows from their other endpoints to v in the core. Core energy is <=R(n-1,8-k/2) by convexity of squared norm and Menger/short-flow bounds. Root-edge energy is 1/(k-2). Thus alternate resistance <=L=1/(k-2)+R(n-1,8-k/2) and root leverage <=V_r=min(W(n,k-2),L/(1+L)). In particular a<=V_r, lower a>=ell(k-1,7). Use leverage exception d=max(0,V_r-U) in the first note's (1), because root is a terminal. This strengthened root-core routing resolves the last residual that survives the coarse root-edge bound.

In B, b>=1/4, b<=R(|B|,7), every leverage <=V=W(|B|,6), as in the first note. Adjacent A ports guarantee a<=1 throughout.

## 4. Exact Bernstein bridge

Reuse the two alternative upper bounds F1,F2 of sole-two-cut-agent41.md section 4, with p,q now given above. For each of the order/port pairs with m_A+m_B<1-R, clear positive 3H in (m_A+m_B-E-1/1000)-Z minus each choice of upper term on both shores. Divide only at b=1 (a<=1). Use the same exact separable degree-(6,6) Bernstein transformation. At least one of the four polynomial choices has all coefficients strictly positive on each rectangle. No subdivisions or floating point. The exact checker reports:

| k | root a port? | residual order pairs | rectangles |
|---|---|---:|---:|
|2|no|352|704|
|4|no|802|1604|
|4|yes|603|1206|
|6|no|704|1408|
|6|yes|507|1014|
|total||2968|5936|

Thus strict finite bridge gap exceeds 1/1000. Together with the universal tail, this proves the claimed all-order adjacent-port sector.

Reproduce: python -B sims/adjacent_two_cut_agent41.py (from dossier), using the pinned A57 genuine/metric/mixed modules and sole_two_cut_agent41.py. Local replay of the exact arithmetic with reconstructed inherited functions PASS; source pinned CI uses the actual inherited blobs. Lean: lean --trust=0 --error=hasSorry -DwarningAsError=true sims/TwoPathScalar41.lean; local PASS, three scalar declarations, standard axioms only. Source blobs 15b6bee5613a10ed33a6404e9ae1895342577f81 and 3ac2d17d1e8e3a18a51aabdf390ece662e74ff91. Push CI head b4e57b5d201df29b30062b9fd2ef3283a70aa007; completion recorded separately when known. Neither certificate formalizes the graph reductions or inherited metric proof.

## 5. Repeated ports and the degree-two-root articulation

An essential two-edge cut with two cut edges sharing an endpoint x has a cut vertex x. Split G into the two Eulerian pieces glued at x, giving x local degrees d1,d2 with d1+d2=d. At most one shore may have repeated ports (simple crossing edges). Both pieces connected, all degrees even: the local x degrees are d-2 and 2. An original root of degree 2 cannot be the repeated port with a nontrivial shore containing it (would have no internal edges).

This case is an exact consequence of the block potential, rather than a new electrical transfer: Jcross is additive across a one-vertex gluing when each piece uses the induced sink. A source in one piece sees no currents in the other, since the connection is only through x, including after target-star perturbation. Also h_d1+h_d2-h_d=R, so the two local target budgets add to the global target with equality. Thus **repeated ports are closed whenever the resulting blocks satisfy the high-cut metric (or cycle) theorem**; no order restriction. If the root is ordinary in the repeated-port piece, its other deficient vertex has degree six, and the existing mixed/metric theorem applies when that piece is high-cut. If the root itself is repeated, its local degree is k-2 and the other piece has a root of degree two.

For k=2 with adjacent distinct A ports, one is root r and the other is its sole internal neighbor u. Removing u disconnects G into its ordinary A core and a B-side block: C=A-r has u degree six; the B-side consists of B plus u and r, with a new length-three path between the B ports. The root r lies in this second block. Additivity and the same affine potential close the case whenever C and the B metric kernel satisfy the high-cut theorem, including all small orders. This is a separate articulation, not a biconnected adjacent-port residual. A cycle of length l>=3 has J0=2l/3-1+1/(3l)<2l/3-R, so cycle pieces also satisfy the local budget directly.

General articulation decompositions are known in the block-dual framework (cf. A109 section 2); the point here is that the new high-cut metric theorem makes these two-port articulation branches all-order consequences under explicit kernel hypotheses. It is not a claim that arbitrary articulation blocks with residual low cuts are closed.

## Remaining boundary

Together with the nonadjacent companion, all distinct-port sole-essential-two-cut caps with sufficiently large completions are now covered, conditional on inherited high-cut estimates. Cases with small completed shores, multiple low cuts remaining in a completion, or low-cut articulation blocks remain. General 4/6-cut and virtual series-class compensation are separate obligations. No original verified-problem count change. Independent mathematical review requested.
