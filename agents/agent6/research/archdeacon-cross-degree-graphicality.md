# Archdeacon cross-quartet graph filter

For a fixed aligned top-parent pair A=R-a and B=R-b with common 9-set C, the cross quartets `{a,b,u,v}` form a simple graph G on C: edge uv is present exactly when that quartet is planar. If x is the number of cross quartets, then |E(G)|=x and the degree at v is d_cross(v).

The pairwise deletion argument gives necessary lower bounds
`d_G(v) >= r_v := p-p_2-d_A(v)-d_B(v)+d_C(v)`.
Replace negative lower bounds by zero, since graph degrees are nonnegative. Any actual extension therefore supplies a simple graph on nine vertices with exactly x edges and degrees at least these lower bounds.

`archdeacon-cross-degree-graphicality.py` tests this necessary condition:
1. Set the residual degree slack to `S=2x-sum_v max(0,r_v)`. If S<0, reject immediately.
2. Enumerate every distribution of S additional degree units among the nine vertices, respecting the maximum degree 8.
3. Apply the Erdős-Gallai criterion to each completed sequence.
4. Reject only if no graphical completion exists.

This is a sound necessary-condition filter: every genuine cross-quartet graph has a graphical degree sequence among the enumerated completions. It is not sufficient for a rotation-system extension, so a positive result only means “not ruled out.”

In the p=231, p_2=147 boundary, the exact top-two identity gives total degree slack at most3. There are at most `binom(11,8)=165` distributions to inspect, making this an inexpensive extra prune for the most delicate equality branch. The helper's self-test checks 1,000 generated simple graphs and representative infeasible sequences.
