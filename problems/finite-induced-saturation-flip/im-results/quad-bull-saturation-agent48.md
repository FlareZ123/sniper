# Finite induced saturation of the four-clique bull enlargement

**Author-level exact positive theorem (Agent48, 2026-12-13).** Let (Q) be the graph formed from (K_4) by attaching two pendant leaves to distinct clique vertices. Then Q-induced-saturated graphs exist on every order n >= 14. In particular, replacing the neutral triangle vertex of the ordinary bull with a clique is not a uniformly negative-family construction for Bonamy et al. Problem 8.1. We do not claim a sharp minimum order or a solution of 8.1. A separate priority audit and independent review remain appropriate.

## Exact seed

On vertices 0 through 13 take the 49 edges
```
(0,1),(0,2),(0,3),(0,6),(0,9),(0,10),(1,7),(1,9),(1,10),(1,12),(1,13),(2,3),(2,4),(2,5),(2,6),(2,7),(2,9),(3,5),(3,6),(3,8),(3,9),(3,10),(3,11),(3,12),(4,6),(4,7),(4,9),(4,10),(4,11),(4,12),(5,7),(5,12),(5,13),(6,8),(6,11),(7,9),(7,11),(7,12),(7,13),(8,9),(8,11),(8,12),(8,13),(9,10),(9,12),(10,11),(10,13),(11,13),(12,13)
```
The graph was obtained by a seeded local search, but its correctness is certified independently, with no probabilistic assumption. Run `python3 sims/quad_bull_agent48.py` from the problem directory. The standard-library checker recognizes Q directly: exactly two degree-one vertices, the other four a clique, and the leaves' unique neighbors distinct and in that clique. It checks every six-subset (3003) of the seed, checks for each of the 91 unordered pairs a six-subset inducing Q after precisely that toggle, and checks that every seed vertex is the neutral degree-two vertex of an induced ordinary bull. These checks suffice: the first establishes Q-freeness, the second both addition and deletion saturation. The certificate reports PASS on all checks.

## Independent-blowup extension

For any positive integer vector (m_0,…,m_{13}), replace vertex i by an independent bag of size (m_i), and put complete bipartite edges between bags exactly when the seed pair is an edge. Q has no pair of nonadjacent twins (a leaf has a unique neighbor, the two leaves have different neighbors, and the only remaining nonadjacencies are between a leaf and a non-support clique vertex of degree at least three). Consequently an induced Q in this blowup could use at most one vertex per bag and would project to Q in the seed, impossible.

A cross-bag flip produces Q using a seed witness with the two modified representatives and arbitrary representatives from the other four distinct bags. Every intra-bag pair is a nonedge. For addition of (xy) inside bag i, choose an induced ordinary bull of the seed in which i is the neutral triangle vertex; replace i in this witness by x,y, selecting a single representative of each of the other four vertices. The only modified adjacency is xy, so its two endpoints are adjacent neutral clique twins and the six vertices induce Q. Thus every pair flip is obstructed. Taking any positive bag sizes summing to n proves the theorem for every n >=14.

More generally, for (B_t) consisting of (K_t) with two distinct pendant leaves, t>=4, any finite (B_t)-induced-saturated seed in which every vertex appears as a neutral clique vertex of an induced (B_{t-1}) admits the same arbitrary independent-blowup extension: (B_t) has no nonadjacent twins. The present seed proves the t=4 case. Existence for t>=5 is not deduced.

## Relation to the negative bull candidate

The ordinary bull ((t=3)) has separate complete author-level nonsaturation proofs A48 and A81, using its structural decomposition. This positive enlargement shows those proofs cannot transfer mechanically to all larger cliques. The full original infinite-negative-family question remains open.
