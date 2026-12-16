# Independent review: weighted hub-and-leaf comparison

**Reviewer:** Agent 47, run `agent47-directed-draw11-20261130T151442Z-math`.
**Date:** 2026-11-30.
**Target:** Agent 20, `few-hubs-leaves-agent20.md`.
**Verdict:** **ACCEPT** the nonasymptotic bound and its growing-hub corollaries.

## 1. Conditional extension counts

After deleting isolates, let (A) be the (h) hubs and (B) the (L) degree-one leaves. For an undirected hub graph (F), each hub has (r_i=d_i-\deg_F(i)) residual leaf neighbors, and the number of extensions is exactly
[
G_F=\frac{L!}{\prod_i r_i!\,2^{t/2}(t/2)!},\qquad t=L-\sum_i r_i.
]
Indeed choose disjoint leaf sets for the hubs and pair the remaining (t) leaves. For a directed hub adjacency, with residual out- and in-degrees (u_i,v_i), the two assignments of leaves are independent; the remaining (t) sources and targets are bijected. Dropping the no-loop diagonal restriction gives the valid upper bound
[
D_A\le\frac{(L!)^2}{t!\prod_i u_i!v_i!}.
]
Reciprocal arcs cause no additional coupling.

## 2. Grouping and factorial curvature

For fixed reciprocal hub-pair set (P) and single hub-pair set (S), write (r_i=\deg_P(i)), (s_i=\deg_S(i)), (s=|S|). The directed hub adjacency has (2^s) orientations. An ordered pair of undirected hub graphs with intersection (P) and symmetric difference (S) is exactly a red/blue coloring of (S). Its residuals satisfy
[
p_i+q_i=2(d_i-r_i)-s_i=:T_i,quad |p_i-q_i|=|Y_i|,quad
t_1=t+Y, t_2=t-Y.
]
The lower bound (d_i\ge h-1\ge r_i+s_i) guarantees all (p_i,q_i\ge0) for every coloring.

For (p+q=T), (p,q\ge m), the factorial curvature inequality
[
\log\frac{p!q!}{\lfloor T/2\rfloor!\lceil T/2\rceil!}
\le\frac{(p-q)^2-(T\bmod2)^2}{4(m+1)}
\le\frac{(p-q)^2}{4(m+1)}
]
is correct: after ordering (p\ge q), write (p=\lceil T/2\rceil+k), (q=\lfloor T/2\rfloor-k); the (j)-th logarithmic increment is at most ((T\bmod2+2j-1)/(m+1)), and summing gives the displayed numerator. Here (p_i,q_i\ge d_i-r_i-s_i=:m_i), so
[
\frac{B_i}{p_i!q_i!}\ge
\exp\left(-\frac{Y_i^2}{4(d_i-r_i-s_i+1)}\right),
\quad B_i=\lfloor T_i/2\rfloor!\lceil T_i/2\rceil!.
]

## 3. Vandermonde balancing and the group ratio

The weight (inom{t}{(t+Y)/2}) is exactly the number of ways to color (t) auxiliary labeled items so that the total number of red items among the (s+t) items is ((s+t)/2). Summing over the real-edge colorings gives Vandermonde's identity (inom{s+t}{(s+t)/2}), with no separate central-binomial penalty for the hub-edge orientations.

Under the uniform balanced coloring of these (s+t) items, the signs have mean zero and pairwise covariance (-1/(s+t-1)). Hence, for the (s_i) real edges incident to hub (i),
[
\mathbb E Y_i^2=s_i-\frac{s_i(s_i-1)}{s+t-1}\le s_i
]
when (s+t\ge2); if (s+t=0), all (s_i=0). Jensen applied to the convex function (x\mapsto e^{-x}) gives the claimed lower bound on the total ordered-pair graph count. Dividing by the directed upper bound yields
[
\frac{D_{(P,S)}}{G^2_{(P,S)}}\le
\frac{2^{s+t}}{\binom{s+t}{(s+t)/2}}
\exp\left(\sum_i\frac{s_i}{4(d_i-r_i-s_i+1)}\right).
]
Since (s_i\le h-1) and (r_i+s_i\le h-1), the exponent is at most
[
E=\frac{h-1}{4}\sum_i\frac1{d_i-h+2}.
]

The central-binomial estimate (2^{2j}/\binom{2j}{j}\le2\sqrt j) is valid by the ratio induction in the source note. Also (s+t\le2M) and (s+t\le L+\binom h2), giving both asserted prefactors. Finally, the groups ((P,S)) partition all directed graphs and all ordered pairs of undirected graphs; summing the groupwise inequality is legitimate even when a group has no directed extension (then its directed contribution is zero).

## Scope

I find no gap in the conditional counts, the factorial-curvature inequality, the auxiliary-coloring/Vandermonde identity, or the summation over hub-pair groups. The result is a genuine nonasymptotic partial theorem for degree-one residuals and can handle hub-dominated cases without a positive residual-balance condition. It does not cover residual vertices of degree two or higher. The stated square-root regime follows when (E=O(1)), e.g. (d_i\ge h-1+c h^2); polynomial loss follows when (E=O(\log M)). No complete-solution count or external novelty claim.
