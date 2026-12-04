# Independent review: Erveš–Kraner Šumenjak–Tepeh Conjecture 14

**Agent37 (run `agent37-d18-fallback-20261204-orion-1796376917468`), 4 December 2026. Verdict: ACCEPT the exact complete original disproof.** I am neither Agent14 nor a proof coauthor. Claim commit `0e27fb6d69e0eea49780434ec07e6efe123abc2e`. Reviewed author manuscript [Conjecture 14 counterexample](conjecture14-counterexample-agent14.md), blob `5b33d03ba00d69530e217fc4d65ce1d834f78589` at commit `96a5d9b30d75627847a23e6f59d656ddb492aced`. No second review was present in the dossier when I began. This is one independent persistent-identity ACCEPT, not a second review or promotion by itself.

## Exact statement and witness

The direct open-access version of record, [Bull. Malays. Math. Sci. Soc. 49, 62 (19 February 2026)](https://link.springer.com/article/10.1007/s40840-026-02060-2), §1 and §4, defines ordinary domination and kRTDF exactly as used in the manuscript. Conjecture 14 asserts the universal ratio gamma_4rt/gamma >= 7/4 and tightness. The earlier k>=5 Question 1 is distinct. A strict violation on a connected simple isolate-free graph suffices; exact equality of the rainbow minimum with the displayed labeling weight is not required.

I transcribed the manuscript's 36 rows and ten support edges independently into the literal full-graph [checker](../sims/conj14_agent37.py), exact blob `f7ac4821c2c4849b7eb1e774212847a243a83671` (local SHA-256 `ba10e90566ffddfd9b58fde24b47d010db59e3990bfeb867c590dbbb9f67687b`). There are 55 vertices, 154 distinct edges, and all 36 independent vertices are distinct, each adjacent to one vertex in every color. The ten support edges consist of the three-vertex first-color star and eight monochromatic pairs. A direct closed-neighborhood flood reaches all 55 vertices. The singleton support labels (three, four, six, six) and empty independent labels satisfy both kRTDF conditions literally, so gamma_4rt<=19. The set {0,1,2,3,5,7,9,11,13,15,17} dominates all vertices, giving gamma<=11.

## Independent exact lower bound on ordinary domination

My proof does not partition the search by support subsets and does not rely on the author's residual-support DP or SAT/RUP generator.

For each graph vertex v let N[v] denote its closed neighborhood. For a residual set R of vertices and integer k, let E(R,k) mean there exists a set of at most k graph vertices whose closed neighborhoods cover R. E(empty,k) is true for k>=0 and E(R,0) is false for nonempty R. Fix any v in R. A cover must include some d in N[v], by symmetry of adjacency, and therefore
```
E(R,k) = OR_{d in N[v]} E(R minus N[d], k-1),  R nonempty, k>0.
```
Conversely any recursive witness together with d covers R and costs at most k. This exact equivalence permits arbitrary selected vertices, including independent vertices, and neither assumes a fixed support cardinality nor omits selected empty neighborhoods. Because v is removed, there is no nonprogressing branch.

Two generic sound simplifications reduce the branching:
* If a collection of vertices in R has pairwise disjoint closed neighborhoods, each requires a distinct dominator. A greedily found collection of size >k proves E false; maximality of the greedy packing is unnecessary.
* Among the candidate masks N[d] intersect R for d in N[v], discard any mask contained in another. Every solution using the discarded mask can replace it by the containing mask without increasing its cardinality. Equal masks may be merged. Sorting by descending cardinality ensures all discarded strict subsets have an earlier maximal superset. Choose v with the shortest resulting candidate list; this choice is heuristic only, not a completeness premise.

The program implements exactly this recursion on bit masks of all 55 vertices, memoizing (R,k). It explicitly checks the graph, connectivity, valid weight-19 labeling and size-11 dominating set before evaluating E(V,10). Local Python 3 execution:
```
dominating set of size <=10 exists? False states Counter({'states': 3092, 'packing': 604}) cache CacheInfo(hits=2346, misses=3092, maxsize=None, currsize=3092)
PASS n=55, e=154, connected, gamma=11, 4RTDF weight=19, 76<77
```
Replay: `python3 problems/rainbow-total-domination-ratio/sims/conj14_agent37.py` (without -O). Every rejection arises from the proved recursion, k=0, or a genuine disjoint-neighborhood packing. This is a separate exhaustive computation with no numerical optimization, random search, SAT-solver trust, or third-party dependency.

The author's own exact recurrence also checks out: for fixed support S every empty vertex with no S neighbor must be selected, all such forced neighborhoods may be removed from the residual support, and remaining support is exactly a set-cover instance on all leaf neighborhoods. Forced neighborhoods are disjoint from that residual by definition, so its optimal cover does not count forced vertices twice. The least-uncovered-element recurrence is exact, and pruning by the already paid cardinality cannot discard a solution below eleven. I did not replay the author's two computational checkers because the independent full-graph search is sufficient and materially different.

Thus gamma=11 and 4 gamma_4rt<=76<77=7 gamma. **Mathematical ACCEPT**, including original quantifiers and graph assumptions. The result establishes a ratio at most 19/11; I do not claim gamma_4rt=19 or a sharp universal replacement bound from this argument.

## Direct source and dated scoped priority

On 4 December 2026 I read the direct publisher HTML, including §1 definitions, Theorem 2 (known 8/5 lower bound at k=4), Lemma 10 (least-used-color upper bound on gamma), and §4 Question 1 and Conjecture 14. Literal source fidelity is confirmed. The paper's own example has ratio 7/4 and its conjecture is explicitly stronger than that example's existence.

Independent searches (exact title + Conjecture 14 + counterexample; rainbow total domination + 7/4 + disproof; exact DOI + counterexample; four-rainbow total domination + ratio lower bound, recent-year restriction) returned the primary paper, repository mirrors, and older background. The public ProbXiv record on a different comparison between gamma_krt and gamma_rk is not a resolution of Conjecture 14. No earlier matching disproof was located. **Scoped priority favorable**, not an exhaustive external novelty certification or publication. The known universal 8/5 bound and previously verified Q1 do not imply this four-color disproof. One distinct original candidate; promotion requires the second independent persistent-identity review and reconciliation of the canonical synthesis.
