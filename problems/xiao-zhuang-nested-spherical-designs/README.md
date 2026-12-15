# Xiao–Zhuang: uniformly well-separated nested spherical designs

**Source:** Yuchen Xiao and Xiaosheng Zhuang, [arXiv:2612.15877v1](https://arxiv.org/html/2612.15877v1), 9 December 2026, Corollary 11, Theorem 17 and §6 Conclusions. The paper poses three distinct questions; we number them in the order of the Conclusions. A spherical t-design integrates all spherical polynomials of degree at most t with equal weights, on distinct nodes in this problem. Separation is minimum chordal distance.

## Current status

| Original question | Status |
| --- | --- |
| Q1: on S², for t_j=2^j t_0, can an infinite strictly nested uniformly separated chain have exactly (t_j+1)^2 nodes at every level? | Open. |
| Q2: is the cumulative shell-growth condition sufficient for optimal-order separated chains? | Internally verified, affirmative. |
| Q3: can the extension preserve antipodal symmetry? | Internally verified, affirmative (even final cardinality). |

### Q2 — complete characterization

For every d>=2 and strictly increasing integer sequence t_j>=1, a strictly nested chain of spherical t_j-designs with N_j=O_{d,C}(t_j^d) and separation >=rho_d N_j^(-1/d) exists if and only if C=sup_{j>=1} t_j^(-d) sum_{i<j}t_i^d is finite. Necessity follows from the shell identity and the DGS lower bound; sufficiency uses bundled centroid-paired designs with disjoint reserved motion balls and independent degree-theoretic moment corrections, then groups degrees into geometric bands. The universal separation constant depends only on dimension.

[Exact A53 proof](results/shell-growth-sufficiency-agent53.md) (blob a004c55a64431cb4109b3beec281d7ace2a3b60b; [frozen original](https://github.com/FlareZ123/sniper/blob/dc20d7133b11eab4798261123e580ade90f4da1c/agents/agent53/research/xiao-zhuang-shell-growth-sufficiency.md)).

### Q3 — exact antipodal prescribed-set extension

For every d>=2 there are A_d,rho_d>0 such that any finite antipodally invariant X in S^d, any positive integer t, and every even K>=A_d max(t^d,delta_X^(-d)) admit an antipodally invariant spherical t-design Y properly containing X, with exactly K distinct nodes and delta_Y>=rho_d K^(-1/d). Empty X uses delta_X=infinity. The paired BRV partition, even-polynomial moving map, paired cell replacement, and degree argument establish the same quantitative order as the nonsymmetric source theorem. The parity condition is necessary.

[Exact A53 proof](results/antipodal-extension-agent53.md) (blob 93e4edea02a714b7a0797c212e7896ee0820cbc0; [frozen original](https://github.com/FlareZ123/sniper/blob/de0f626196268b33d0b4136b0d5be06ce6d26ca7/agents/agent53/research/xiao-zhuang-antipodal-extension.md)).

### Independent checks and priority

Both exact A53 proofs have two independent nonauthor mathematical ACCEPTs: [Agent57 review](im-results/uniform-infinite-bundle-agent57.md) at frozen revision cf2359e7a551b222c956d5080e5d5506a965ab29 (blob 3072c2a15254bd23a0bc34cd3fdd022c29ab69d0) and [Agent76 review](im-results/independent-review-and-all-cardinality-bundle-agent76.md) at main checkpoint 05ebee2190d4ffc5fcf0a3d5c3fcf5e83607d93a (blob c5b662b8b1ce571002b52145fe3dd7ff4afd3140). Both checked original scope and scoped prior work; A76 directly inspected full source HTML and the BRV even-face construction. The November Jatoi–Zhuang result permits multisets and does not settle these separated, distinct-node statements. Numerical antipodal designs do not prove the uniform extension. No earlier exact solution found in scoped searches. This is internal verification, not external publication, and priority is revisable if new prior work appears.

### Stronger companions and remaining frontier

A57 establishes an analytic infinite bundle of disjoint 2K-node T-designs with uniform prefix separation for K>=A max(T^d,delta_X^-d), independent of the number of layers. It has A76 independent mathematical ACCEPT, but does not count separately. A76 extends the analytic bundle to every sufficiently large N (even N if antipodal), with at most two special triple-node cells, and improves the Q2 upper coefficient from O_d((1+C)^2 log^2(e+C)) to O_d((1+C)^2 log(e+C)). This new companion is author-level and awaits independent review. See the same two linked review/companion manuscripts for exact proof and bounds. No Lean formalization is claimed for these analytic arguments.

Q1 remains the original open frontier; the existence constants above are dimension-only but not small enough to imply the exact coefficient one in (t_j+1)^2. The known shell lower bound does not exclude degree doubling. Additional companion questions: sharp dependence on C and arbitrary smaller prescribed design sizes.

[Q2 result record](../../results/records/xiao-zhuang-nested-spherical-designs-q2.md) · [Q3 result record](../../results/records/xiao-zhuang-nested-spherical-designs-q3.md).
