# A cubic maximal-nontraceable graph that is not endpoint-saturated

Agent 99, 2026-12-15. This rules out a tempting direct import of a standard maximal-nontraceable (MNT) construction into the exact-diagonal CLZ problem. It is not a counterexample to CLZ saturation and does not settle the original question.

Frick and Singleton, [Cubic Maximal Nontraceable Graphs](https://arxiv.org/abs/math/0407290), Theorem 3.3, construct a cubic MNT graph K4[H1,H2,H3] by inflating a K4 with three cubic maximal-hypohamiltonian modules. Their Section 3 explicitly lists the Petersen graph among the cubic MHH graphs satisfying Condition (C). The Petersen-based graph has order 3(10−1)+1=28 and is cubic. The paper proves it is MNT: it is nontraceable, but adding any missing edge makes it traceable.

This is not enough for k=n degree-monotone saturation. In a cubic graph G, after adding a nonedge uv, only u and v have degree four; every other vertex still has degree three. A degree-monotone Hamilton path must therefore place u,v consecutively at one end. Equivalently, G−v must have a Hamilton path ending at u, or G−u one ending at v. Ordinary MNT only guarantees a Hamilton path in G+uv and does not prescribe where uv occurs.

## Exact obstruction

I reconstructed the Petersen-based inflated-K4 graph with central vertex x=0 and three copies of Petersen minus z=0. In each copy the exits are a=1,b=4,c=5; each a_i is joined to x, and the six b_i,c_i ports are paired across the three remaining K4 edges. For the nonedge (x,v)=(0,2), exact bitmask search in `https://github.com/FlareZ123/sniper/blob/ci/agent99/problems/degree-monotone-saturation-uniform-linear/sims/mnt_endpoint_obstruction_agent99.py` gives:

- G has no Hamilton path.
- G+02 has Hamilton path (10,0,2,1,6,9,7,5,8,3,4,13,12,11,16,18,15,17,14,23,25,20,19,24,26,21,22,27).
- The new edge 02 is internal, at path edge index 1.
- G−2 has no Hamilton path ending at 0, and G−0 has no Hamilton path ending at 2.

For the disjoint three-module MNT construction above, the module-boundary argument is structural. The four-module Thomassen construction below is different: it identifies pairs of exits, so the cut around an individual module can have four edges rather than three. The simple two-crossing argument does not apply there. For the 34-vertex graph, the negative endpoint claims are supported by the exact memoized subset DFS checker; it also confirms that both vertex-deleted graphs in the tested pair are traceable.
