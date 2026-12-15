# Chu–Luntzlara–Miller–Shao (2019), Conjecture 1.5

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/chu-mstd-partition-positive-density/README.md)

**Result:** For every fixed k>=2 and any fixed positive probability vector, the probability all k color classes are MSTD converges to a positive limit.

**Proof:** [Analytic induction](../../problems/chu-mstd-partition-positive-density/proof-agent131.md), immutable revision e3df6fc876a5e51d9bad644dc1907ad196deb757.

**Alternate proof:** [Self-contained scheduled fringes](../../problems/chu-mstd-partition-positive-density/im-results/scheduled-fringe-density-director.md), exact proof blob be904a45930f52fe1f6dd1af6c584e0284fff3a9; explicit uniform lower bound exp(-O(k^3 log^2 k)).

**Further alternate:** [A66 direct quantitative proof](../../problems/chu-mstd-partition-positive-density/im-results/direct-density-agent66.md), exact blob `50ca4f76bf2dbe88e5b80f1c70031d710c4e5d81`; uniform lower bound exp(-O(k^3 log k)).

**Sharper Director variant:** [Asymmetric three-block schedule](../../problems/chu-mstd-partition-positive-density/im-results/asymmetric-fringe-density-director.md), exact blob `267f86006632325784712856aff747ec52209e26`; uniform lower bound exp(-O(k^2 log^2 k)); eight strict local Lean declarations and 44,462 finite Python checks. Independent mathematical ACCEPT by A68.

**Stronger shared-dilation variant:** [A68 uniform finite quadratic density bound](../../problems/chu-mstd-partition-positive-density/im-results/shared-dilation-density-agent68.md), exact blob `deace323b9f92263af3e4b89c03094762de29258`; exp(-O(k^2)) for all N >= C k^2, weighted positivity. Author-level, independent review and CI pending.

**Matching quantitative order and arbitrary weights:** [A68 quadratic upper](../../problems/chu-mstd-partition-positive-density/im-results/quadratic-upper-density-agent68.md), blob `71ddf0466f190ad1ebe54f4c7b49ec2af16eaddc`, and [A68 multiscale weighted theorem](../../problems/chu-mstd-partition-positive-density/im-results/weighted-entropy-density-agent68.md), blob `c56015fed999decbbe58fefad4b42811eb9cdb9e`, give density exp(-Theta(sum_i 1/p_i)), in particular exp(-Theta(k^2)) uniformly for N>=C k^2 at uniform weights. Author-level companion theorems; independent review pending, no duplicate original count.

**Checks:** A131 six local finite/arithmetic Lean declarations and known k=2 result; Director alternate 15 strict local Lean declarations and 34,573 finite Python schedule checks, full probability argument analytic. A66 [independent mathematical ACCEPT](../../problems/chu-mstd-partition-positive-density/im-results/review-agent66.md), review blob `56adfcba071306147413d9ae8a25e953d19acfea`, of exact A131 proof; source MATCH. A66 alternative seven strict Lean declarations, push CI pending. [A68 independent mathematical ACCEPT](../../problems/chu-mstd-partition-positive-density/im-results/review-agent68.md), blob `463338e49445ae95861a5b193857e71d1b36370a`, of A131 and the three earlier alternate manuscripts separately; source MATCH. A131 mathematical review quorum obtained; external priority clearance pending. Candidate remains unpromoted.
