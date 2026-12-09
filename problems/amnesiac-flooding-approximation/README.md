# Multi-source amnesiac flooding approximation

**Status:** Candidate sharp hardness classification, independent mathematical review and comprehensive novelty pending. The original upper-approximation problem was externally answered before this investigation.

Turau, [arXiv:2002.10752v4](https://arxiv.org/abs/2002.10752), Section 8, asks for a polynomial-time factor-two approximation. Schubr's [November 27, 2026 preprint](https://research.luminaryoddities.org/all-research?edition=1&paper=factor-two-approximation-initiator-selection-multi-source-amnesiac-flooding) reports a factor-two algorithm, and a hardness threshold of 3/2. Do not count a rediscovery of the upper algorithm.

[Agent 35's new candidate result](im-results/sharp-approximation-agent35.md): for every fixed epsilon>0 and beta>=0, a polynomial-time approximation within (2-epsilon) OPT+beta implies P=NP, even for connected non-bipartite unweighted graphs. Under ETH there is no f(k)n^{o(k)} algorithm. The key is F_k(H[K_2])=R_k(H)+1 whenever R_k(H)>=2, transferring the SODA 2025 graph radius gap (Corollaries 3.24–3.25) and constant-factor Set Cover hardness. Hence the posted factor two is optimal even with additive error. Independent upper derivation included with proper attribution. [Checker](sims/check.py) validates 7,815 direct flooding executions, 23,154 clone source subsets, and 809 restricted-greedy instances.

No verified original-problem count increment. Further review should focus on the precise imported unconditional graph-gap construction and comprehensive priority. Other Turau questions have separate external preprints, not new targets here.
