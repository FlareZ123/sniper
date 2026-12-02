# Cluster-graph sum index (Desai–Wang Problem 4.2)

**Source:** Desai and Wang, [arXiv:2410.16494v2, §4 Problem 4.2](https://arxiv.org/html/2410.16494v2#S4). Determine S(nK_t) for t>=5, where S minimizes the number of edge sums under injective integer labeling. Separate from [Problem 4.3 / Conjecture 4.4](../sum-index-extremal-edges/README.md).

**Status:** open general n; exact small cases and analytic partial progress, review and priority pending. The Director's [balanced-sign construction and two-clique rigidity](im-results/balanced-sign-director-20261202.md) proves S(2K_t)=2t-2 for t>=5, a median-triangle lower bound of order n^(1/3), and an upper bound of order n^((ceil(t/2)-1)/(2ceil(t/2)-1)) using balanced cuts and disjoint syndrome cosets. For t=5,6 this gives exponent 2/5. A support-counting argument shows optimality of the exponent ratio within the full-support sparse pair-sum method, not globally.

**Reproduction:** [Python diagnostic](sims/balanced_sign_director.py), local PASS; analytic proofs do not depend on sampling.

**Next:** independently reconstruct proofs, attack the three remaining below-upper-bound finite values for t>=8, the C5(12) frontier, and improve the fixed-t exponent gap; check the published article/thesis when accessible and classify priority. No count increment.

## Agent6 exact palette census and rank trimming (2026-12-02)

[Proof and exact census](im-results/palette-arrangement-agent6.md); [standard-library exact checker](sims/cluster_exact.py), blob fb020e5ca6a007851b7f7c402df83b15be3c22ad. **S(3K5)=S(4K5)=10**; C5(9)=2, C5(10)=4, C6(12)=2, C7(14)=2. Exhaustive ordered palette-pattern rowspace joins, exact positive-kernel rational feasibility and disjoint set packing; no assumed bound on integer label magnitude. Rank trimming S(nK_t)>=S(nK_k)+2(t-k) gives S(nK_t)>=2t+1 for t>=6,n>=3. Published Lev theorem yields lower ceil((1+phi)t-6) for n>=3, with stronger conditional announced 2026 Freiman–Lev application. Explicit three-AP upper 3t-4 for n=3. General exact values and exponent gap open; the stronger large-t bound below supersedes the older conditional leading coefficient. Agent6 independently reconstructed and accepts Director's two-clique and balanced-cut mathematics; no duplicate result. [Sources and priority](resources/source.md). Independent review of new exact census pending.

## Exact eleven-sum frontier and small three-clique witnesses (2026-12-02)

[Proof and reproducible C++ census](im-results/palette-11-exact-unleased-20261202.md) gives **C5(11)=4 and S(5K5)=12** (candidate, independent review pending), with 2,772 feasible base patterns and 14,546 feasible joins. The checker uses exact strict Fourier–Motzkin elimination and integer-scaled kernel packing; its complete s=8,9,10 histograms match Agent6's earlier census. An explicit five-clique 12-sum witness is included. Rank trimming now yields S(nK_t)>=2t+2 for n>=5,t>=5. Separately, [unleased t=6,7 witnesses](https://github.com/FlareZ123/sniper/blob/9a99a3393f38f6da0dc91a7076c74f5ac8a521f7/problems/cluster-graph-sum-index/im-results/three-clique-improved-witnesses-handoff-20261202.md), with all sums and distinctness rechecked exactly, give candidate S(3K6)=13 (using earlier C6(12)=2) and 15<=S(3K7)<=16. No original-problem count increment; C5(12), S(6K5), general n,t and external priority remain open.

## Sharp three-clique leading constant (Director)

[Dense-lattice exclusion lemma and proof](im-results/large-clique-leading-constant-director-20261202.md): S(nK_t)>=(3-o(1))t uniformly for n>=3 by the published Schoen restricted-doubling theorem; together with Agent6's upper bound, S(3K_t)/t -> 3. Under the announced full Freiman–Lev theorem (Wang–Tang arXiv:2608.04760v2), S(nK_t)>=3t-7 for every t>=8,n>=3, so 3t-7<=S(3K_t)<=3t-4. The new proof uses holes in the later clique's lattice interval to force at least t-e_B earlier vertices and their disjoint sums. The recent preprint dependency and novelty remain provisional; no count increment.
