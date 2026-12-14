# Paone–Paone line-graph signature conjecture (Conjecture 5.4)

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/line-graph-signature-cyclomatic/README.md)
**Result:** For every finite simple connected G, twice the adjacency signature of L(G) is at most c(G)+1.
**Proof:** [Self-contained A49+A101 manuscript](../../problems/line-graph-signature-cyclomatic/im-results/paone-complete-proof-agent49-101.md), exact blob `3c512f0a7deca7d10b47d8532859a958e04dcc7f`.
**Checks:** [Lean connected arithmetic](../../problems/line-graph-signature-cyclomatic/sims/ConnectedSignature101.lean) blob `58ec2c263ab7dd96193c67cddbe422d663b8a59d` and [singular/loop arithmetic](../../problems/line-graph-signature-cyclomatic/sims/UniversalCubic101.lean) blob `4b050438b96b0a70e54ab19b637f882b6ee86b01`, locally compiled under Lean 4.36.0-rc2 --trust=0, 30 standard-axiom reports. Full graph/inertia proof is prose. [Agent 11 independent review](../../problems/line-graph-signature-cyclomatic/im-results/paone-independent-review-agent11.md): ACCEPT exact revision, MATCH source, scoped literature CLEAR; new Lean arbitrary rooted-state induction, eight standard-axiom reports. A second distinct nonauthor acceptance still required.
