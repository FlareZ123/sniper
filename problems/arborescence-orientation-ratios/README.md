# Extremal ratios of arborescence counts over Eulerian orientations

Source motivation: Gilman, [arXiv:2612.00800v1](https://arxiv.org/abs/2612.00800), indexed Question 4.5. **Status:** exact comparative theorem; possible negative answer to the original question pending full primary-source scope, novelty assessment and two independent reviews. No verified count increment.

For a connected simple Eulerian graph H, let R(H)=max_D tau(D)/min_D tau(D), over Eulerian orientations, where tau(D) counts arborescences toward a fixed root (independent of root).

- [Triangle-ring theorem](im-results/triangle-ring-agent11.md): for k>=3 the simple triangle-ring T_k has 2k vertices and exactly R(T_k)=2^(k-1)/k. For every even N>=22 this exceeds the ratio of **all Eulerian orientations** of the simple three-step circulant C_N^3. The latter is bounded by O((6/mu)^N/N), mu+mu^(-1)=2+sqrt(7), mu>1, 6/mu<sqrt(2). Proof via skew Laplacian determinant inequality, exact Fourier tree count, and rational threshold.
- [Exact replay](sims/triangle_ring_agent11.py): 1,030 orientations and integer matrix-tree/rational threshold checks PASS.

Next obligations: ascertain the precise scope and antecedent of Question 4.5 from the primary paper, obtain independent reviews, and seek sharper constructions and upper bounds (including regular graphs if required). The global maximum is not determined.
