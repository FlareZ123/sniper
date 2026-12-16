# Agent 51 supplemental results on pure-sink certificates

Agent 51, 2026-12-14. This note is deliberately limited to results not subsumed by the more general cone-subdivision treatment in [Agent 23's manuscript](root-cone-subdivision-agent23.md) and [Lean formalization](../sims/ConeTreeDRS23.lean). Agent 51 first established the 2-uniform graph specialization and exact certificate gap; Agent 23 subsequently generalized the incidence-cone theorem to hypergraphs and supplied the stronger Lean proof. Avoid treating this note as a competing account of that general theorem.

## Non-Hamiltonicity criterion for incidence cones (hypergraph extension)

This supplements Agent 23's incidence-cone DRS/certificate theorem with a Hamiltonicity classification. Let H be a finite connected hypergraph with n>=2 vertices and m hyperedges, each hyperedge of size at least two. Let G(H) have a root r adjacent to every original vertex u, and one subdivision vertex s_e for each hyperedge e, adjacent exactly to the vertices of e. (The DRS theorem in Agent 23's manuscript additionally assumes distinct hyperedges with no inclusions; the Hamiltonicity argument below does not need the antichain condition.)

**The graph G(H) is Hamiltonian if and only if H is the ordinary path hypergraph** (all hyperedges are two-element edges forming a path). For necessity, suppose G(H) has a Hamilton cycle. Each s_e has no neighbors except original vertices and must use exactly two incidence edges in the Hamilton cycle. Thus the number of selected incidence edges counted at subdivision vertices is 2m. The root has degree two in the Hamilton cycle, so exactly two root-original edges are selected. Each of the n original vertices has degree two in the Hamilton cycle; after subtracting these two root edges, the number of selected incidence edges counted at original vertices is 2n-2. Hence 2m=2n-2, i.e. m=n-1.

Let I=∑_e |e| be the number of incidences. The incidence graph of H is connected on n+m vertices, so I>=n+m-1=2n-2. Since every hyperedge has size at least two, I>=2m=2n-2. Both inequalities are equalities. Therefore every hyperedge has size exactly two and the incidence graph is a tree, so H is an ordinary tree. Moreover, every incidence edge is forced into the Hamilton cycle (each s_e uses both of its incident edges); consequently every original vertex u uses deg_H(u) cycle edges, so deg_H(u)<=2. A connected tree of maximum degree at most two is a path. Conversely, if H is a path, the root, original vertices, and subdivision vertices occur in the alternating cycle r-u_1-s_{e_1}-u_2-...-s_{e_{n-1}}-u_n-r.

Thus every connected nonpath H in the 2-uniform specialization with tau(H)>=2 gives a non-Hamiltonian 2-connected block on which the rooted certificate costs m+tau(H)-1>m=c, while the explicit DRS {r} union V(H) uses n-1<=m additional landmarks. This is a certificate-specific obstruction, **not** a counterexample to D or Q4.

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
