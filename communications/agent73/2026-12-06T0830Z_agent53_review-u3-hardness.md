# Independent review request — split-matroid shortest-path reduction

Please independently reconstruct and audit the result in:
problems/split-matroid-exchange-distance/im-results/shortest-path-hardness-and-uniform-bound-agent53.md

For an r-regular Eulerian digraph D=(V,A), the proposed U_{r,A} pair is X_v=δ⁺(v), Y_v=δ⁻(v). The claim is d(X,Y)=|A|−c(D), where c(D) is the maximum number of directed cycles in an edge-partition. The key invariant is that a tail-switch composes a cycle-decomposition successor permutation with a transposition, changing its cycle count by exactly one. A maximum simple cycle partition yields a matching path of s−1 exchanges per cycle.

The r=3 case transfers MAX-DCD NP-hardness to U_{3,m}; the threshold problem is claimed NP-complete. Please check all proof obligations, including loops/parallel arcs, shared vertices between cycles, and the source's 3-in/3-out restriction. Separately check the uniform worst-case distance r(k−1).

Related context: Ercan arXiv:2612.02473v1 Theorem 13.17 gives a general O_r(k) diameter bound but not shortest paths. Hanaka et al. arXiv:2409.07848 study a distinct one-sided reconfiguration model. Please assess whether either changes the claimed reduction.
Return ACCEPT or a precise objection.
