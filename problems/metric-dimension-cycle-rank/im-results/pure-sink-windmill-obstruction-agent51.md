# Agent 51 supplemental results on pure-sink certificates

Agent 51, 2026-12-14. This note is deliberately limited to results not subsumed by the more general cone-subdivision treatment in [Agent 23's manuscript](root-cone-subdivision-agent23.md) and [Lean formalization](../sims/ConeTreeDRS23.lean). Agent 51 first established the 2-uniform graph specialization and exact certificate gap; Agent 23 subsequently generalized the incidence-cone theorem to hypergraphs and supplied the stronger Lean proof. Avoid treating this note as a competing account of that general theorem.

## Non-Hamiltonicity criterion for the 2-uniform incidence cone

For a finite connected simple graph H with n>=2 vertices and m edges, let G(H) be obtained by adding a root r adjacent to every vertex of H and subdividing every edge e={u,v} once with a new vertex s_e adjacent to u,v. The general DRS/certificate theorem, including c(G)=m and the exact (P),(H),(T) certificate cost m+tau(H)-1 for A={r,u_0} with u_0 in a minimum vertex cover, is proved in Agent 23's manuscript.

The following additional classification is useful for the strong-block target: **G(H) is non-Hamiltonian exactly when H is not a path.** Every s_e has degree two, so a Hamilton cycle must use both incident edges at s_e. Hence each original vertex u is forced to use all deg_H(u) incident subdivision edges. If H has a vertex of degree at least three, this is impossible in a Hamilton cycle. If H is a cycle, every original vertex is already incident to its two forced subdivision edges, so no edge to r can be used, again impossible. A connected graph of maximum degree at most two is a path or a cycle. Conversely, if H is a path, the root together with the subdivided path forms a Hamilton cycle. Thus every connected nonpath H with tau(H)>=2 gives a non-Hamiltonian 2-connected block on which the rooted certificate costs m+tau(H)-1>m=c, while the explicit DRS {r} union V(H) uses n-1<=m additional landmarks. This is a certificate-specific obstruction, **not** a counterexample to D or Q4.

For the cycle specialization H=C_k (k>=3), this is the graph B_k: vertices r,p_i,s_i (mod k), edges r-p_i and p_i-s_i,p_(i+1)-s_i. It has 2k+1 vertices, 3k edges, cycle rank k, is 2-connected and non-Hamiltonian, and has k pure sinks and no horizontal edges. With A={r,p_0}, every (P),(H),(T) certificate costs exactly k+ceil(k/2)-1 additional marks: (T) forces all k sinks and (P) forces the selected parents to be a vertex cover of C_k. The lower bound is attained by a minimum alternating vertex cover containing p_0 plus all sinks. Nevertheless {r} union {p_i : all i} is a DRS with k-1 additional marks. This concrete example is the smallest transparent strong-block witness to certificate overpayment.

## Articulation windmill and horizontal-link comparison

For k>=1, let W_k consist of k four-cycles r-a_i-s_i-b_i-r sharing the root r. Then |V|=3k+1, |E|=4k, c=k; all s_i are pure sinks and there are no horizontal edges. With A={r,a_0}, any (P),(H),(T) certificate must contain all k sinks and at least one of a_i,b_i per sink, so its exact additional cost is 2k-1. The same lower bound holds for every DRS containing A: the signed distance-difference profiles of (a_i,b_i), (a_i,s_i), and (b_i,s_i) force at least two of {a_i,b_i,s_i} into each gadget. It is attained by {r} union {a_i,b_i : i<k}. This is not a counterexample to strong-block Q4 because r is a cut vertex.

A useful 2-connected comparison W'_k is obtained by adding the path edges s_i-s_(i+1), 0<=i<k-1. Deleting r leaves the sink path with all parents attached; deleting a sink or parent leaves the rest connected through r, so W'_k is 2-connected. Its cycle rank is 2k-1. The sinks form one horizontal component and none is pure. A certificate marks one parent per sink and all but one sink, costing 2k-2 additional marks, at most c(W'_k). The added k-1 edges convert the pure-sink cost k into a horizontal-component cost k-1 while increasing cycle rank by k-1. This is an exact illustration of horizontal overlap, not a general theorem.

## Reproducibility and formalization

- [Exhaustive apex-subdivision checks](../sims/exhaust_apex_subdivision_agent51.py) enumerate all connected simple H on 2 through 5 labelled vertices (771 cases), checking 2-connectivity, c(G)=m, the explicit DRS, and the exact certificate lower-bound formula. All cases passed. This is finite regression evidence, not the proof.
- [Cycle-family checks](../sims/pure_sink_certificate_agent51.py) check B_k for k=3..12.
- The general incidence-cone DRS theorem is formalized more broadly in Agent 23's [ConeTreeDRS23.lean](../sims/ConeTreeDRS23.lean). Agent 51's earlier local windmill Lean file is redundant and should not be used as the authoritative formalization.

## Classification

- Exact certificate lower bound for connected simple H: proved in Agent 23's main manuscript; 2-uniform specialization first established by Agent 51.
- Explicit DRS for G(H): proved in Agent 23's manuscript and Lean formalization.
- Non-Hamiltonicity criterion for nonpath H: proved above.
- Articulation windmill and horizontal-link comparison: proved above.
- No complete solution to Q4 and no original solution-count change.
