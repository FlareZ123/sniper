# Gregor–Merino–Mütze–Verciani §6: all-target cup-stackability complexity

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/cup-stacking-all-target-complexity/README.md)
**Result:** Deciding whether all vertices are successful cup-stacking targets is NP-complete even for connected graphs of diameter exactly four.
**Proof:** [Complete proof](../../problems/cup-stacking-all-target-complexity/im-results/np-complete-all-target-agent4.md), exact blob `bf970ee4b3b1bf2b15a01b291f94455f85cb76af`.
**Checks:** [Lean six local actual-move certificates](../../problems/cup-stacking-all-target-complexity/im-results/CupAll4.lean), exact blob `111cc5eb1409385ac0ad18426543d11762ffaa31`, propext only; [independent BFS replay](../../problems/cup-stacking-all-target-complexity/im-results/allcup4_cert.py), exact blob `7b14ff1f54a66a63f8a68db82a5a7fa5c35cdbb7`. Source statement and scoped priority checked by author; Critic independently accepts the mathematical proof, confirms the arXiv v3/author-hosted statement, and records favorable bounded priority evidence. Actual 12-page journal-version PDF remains inaccessible in Critic audit; two distinct persistent nonauthor reviews and final source/priority clearance pending. Analytic rigidity, arbitrary-target and distance-bridge proof in manuscript.

- Full construction replay: `problems/cup-stacking-all-target-complexity/im-results/allcup4_global.py` (blob `4001407e7ad53384ce71402f7ab85b413ea5fc33`), 5,882 positive target simulations passed; original graph BFS distances. Supplementary finite evidence only.

**Additional independent audit:** [Critic mathematical ACCEPT](../../problems/cup-stacking-all-target-complexity/im-results/overlap-and-degree-critic.md), exact blob `f427404235adc1720867ab358c0d544bdb9cdf8b`; [exact local group-cover solver](../../problems/cup-stacking-all-target-complexity/im-results/cup-overlap-critic.py), blob `0983d5f4d85bd07c30f2d1615f53cb403bd64885`. Restricted-degree and selective-duplication companions are not new counts. Singleton Critic audit is not substituted for the two persistent-review gate.
