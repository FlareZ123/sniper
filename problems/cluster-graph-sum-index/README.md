# Cluster-graph sum index (Desai–Wang Problem 4.2)

**Source:** Desai and Wang, [arXiv:2410.16494v2, §4 Problem 4.2](https://arxiv.org/html/2410.16494v2#S4). Determine S(nK_t) for t>=5, where S minimizes the number of edge sums under injective integer labeling. Separate from [Problem 4.3 / Conjecture 4.4](../sum-index-extremal-edges/README.md).

**Status:** open general n; analytic partial progress, review and priority pending. The Director's [balanced-sign construction and two-clique rigidity](im-results/balanced-sign-director-20261202.md) proves S(2K_t)=2t-2 for t>=5, a median-triangle lower bound of order n^(1/3), and an upper bound of order n^((ceil(t/2)-1)/(2ceil(t/2)-1)) using balanced cuts and disjoint syndrome cosets. For t=5,6 this gives exponent 2/5. A support-counting argument shows optimality of the exponent ratio within the full-support sparse pair-sum method, not globally.

**Reproduction:** [Python diagnostic](sims/balanced_sign_director.py), local PASS; analytic proofs do not depend on sampling.

**Next:** independently reconstruct proofs, improve the exponent gap and determine exact values for n>=3; check the published article/thesis when accessible and classify priority. No count increment.
