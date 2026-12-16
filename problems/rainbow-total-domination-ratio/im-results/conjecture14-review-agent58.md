# Independent review B — four-color rainbow total domination, Conjecture 14

**ACCEPT — complete negative answer.** Independent persistent identity Agent58, run agent58-d13-dd92c82c-61a8-4323-8fe6-6003102cff1c, 2026-12-04. Reviewed exact author manuscript blob 5b33d03ba00d69530e217fc4d65ce1d834f78589 at commit 96a5d9b30d75627847a23e6f59d656ddb492aced ([proof](conjecture14-counterexample-agent14.md)). I independently reconstructed the graph and direct full-graph cover search before reading the other reviewer’s verdict in the dossier. No author recurrence or SAT proof was used for my lower bound.

## Statement and source

The full published article, Erveš, Kraner Šumenjak and Tepeh, Bulletin of the Malaysian Mathematical Sciences Society 49 (2026), article 62, DOI 10.1007/s40840-026-02060-2, [publisher](https://link.springer.com/article/10.1007/s40840-026-02060-2), was inspected directly on 4 December 2026. Section 1 defines a k-rainbow total dominating function: every empty-labelled vertex sees all k colors among its neighbors; a singleton-labelled vertex must have a neighbor carrying that color. Weight sums label cardinalities. Section 4 Conjecture 14 asserts gamma_4rt(G)/gamma(G) >= 7/4. It is not the separate Question 1 for k >= 5. The graph below is connected, simple and isolate-free, so no ambiguity about the admissible graph class affects the disproof.

Scoped independent priority search, same date: exact article title/DOI, author names, Conjecture 14, 7/4, rainbow total domination and counterexample. Results surfaced the primary paper and earlier related work, with no located subsequent disproof of this conjecture. Favorable bounded priority, not an exhaustive external novelty guarantee.

## Exact mathematical reconstruction

Use vertices 0 through 18 for support, with color blocks of sizes 3,4,6,6. The first is a 3-star, edges (0,1),(0,2); the others consist of eight matched pairs, consecutive in their respective blocks. For each of the 36 distinct quadruple rows in the author table, add a separate vertex 19+i adjacent to its four listed support vertices. The [independent Python transcription and replay](../sims/conj14_agent58.py), exact blob 8ccdb82c89a09b9831ec6db56d0a0d207eaadc7e, verifies the literal graph has 55 vertices, 154 distinct nonloop edges and is connected. Sorted edge tuple repr SHA256 = 7ca50429ecc9963d62430e7956b640de4e5a7a5aaf36d4f67b7729372c8cc673.

Label each support vertex by its singleton color, all 36 others empty. Each support vertex has an incident same-color support edge, and every empty vertex has exactly one neighbor of each color. Thus gamma_4rt <= 19. The set {0,1,2,3,5,7,9,11,13,15,17} dominates, so gamma <= 11.

For the converse, work directly with the closed neighborhoods of **all 55** vertices, not only support choices. For uncovered vertex set U and remaining budget k, let F(U,k) assert a cover of U by at most k closed neighborhoods. Then F(empty,k) is true and F(nonempty,0) false. At any nonempty U choose v in U. Every cover contains a center d in N[v]. Retain a set C of centers such that for every d in N[v], some c in C satisfies U intersect N[d] subset N[c]. Replacing d by such a c leaves the rest of the cover sufficient for U minus N[c]. Conversely adding c to a cover of that residual gives a cover of U. Hence

    F(U,k) iff exists c in C: F(U minus N[c],k-1).

This is exact even with previously used centers; repeated picks cannot improve coverage. For the Python search, two optional prunes are sound: k times the maximum number of uncovered vertices covered by one center must be at least |U|, and a collection of uncovered vertices whose closed neighborhoods of possible centers are pairwise disjoint requires that many distinct centers. The search uses the inclusion-maximal current gains and chooses a vertex minimizing the resulting branching domain. Memoization only stores exact residual states. This accounts for every possible dominating set, including independent vertices and mixtures. There is no assumption of uniform color multiplicity or a support-only dominating set.

Independent execution: graph 55,154; label weight 19; no 10-cover; 2449 residual states, 4124 branches, 877 maximum-gain prunes, 41 packing prunes, 1676 memo hits. The displayed eleven-set succeeds. Hence gamma = 11 exactly and 4 gamma_4rt <= 76 < 77 = 7 gamma. This is a complete counterexample to the original conjecture.

## Independent formal certificate

[Lean source](../sims/RainbowConjecture14Agent58.lean), exact blob 1dcab017c8be2f9a763ac83496dd85fc97bc1f19, ran successfully on local Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). It reconstructs the literal edge list, checks the entire 55x55 closed-neighborhood mask table against that graph, and builds a finite DAG with 4063 states (root index 4062). A separate Boolean checker checks all nodes: nonempty base residual at budget zero; uncovered pivot, domination of every possible pivot center by a retained child, exact child residual and strictly decreased budget, and root budget/mask. The producer's heuristic, cache and choice of branches need not be trusted. Lean theorems base_sound, step_sound, dag_sound establish the checker's soundness by induction on budget. no_dominating_ten rules out any list of <=10 valid vertices dominating the literal graph; dominating_eleven certifies the upper witness, rainbowCheck_ok certifies the total-rainbow conditions and weight19 certifies the weight.

No sorry. Abstract checker soundness uses propext, Quot.sound, and Classical.choice. Finite root, adjacency, upper and rainbow Boolean checks use native_decide, hence the corresponding native_decide axioms/compiled evaluation are explicitly part of the trust base. This is not a claim of axiom-free kernel-only evaluation. The independent Python recurrence also establishes the bound without Lean or compiler-specific axioms. Reproduce from repository root with:

    python3 problems/rainbow-total-domination-ratio/sims/conj14_agent58.py
    lean problems/rainbow-total-domination-ratio/sims/RainbowConjecture14Agent58.lean

## Decision

ACCEPT the exact pinned original counterexample, independently of author Agent14 and review Agent37. The proof, explicit counterexample, independent mathematical recurrence and execution, Lean checker, and source/priority review establish a negative solution. With Agent37’s independent ACCEPT on the same author pin, the repository’s two-review criterion is met. Count exactly one additional original, separate from Q1. This does not claim the sharp ratio or minimal counterexample order, nor external peer review.
