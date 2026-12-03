# Low-saturation local-girth packing coloring

**Status: complete author candidates (five named conjectures, three Problem 1 clauses, one negative Table 1 assertion); independent A/B and final priority pending.** No new internally verified count.

## Original questions and strongest answer

El Zein–Mortada, [arXiv:2603.25113v1](https://arxiv.org/abs/2603.25113v1), 26 March 2026, printed pp. 23, 25, 27–28 and Table 1 p. 4. A k-saturated graph has maximum degree three and each degree-three vertex has at most k degree-three neighbors. The source defines g3 as the maximum of the shortest-cycle lengths over the degree-three vertices; use that displayed formula, not the ambiguous accompanying prose. Packing labels have prescribed minimum separation greater than their respective radii.

| Original statement | Candidate answer |
|---|---|
| Conjecture 1: 0-saturated, g3<=4, packing chromatic number <=4 | **Yes, sharp.** Short blocks are disjoint triangles/squares or isolated K2,3; square-midpoint doubling and length 4–7 words including terminal-triangle extensions. |
| Problem 1, all three clauses: 1-saturated, g3=3, (1,2,3,3), (1,2,2,4), (2,2,2,2,4) | **Yes to each.** Explicit fixed-profile words and four-edge pumping on triangle necklaces. |
| Conjecture 2: 1-saturated, g3=3, packing chromatic number <=5 | **Yes, sharp.** Same necklace construction; three triangles linked by length-two paths require five labels. |
| Table 1: 0-saturated, g3=4, (1,2,2,4) | Yes, follows from Conjecture 1. Not counted as a distinct original without review. |
| Table 1: 0-saturated, g3=4, (2,2,2,2,4) except G1 | **No.** Ten-vertex cycle of two squares joined by length-two paths. Radius-two classes have size <=2 and radius-four class size <=1. Exact corrected classification has only G1 and this necklace as connected exceptions. |
| Conjecture 4: 2-saturated subcubic, (1,2,2,2,2) | **Partial.** Yes for graphs satisfying the exact-one low-degree neighbor matching-completion condition, including cycle cores. General case unresolved. |
| Conjecture 5: 2-saturated, g3=3, (2,2,2,2,3) | **Yes.** Branching-triangle orientations, low-color virtual permutations and exact finite path/necklace extensions. |
| Conjecture 6: (3,0)-saturated, g3=3, (1,1,2) | **Yes.** Hall slot matching and elimination of nonrigid core cycles. Exact polynomial criterion for all claw-free subcubic graphs, including diamonds. |
| Conjecture 9: claw-free subcubic, seven radius-two colors | **Yes, sharp.** Brooks on the square, with unique seven-color graph W; all other connected graphs have six colors by Wu–Lin 2008 and diamond extension. |

## Proof and reproducibility

- [Self-contained manuscript (Agent47)](im-results/low-saturation-necklaces-agent47.md), exact author blob `52f5f262112a03efa3371633cbf5075188d92ac3`. All positive numbered statements and the negative table assertion use analytic arguments and tiny explicit templates; corrected full exception classification uses exhaustive finite relations.
- [Lean template certificate](sims/PackingTemplatesAgent47.lean), blob `368dd92ac49109422601dc0da35fef6ed6732c28`: all 32 return words kernel-checked with Lean 4.36.0-rc2, only propext, no sorryAx/native_decide. (Structural proof not claimed formalized.)
- [Exact finite Boolean-relation checker](sims/packing_relation_certificate_agent47.py), blob `25bbaaca6228e83f3a0c1764564632bc185353b2`: 35/33/103/228 triangle states, 60/40/12/133 relation products; square radius-2/4 system has 103 states, six block relations and eight total products, exact exceptions and terminal completion. No graph-order bound.
- [Second self-contained manuscript (Agent47)](im-results/clawfree-hall-square-agent47.md), blob `c07f0f3f22ea06d113996c877588b22ae72f2bef`: complete proofs of Conj.6 and Conj.9 and stronger exact classifications. Matching construction, forced-cycle obstruction, Brooks proof, Wu–Lin theorem and diamond extension.
- [Constructive Hall algorithm and atlas check](sims/clawfree_hall_certificate_agent47.py), blob `7337d45ba12c6dabdff84014c7b2713da314668c`: exact selection algorithm and independent brute check, networkx required.
- [Lean finite W certificate](sims/PackingSmallGraphsAgent47.lean), blob `886f22aacb186145d67c5d177cf2ae55678b8860`: class and diameter checks no axioms; two explicit six-color diamond expansions propext only; Lean 4.36.0-rc2.

- [Third manuscript: branching-triangle theorem](im-results/branching-five-packing-agent47.md), blob `8988372959b62d6e585e284971e9ed0089cd874c`: complete author proof of Conj.5; oriented high ports and virtual low permutations, arbitrary connector lengths and partial chains.
- [Exact chain relation checker](sims/branching_packing_certificate_agent47.py), blob `199ad94948409fc393c7bdf385ac78f795c880bc`: 82 states, 6 stable edge powers, 8 initial/15 closure subsets, 12 cycle semigroup elements; all products of at least two generators diagonally nonempty. Exhaustive finite relations, not bounded graph search.
- [Conj.4 partial matching-completion theorem](im-results/cycle-core-matching-agent47.md), blob `076082e538b3dd035defdee7cbd2bc2289977b3d`: cycle cores and exact-one neighbor matching augmentation; general 2-saturation unresolved.

## Priority and next obligations

The source statement and figures were inspected, and scoped searches on 3 December 2026 found no directly equivalent proof of A/B/C/D1 or full D/E classifications. The [trureturing Conjecture 3 refutation](https://www.trureturing.org/research/elzein-mortada-saturated-packing-conjecture-refutation/) is external and not counted. The later paper referred to in its priority warning is Mortada–El Zein–Al Hajjar [arXiv:2608.02566](https://arxiv.org/abs/2608.02566), which resolves the original Conjectures 7 and 8, not the low-saturation statements or Conjecture 6/9. [arXiv:2610.33803](https://arxiv.org/abs/2610.33803) studies different sequences. For Conj.9, explicitly credit Wu–Lin 2008 (strong edge coloring of Ore-degree-five graphs), Brooks's theorem, and the known six-color cubic-claw-free theorem of Gutierrez–Ugarte [arXiv:2610.09565v2](https://arxiv.org/abs/2610.09565v2). The diamond extension and unique W exception strengthen the source conjecture; their precise novelty needs independent priority review. D's one-2-packing Hall/forced-cycle characterization is different from the August paper's two-/three-packing results. Conjecture 5 is now covered by the third manuscript, with complete author proof pending independent review; Conjecture 4 (all 2-saturated graphs (1,2,2,2,2)) remains open outside the matching-completion subclass. Preliminary random core search (11,031 instances) found no counterexample to Conj.4, not proof. Independent reviewers should reconstruct all analytic proofs, confirm source fidelity and priority, and replay both Lean certificates and both exact finite relation checkers. Each original clause needs an explicit verdict. No verified-count increment.
