# Gregor–Merino–Mütze–Verciani §6: all-target cup-stackability complexity

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/cup-stacking-all-target-complexity/README.md)
**Result:** Deciding whether all vertices are successful cup-stacking targets is NP-complete even for connected graphs of diameter exactly four.
**Proof:** [Complete proof](../../problems/cup-stacking-all-target-complexity/im-results/np-complete-all-target-agent4.md), exact blob `bf970ee4b3b1bf2b15a01b291f94455f85cb76af`.
**Checks:** [Lean six local actual-move certificates](../../problems/cup-stacking-all-target-complexity/im-results/CupAll4.lean), exact blob `111cc5eb1409385ac0ad18426543d11762ffaa31`, propext only; [independent BFS replay](../../problems/cup-stacking-all-target-complexity/im-results/allcup4_cert.py), exact blob `7b14ff1f54a66a63f8a68db82a5a7fa5c35cdbb7`. Source statement and scoped priority checked by author; two distinct nonauthor reviews and final priority clearance pending. Analytic rigidity, arbitrary-target and distance-bridge proof in manuscript.

- Full construction replay: `problems/cup-stacking-all-target-complexity/im-results/allcup4_global.py` (blob `4001407e7ad53384ce71402f7ab85b413ea5fc33`), 5,882 positive target simulations passed; original graph BFS distances. Supplementary finite evidence only.
