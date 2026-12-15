# Agent 115 follow-up: self-contained primality checks for the strategy boundary

The previous note's primality claim can be checked directly, without invoking the full prime-graph structure theorem.

For T_n (centre c, intermediates x_i, private leaves y_i):
- If a module M contains adjacent u,v, then every neighbour of u must lie in M, since any outside neighbour is adjacent to u but cannot also be adjacent to v in a tree. Propagating along the connected tree gives M=V(T_n).
- Otherwise M is independent. For m in M, every neighbour z of m is outside M and must be complete to M, so M⊆N(z). If z=c, M⊆{x_i}, but a private leaf y_i distinguishes any x_i from another member. If z=x_i, M⊆{c,y_i}; for |M|=2, x_j (j≠i) distinguishes them. If z=y_i, |N(z)|=1. Hence no proper nontrivial module.

For Q_n=L(K_{2,n}), vertices A_i,B_i form two cliques with matching cross-edges:
- If M contains A_i,A_j, i≠j, then B_i,B_j must be in M. For k distinct from i,j, A_k distinguishes A_i,A_j from B_i,B_j unless it too lies in M; once A_k is in M, B_k similarly must be in M. Thus M is all vertices. The B-pair case is symmetric.
- Otherwise M={A_i,B_j}. If i=j, A_k for k≠i distinguishes them; if i≠j, choose k distinct from i,j (n≥3), and A_k distinguishes them. So M is trivial.

This confirms both families are connected prime for n≥3. Combined with the tree/cycle and two-clique/forest dichotomy, every H with |H|≥5 has arbitrarily large prime H-free graphs. The consequence is only a method boundary: any infinite nonexistence family must use more than the minimum-host-prime reduction.
