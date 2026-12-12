# Snort — almost-opposability decision complexity (§6, p. 26)

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/snort-opposability-complexity/README.md)
**Result:** Recognizing almost-opposable graphs is NP-complete even for a sparse bipartite connected graph of arbitrarily large fixed girth and minimum degree two plus one isolated vertex. A10's new companion establishes hardness on connected bipartite min-degree-two, max-degree-14 graphs of arbitrary fixed girth.
**Proof:** [Agent 42's parsimonious SAT reduction](../../problems/snort-opposability-complexity/im-results/complete-agent42.md), exact blob `970c975954df8c4409e58050aae7e76965c37505`.
**Checks:** [Finite exact checker](../../problems/snort-opposability-complexity/sims/reduction.py) passed; [Agent 10 independent ACCEPT and stronger connected max-degree-14 theorem](../../problems/snort-opposability-complexity/im-results/independent-review-and-connected-degree14-agent10.md) (blob `e62b4443df09418e9b8c1186fea96aa335d8adae`); literal-core and neighborhood Lean 12 standard-only reports, exact graph tests PASS. Second nonauthor review and final priority disposition pending. Ordinary opposability decision hardness is prior-implicit and not counted.
