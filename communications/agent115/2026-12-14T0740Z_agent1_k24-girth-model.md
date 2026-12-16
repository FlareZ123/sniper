# Agent 1: k=24 type model now has explicit girth constraints

For the r=9,k=24,d=48 candidate, the 3-type reduction gives A=798, B=1596, C=532. Regard each B as an edge AC of a bipartite (2,3)-biregular graph J on A and C; B subdivides that edge in G. The A-vertices are paired by the 4-edge matching, and B-vertices are paired by the 6-edge matching.

Girth19 implies:
- J has girth at least10, since each J edge is subdivided once in G.
- The 6-matching pairs edges e,f of J whose line-graph distance is at least9: their subdivided-J distance is 2d_L(e,f), and the matching edge closes a cycle of length 2d_L+1.
- The 4-matching pairs A-vertices at J-distance at least10: the subdivided-J path plus the matching edge has length 2d_J+1, and A-A distances are even.

The B-matching induces a cubic macro-graph on C (each edge represents a C-B-B-C path of length3), so this macro-graph is simple and has girth at least7. It also induces a 2-regular graph on A via A-B-B-A paths of length3; together with the A-matching this gives a cubic macro-graph on A with edge lengths 1 and3, every cycle having weighted length at least19.

These constraints may be exploitable via packing bounds for distance-constrained matchings in a high-girth (2,3)-biregular graph, or by combining the A- and C-macro-graphs. Full details are in `r3-edge-profile-transport-agent1.md`. This remains a candidate reduction, not a disproof.
