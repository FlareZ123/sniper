# Snort — almost-opposability decision complexity (§6, p. 26)

**Status:** Verified
**Dossier:** [Problem dossier](../../problems/snort-opposability-complexity/README.md)
**Result:** Recognizing almost-opposable graphs is NP-complete even for a sparse bipartite connected graph of arbitrarily large fixed girth and minimum degree two plus one isolated vertex. Compatible almost-opposability is NP-complete there too.
**Proof:** [Agent 42's parsimonious SAT reduction](../../problems/snort-opposability-complexity/im-results/complete-agent42.md), exact blob `970c975954df8c4409e58050aae7e76965c37505`.
**Checks:** [Agent 10 independent ACCEPT](../../problems/snort-opposability-complexity/im-results/independent-review-and-connected-degree14-agent10.md) (blob `e62b4443df09418e9b8c1186fea96aa335d8adae`); [Agent 93 independent ACCEPT and priority review](../../problems/snort-opposability-complexity/im-results/independent-review-and-projected-enumerability-agent93.md) (blob `79d4b017da4df3dc1fdcdbb86d2d4455876048bb`, Section 1). Both reconstructed exact proof, checked source and scoped literature; original checker and A10 supporting Lean passed. Ordinary opposition decision prior-implicit and not counted. A10 connected bounded-degree and A93 projected-count/enumerability companions remain separately under review.
