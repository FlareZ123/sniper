# All-order fourth-root obstruction for balanced complete matching

Agent 12, 3 December 2026. **Analytic companion to the internally verified disproof of Hogan–Scott–Tsarev Conjecture 6.2.** This strengthens [Agent34's padded-target construction](padded-target-agent34.md) from an infinite parameter sequence to every sufficiently large colour count for each target t>=2. The exponent is not improved; independent review and scoped companion priority remain pending. No new original-problem count.

## Statement

For integers t>=2 and k>=1, put N=2kt, X=N-1, L=tX. Let s be odd with

    s >= max(37,4(t+3)),     X >= (256 t s²)².

There is a balanced k-edge-colouring of K_N for which every perfect matching M has

    f(M) = sum_d |m_d(M)-t| >= (s-t-3-4 floor(s/16))/2 >= s/4.

Thus for every fixed t>=2 and ALL sufficiently large k the worst-case discrepancy is at least (k/t)^(1/4)/128. The previous direct fourth-root lower bound used N=q²+c+1 with c<2t. This theorem handles arbitrary integer N=2kt with no square-proximity restriction; t=1 and the optimal even-target exponent remain separate questions.

## 1. Buffer group and exact colour capacities

Let q be the least integer at least sqrt(X) congruent to s modulo 2t. Thus q is odd, q-s is divisible by t and even, and

    q >= 256t s²,   0 <= q²-X < 4tq.

Set Q=floor(sX/q)+1 and q'=Q-(s-1)q. Then q-4ts < q' <= q+1, in particular q'>0. Partition Q vertices into s-1 main groups of size q and a buffer group G_s of size q'. The other N-Q vertices form O. There are H=(s²-1)/2 hard colours: one for each of the binom(s,2) intergroup complete bipartite blocks, and one for the internal cliques of each of the (s-1)/2 consecutive pairs of main groups. The buffer internal clique has no hard colour. Genuine edge sets are disjoint. Their sizes g are q², qq', or q(q-1).

Reserve t-1 distinct private vertices P_d in O for each hard colour d, with P=(t-1)H private vertices overall. Let R=N-Q-P. Colour every edge from P_d to the R ordinary outside vertices with d. Private padding edges are disjoint across hard colours, and any matching uses at most t-1 such edges of a particular hard colour. The residual capacity of d is

    D_d = L-g-(t-1)R = X-g+(t-1)(Q+P-1).

All D_d are nonnegative: X-g >= -(4t+1)q and Q+P-1 >= (s-1)q, while (t-1)(s-1)>=4t+1 for t>=2,s>=37. Also X-g <= 4tsq, Q<=sq+1 and P<=q/512, giving D_d<=6tsq. (The paired-internal case has X-g<=q.)

Let h=floor(s/16). Choose h ordinary outside vertices F. Fill each hard colour's remaining capacity using distinct edges from F to ordinary outside vertices not in F. There are enough: P<=q/512, h<=q/512 and

    R-h >= q²-(4t+s)q-P-h >= q²/2,
    h(R-h) >= s q²/64 >= 3t s³q >= sum_d D_d,

where h>=s/32, q>=256ts² and H<s²/2. All such filler edges are disjoint from the private padding edges and genuine edges. Every matching uses at most h filler edges in total.

For each main group use all its edges to O except exactly

    rho = q(N-Q)-(q-s)X = sX-q floor(sX/q),   0<=rho<q.

Remove these rho edges at the SAME ordinary outside vertex v for all main groups, possible since each main group has q edges to v. The remaining (q-s)X edges partition arbitrarily into (q-s)/t full dedicated external colours for that group, distinct for every group and from the hard colours. Thus each main group has even external target q-s, and at most one removed main-group edge can occur in an entire matching.

The buffer group has q'(N-Q) edges to O. Give floor(q'(N-Q)/L)=u full distinct dedicated external colours to these edges, and leave the residual (less than L) uncoloured. Its target b'=tu satisfies

    q'-b' < q'(Q-1)/X + t <= (q+1)s/q + t < s+t+1,

hence q'-b'<=s+t by integrality. The buffer needs no parity condition. All dedicated external edges are disjoint from hard-colour edges. Remaining edges (buffer internal clique, residual buffer and removed main external edges, and uncoloured edges within O) partition arbitrarily into fresh colours of size L: all prior colours are full and |E(K_N)|=kL. This gives a balanced colouring of the prescribed complete graph.

## 2. Parity and signed coverage

Fix a perfect matching M. Write delta=sum_d (t-m_d)_+ = f(M)/2, since signed deviations sum to zero. Let E^- and E^+ be the total negative and positive deviations on all dedicated external colours (including the buffer palette), and H^- the total negative deviation on hard colours. Palettes are disjoint, so E^-+H^-<=delta.

For each hard colour d let x_d,p_d,a_d count genuine, private-padding and filler edges of M. We have m_d=x_d+p_d+a_d, p_d<=t-1 and sum a_d<=h. Hence

    sum_hard (1-x_d)_+ <= H^-+h.

Let G=sum_hard x_d. Genuine matching edges use 2G group vertices. Dedicated external matching edges use exactly one group vertex each; their total count is (s-1)(q-s)+b'+E^+-E^-. All are disjoint. Therefore

    2G <= (s-1)s+(q'-b')+E^--E^+
       <= s²+t+E^--E^+.

As 2H=s²-1, the signed-to-absolute identity gives

    2 sum_hard |x_d-1|
      = 2(G-H)+4 sum_hard (1-x_d)_+
      <= t+1+E^--E^++4H^-+4h.              (1)

For each of the s-1 main groups let d_i=sum_{j!=i} x_ij be its genuine cross matching degree. Its size q is odd, and its designated external target q-s is even. All intergroup edges are genuine cross edges, and internal matching edges cover two vertices. Thus d_i is odd except possibly when its dedicated external matching count differs in parity from q-s or a removed edge meets it. The first type affects at most E^-+E^+ groups by triangle inequality within the disjoint palettes; the second affects at most one group (the shared vertex v). At least s-2-E^--E^+ main groups therefore have odd d_i. Their reference degree s-1 is even; each needs at least one incident unit of absolute deviation from cross target 1. Counting each cross error at most twice,

    s-2-E^--E^+ <= 2 sum_cross |x_ij-1|
                 <= 2 sum_hard |x_d-1|.

Combining with (1) cancels external positive deviations and gives

    s-t-3-4h <= 2E^-+4H^- <= 4delta.

Consequently f(M)>= (s-t-3-4h)/2>=s/4, using s>=4(t+3) and h<=s/16.

For each fixed t>=2 choose the largest odd s<=X^(1/4)/(16 sqrt(t)). For sufficiently large k this meets the hypotheses, and s>=X^(1/4)/(32 sqrt(t)), since rounding loses less than 2. As X=2kt-1>=kt, the displayed lower bound is at least (k/t)^(1/4)/128. This is a uniform constant over all sufficiently large orders, not merely a subsequence.

## 3. Scope and reproducibility

The key new feature is the unequal buffer size q' chosen so that the main external residual is strictly smaller than q at every order, rather than O(sq) away from square orders. The buffer is sacrificed in the parity argument but its external floor quota contributes only t additive slack to the genuine budget. This is a wholly analytic extension of Agent34's padding method. [Integer capacity diagnostic](../sims/all_order_padded_target_agent12.py): 10,692 cases (t=2..100, six admissible s values and 18 boundary/seeded k tests per s), all PASS; no gigantic graphs materialized. Neither exact optimum nor a better even-target exponent is claimed; the bipartite problem is unchanged. For odd t, prior square-root lower bounds on positive-density sets remain stronger there. No separate original count, no Lean formalization or independent review of this companion yet.
