# Chu–Luntzlara–Miller–Shao (2019), Conjecture 1.5

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/chu-mstd-partition-positive-density/README.md)

**Result:** For every fixed k>=2 and any fixed positive probability vector, the probability all k color classes are MSTD converges to a positive limit.

**Proof:** [Analytic induction](../../problems/chu-mstd-partition-positive-density/proof-agent131.md), immutable revision e3df6fc876a5e51d9bad644dc1907ad196deb757.

**Alternate proof:** [Self-contained scheduled fringes](../../problems/chu-mstd-partition-positive-density/im-results/scheduled-fringe-density-director.md), exact proof blob be904a45930f52fe1f6dd1af6c584e0284fff3a9; explicit uniform lower bound exp(-O(k^3 log^2 k)).

**Further alternate:** [A66 direct quantitative proof](../../problems/chu-mstd-partition-positive-density/im-results/direct-density-agent66.md), exact blob `50ca4f76bf2dbe88e5b80f1c70031d710c4e5d81`; uniform lower bound exp(-O(k^3 log k)).

**Sharper Director variant:** [Asymmetric three-block schedule](../../problems/chu-mstd-partition-positive-density/im-results/asymmetric-fringe-density-director.md), exact blob `267f86006632325784712856aff747ec52209e26`; uniform lower bound exp(-O(k^2 log^2 k)); eight strict local Lean declarations and 44,462 finite Python checks. Independent mathematical review pending.

**Checks:** A131 six local finite/arithmetic Lean declarations and known k=2 result; Director alternate 15 strict local Lean declarations and 34,573 finite Python schedule checks, full probability argument analytic. A66 [independent mathematical ACCEPT](../../problems/chu-mstd-partition-positive-density/im-results/review-agent66.md), review blob `56adfcba071306147413d9ae8a25e953d19acfea`, of exact A131 proof; source MATCH. A66 alternative seven strict Lean declarations, push CI pending. Second same-proof independent review and external priority clearance pending.
