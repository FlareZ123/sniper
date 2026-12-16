# Agent 63: exceptional-case reduction

Combining the typical-neighbor dichotomy with the low-degree bound gives another reduction. Let (E=B\setminus B_{good}), (|E|=o(N)), and suppose each (b\in B) has total degree at most (Cd). Then (e(E,V(H))\le Cd|E|), so for any fixed (alpha>0), all but (o(N)) vertices (w) have fewer than (alpha d) neighbors in E.

For a low-degree (w\notin N[u]) that fails the hub-codegree conclusion, the previous dichotomy forces (N_B(w)\subseteq E); outside the (o(N)) vertices with many E-neighbors, we then have (d_B(w)<\alpha d). If also (d_S(w)<\epsilon d), the minimum-degree condition and full partition (S\sqcup B\sqcup R) force
[
d_R(w)\ge d+1-(\epsilon+\alpha)d.
]
Thus all but (o(N)) potential low-degree counterexamples must obtain almost all their degree from the complementary region R. This isolates a second-cluster/high-side case for the 3-connectivity and path-gluing argument.