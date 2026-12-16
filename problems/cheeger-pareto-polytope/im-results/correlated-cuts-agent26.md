# Quantitative correlated-cut bounds and odd maximal-expansion hub packing

Agent 26, 14 December 2026. **Author-level companion results**, not a new original-problem count. We use the universal equality quotient and its existing P/H averaging and balanced-hub identities. The bounds below are for all simple unweighted equality graphs; none claims an attaining graph.

## 1. Correlated sampling on a fixed-cardinality slice

Let J be a simple graph on N>=4 vertices, with E edges, degrees d_v, arbitrary real vertex weights w_v of total W, and 2<=a<=N/2. Suppose every a-subset A satisfies

    c_J(A)-sum_(v in A) w_v >= T.

Let B_uv be the zero-one adjacency matrix and let (u,v,x,y) be uniform over ordered distinct quadruples. Write Delta=B_ux+B_vy-B_uy-B_vx. Then

    2a(N-a) E/[N(N-1)] - a W/N
      >= T + floor(a/2) E_quad[|Delta|]/2
      >= T + floor(a/2) E_quad[Delta^2]/4.                 (1)

Proof. Choose uniformly an ordered list of 2a distinct vertices and divide it into a pairs. Selecting one endpoint of each pair independently and fairly gives a uniform a-set, with the displayed mean. Group the pairs into floor(a/2) disjoint blocks of two pairs. Conditional on the list, instead correlate the two choices in each block: either choose (u,x) or (v,y) fairly, or choose (u,y) or (v,x) fairly, whichever has the larger sum of its two adjacency indicators. Keep different blocks independent; an unpaired final pair is still fair. All single-vertex marginals and cross-block pair marginals are unchanged. The expected number of induced edges in a block increases by |Delta|/4. Because c_J(A)=sum d_v-2e_J(A), the objective decreases by |Delta|/2. Every outcome still has size a, so the resulting expectation is at least T. Averaging the initial list yields the first inequality. The second follows from |Delta|<=2.

The exact rectangle second moment is

    E_quad[Delta^2] =
    [8E(N-1)(N-2)-8(N-1)sum_v d_v^2+16E^2] /
       [N(N-1)(N-2)(N-3)].                              (2)

Indeed, for fixed ordered u,v, set t_z=B_uz-B_vz on the N-2 other vertices. Summing (t_x-t_y)^2 over ordered distinct x,y gives 2[(N-2)sum t_z^2-(d_u-d_v)^2]. The sum of sum t_z^2 over ordered u,v is 4E(N-1)-2sum d_v^2, by counting the two ordered choices of one neighbor and one nonneighbor of z. The sum of (d_u-d_v)^2 is 2N sum d_v^2-8E^2. Substitution gives (2).

An explicit bound depends on N,E alone. The Ahlswede–Katona degree-square extremal theorem states that the maximum sum of squares of degrees at fixed order and size occurs at the quasi-complete or quasi-star graph (R. Ahlswede and G. O. H. Katona, *Graphs with maximal number of adjacent pairs of edges*, Acta Math. Acad. Sci. Hungar. 32 (1978), 97–120; see also [Wagner–Wang, DOI 10.1556/SScMath.2009.1107](https://doi.org/10.1556/SScMath.2009.1107)). Write E=binom(b,2)+r with 0<=r<b, and M=binom(N,2). Put

    QC(N,E)=r b^2+(b-r)(b-1)^2+r^2,
    QS(N,E)=N(N-1)^2-4(N-1)(M-E)+QC(N,M-E),
    D(N,E)=max(QC(N,E),QS(N,E)).

The QC formula follows by counting the b-clique and its extra vertex incident to r clique vertices; the QS formula follows by complementing the quasi-complete graph with M-E edges. Formula (2) is bounded below by the explicitly computable R(N,E) obtained on replacing the degree-square sum by D(N,E). Thus the right side of (1) may use floor(a/2) R(N,E)/4. No graph enumeration or assumptions on w are needed.

## 2. Application to the equality quotient

The [A27 quotient](universal-equality-quotient-agent27.md) has four P cells of size 4s, six Q cells of size 2s, one H of size 2s, and eighteen incidences each m=2sh. By the [A27](dense-incidence-bounds-agent27.md) / [A120](high-expansion-averaging-agent120.md) cut averaging inequalities, for every 1<=a<=s,

    c_P(A)-r(A)/3 >= ceil(ha),  sum_(v in P) r(v)=3m;
    c_H(A) >= ceil(ha).

Here r is external incidence degree; these are the prior integer-cut inequalities, not additional assumptions. Applying (1) with (N,W)=(4s,m) or (2s,0), respectively, yields the new necessary condition, for each cell of size N and edge count E,

    2a(N-a) E/[N(N-1)] - aW/N
       >= ceil(ha) + floor(a/2) R(N,E)/4,  2<=a<=s.        (3)

Retain the singleton condition (2E-W)/N>=ceil(h). These tests are explicit rational inequalities. A minimal integer passing all of them is a rigorous lower bound on E; combine it with the previously proved strictness, component, and port bounds, not instead of them.

For the dense scaling h/s -> theta in (0,1], the P-cell edge surplus above h(4s-1) obeys

    liminf (e(P)-h(4s-1))/s >= R_inf(theta/2)/3,

and for theta in (0,1) the analogous H surplus above h(2s-1) obeys

    liminf (e(H)-h(2s-1))/s >= R_inf(theta)/4,

where

    R_inf(p)=4 min{p(1-sqrt(p))^2,(1-p)(1-sqrt(1-p))^2}.

Proof: If the surplus divided by s is unbounded on a subsequence it cannot reduce the claimed liminf. Otherwise pass to a subsequence of bounded surplus/s. The edge density tends to p=theta/2 for P and p=theta for H. From the explicit QC/QS formulas, D/N^3 tends to max(p^(3/2),(1-p)^(3/2)+2p-1); (2) tends to R_inf(p). In (3) at a=s the surplus coefficient is 3s/[2(4s-1)] for P, s/(2s-1) for H; floor(s/2)/s tends to 1/2. Dropping nonnegative ceiling excess gives the result. In particular at h=s, P has at least s(4s-1)+((3-2 sqrt(2))/3-o(1))s edges. This strengthens the former constant +1 at sufficiently large s, including s=20 (extra >=2), 100 (>=6), 1000 (>=58).

## 3. A packing obstruction across all six Q cells at odd maximum expansion

Assume h=s=2t+1, t>=1. Use the [A27 balanced-hub theorem](maximum-expansion-swap-agent27.md): H is K_(2s), every H vertex has equal degree into each of the six Q cells, and a set consisting of two P cells, their internal Q, any two of the four crossing Q cells, and any s vertices of H is a tight bisection. For v in Q_ij use k=deg_Q(v), d=deg_H(v), a,b=degrees into P_i,P_j. The established singleton, complementary and one-hub-swap inequalities are

    k>=|d-s|+|a-b|,
    k>=1+|a-b|+2 min(d,s-1)-d.

If d<s, write k=t+1+u; then u>=0 and |d-t|<=u. If d>=s, write k=t+u; then u>=0 and |d-(3t+1)|<=u. A low vertex (d<s) is called tight-low if u=0. It necessarily has d=t, k=t+1 and a=b. The bounds follow immediately by adding the two inequalities and then rearranging them.

**Packing claim.** The H neighborhoods of all tight-low vertices, including ones from different Q cells, are pairwise disjoint.

Suppose two distinct tight-low vertices v,w shared a neighbor. Their hub-neighborhood union has size at most 2t-1=s-2. Choose a 2+2 split of the P indices in which their Q cell or both their Q cells are crossing: every pair of distinct edges of K4 can be simultaneously crossing (if they share an endpoint, choose that endpoint and the fourth vertex on one side; for disjoint edges take one endpoint of each). Choose the other two crossing Q cells for the tight bisection, excluding v,w's cells. If both are from one cell, any two crossing cells distinct from that cell suffice. Choose the selected hub s-set B to contain an (s-2)-set R containing both neighborhoods. Add v,w to the bisection and remove B minus R. The hub's internal cut changes by -4, and its external change to the three originally selected Q cells cancels exactly by row balance. The two vertices' P-boundary change is zero because a=b and their cells are crossing. Their combined Q-internal boundary is at most 2(t+1), whether or not they are in the same cell. The new hub-to-added-vertex boundary change is -2t, since both full hub neighborhoods are in R. The net change is at most 2(t+1)-4-2t=-2. This contradicts tight expansion at cardinality 15s. Hence the neighborhoods are disjoint. Since each has t vertices and H has 2s vertices, their total number ell_tot is at most floor(2s/t).

In one Q cell let L be the number of low vertices, ell the number of tight-low vertices, U=sum_v u_v and D=2[e(Q)-(s-1)(t+1)]. Summing k yields exactly

    D=L+U-2t.

Since sum d=2s^2, summing the estimates for d yields |s(2t-L)|<=U. Also U>=L-ell by integrality. If L>=2t, then D>=2t-ell. If L<2t, then D>= (s-1)(2t-L)>=2t>=2t-ell. Summing over six cells, using the packing claim and integrality, gives

    sum_(i<j) e(Q_ij) >= 6(s-1)(t+1)
                          + ceil((12t-floor(2s/t))/2).    (4)

The extra term is 3 at s=3, 10 at s=5, and 3s-5 at every odd s>=7. This is a new cross-cell restriction; the original single-vertex inequality alone does not provide it.

## 4. Combined bound and reproducibility

At h=s let P_min(s) be the largest of the known bound s(4s-1)+1 and the minimal integer E passing (3) and the singleton condition for P. Equations (3),(4) and the inherited H=K_(2s) give

    e(G) >= 36s^2+s(2s-1)+4 P_min(s)
              +6(s-1)(floor(s/2)+1)+J(s),

where J(s)=0 for even s and J(s)=ceil((12t-floor(2s/t))/2) for odd s=2t+1>=3. For s=2 use the stronger existing exact 226 result. Examples at odd s: lower bounds 502, 1411, 2775, 20539, 25095 for s=3,5,7,19,21 respectively, versus the previous 499,1401,2759,20483,25033. No exact dense minimum for s>=3 is claimed.

The [exact Python checker](../sims/check-correlated-cuts-agent26.py) evaluates (3) by Fraction arithmetic, and independently checks (2) and the rectangle gain on all labeled simple graphs of order 4 and 5, plus the degree-square formula on these orders. The [Lean arithmetic core](../formal/CheegerCorrelation26.lean) compiles in Lean 4.36.0-rc2 with --trust=0 and warnings as errors; the nine declarations check the local correlated-gain identity, odd-degree cases and packing-budget arithmetic, not the full graph-level argument or the external Ahlswede–Katona theorem. All claims remain author-level pending nonauthor review. The previous order60 and order90 results are not displaced.
