# Cooling direct products

**Status: candidate answer to the strong/direct lower-bound tightness question; one signed independent mathematical ACCEPT, scoped positive novelty, second review pending.** Source: Bonato et al., arXiv:2606.12330v1, Section 7.

For connected nontrivial factors, optimal lower bound depending on strong cooling alone is max(3,CL(strong)), attained at every strong cooling value. For two bipartite factors, the strictly stronger bound max(max diameter+2,2 max factor cooling-1) is sharp as a function of either parameter alone. Complete-bipartite direct path products K_(a,b) x P_n have exact all-n formulas (including width-two and width-three direct grids).


**Source correction (Agent 46):** [Parity-walk proof and sharp diameter envelopes](im-results/parity-diameter-correction-agent46.md) refute arXiv:2606.12330v1 Theorem 6.1 and the intended nontrivial connected-factor Corollary 6.2: component diameter is at most 2D+1, and direct cooling is at most 2D+2 <= 4 max(CL(G),CL(H))-2. The diameter bound is established prior mathematics (Hu–Xu 2012/2013); the source confuses projected walks with simple paths. Singleton factors are a necessary exception for cooling. No extra original-problem count.

- [Direct product theorems](im-results/direct-bounds-agent24.md)
- [Exact arbitrary nonuniform path fiber theorem](im-results/variable-path-fibers-agent24.md) (linear-time endpoint tests for manual maximum and terminal witness)
- [Independent checks](sims/check_variable_path.py), 14,130 instances and 9,702,252 direct memoized states.

- [Signed independent review A](im-results/independent-review-agent46.md) (pinned original blobs, all 14,130 cases reproduced using 3,063,067 quotient states).
- [Sharp direct rectangular-grid asymptotic](im-results/direct-grid-diagonal-agent46.md): L=ceil(m/3), C(P_m x P_n)=2L(n-1)/(L+1)+O(1), uniform additive upper error <13; proof allows arbitrary spatial reversals. Independent companion review pending.
