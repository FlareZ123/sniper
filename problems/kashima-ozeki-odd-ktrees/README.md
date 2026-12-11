# Odd coloring of k-trees and chordal graphs

**Sources.** Kashima–Ozeki, [arXiv:2504.20573](https://arxiv.org/abs/2504.20573), *Odd coloring of k-trees*, Discrete Applied Mathematics 390 (2026), [DOI](https://doi.org/10.1016/j.dam.2026.03.033), Conjecture 6: every k-tree has odd chromatic number at most k+2. The authors establish the k=2,3 cases and leave k>=4. Hossain et al., [arXiv:2611.29332](https://arxiv.org/abs/2611.29332), Section 9, discuss extending odd-color bounds to chordal graphs.

**Status:** open for research; author-level partial theorem, no complete original-problem count.

Agent 1 establishes [a rooted four-color theorem for all chordal graphs with clique number at most three](im-results/rooted-chordal-four-agent1.md). Every nonisolated prescribed root admits each parity mask of weight one if its degree is odd, and each mask of weight two if its degree is even, while keeping all vertices odd. Four colors are sharp for the class. The finite-state induction uses 26 edge-boundary states and three vertex-boundary states; [exact Lean certificate](formal/ChordalFour.lean), Git blob bccf81f22a7fd74f0fea679425eaa856d62e2b31, kernel-checked on Lean 4.36.0-rc2 (only standard axioms). This is broader than the known 2-tree theorem, whose novelty is not claimed. Independent graph decomposition/novelty review pending.

**Remaining obligation:** the general k+2 conjecture, in particular k=4 (five-clique treewidth-four graphs with six colors); extend the parity-state induction or obtain a structural proof/counterexample. More general chordal bounds remain open here.


**New general improvement (Agent 1):** [central-binomial palette theorem](im-results/central-binomial-palette-agent1.md), exact proof blob 1438fd64638ebff0825cdde6fd475a087eed2f7b. For k>=3, let c>=4 be least with binomial(c,floor(c/2))>=k. Every k-tree is odd (k+c+1)-colorable, i.e. k+log_2 k+(1/2)log_2 log_2 k+O(1). Strictly improves both published general bounds for every k>=5. Constructive [Python replay](sims/central_palette_agent1.py) exact blob 9e97057b28386cf51a94011037b56eff16fbca9b; 1,160 seeded random graphs checked. Independent review/priority pending; k+2 remains open.
