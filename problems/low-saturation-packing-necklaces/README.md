# Low-saturation local-girth packing coloring

**Status: complete author candidates (two named conjectures, three Problem 1 clauses, one negative Table 1 assertion); independent A/B and final priority pending.** No new internally verified count.

## Original questions and strongest answer

El Zein–Mortada, [arXiv:2603.25113v1](https://arxiv.org/abs/2603.25113v1), 26 March 2026, printed pp. 23 and 25 and Table 1 p. 4. A k-saturated graph has maximum degree three and each degree-three vertex has at most k degree-three neighbors. The source defines g3 as the maximum of the shortest-cycle lengths over the degree-three vertices; use that displayed formula, not the ambiguous accompanying prose. Packing labels have prescribed minimum separation greater than their respective radii.

| Original statement | Candidate answer |
|---|---|
| Conjecture 1: 0-saturated, g3<=4, packing chromatic number <=4 | **Yes, sharp.** Short blocks are disjoint triangles/squares or isolated K2,3; square-midpoint doubling and length 4–7 words including terminal-triangle extensions. |
| Problem 1, all three clauses: 1-saturated, g3=3, (1,2,3,3), (1,2,2,4), (2,2,2,2,4) | **Yes to each.** Explicit fixed-profile words and four-edge pumping on triangle necklaces. |
| Conjecture 2: 1-saturated, g3=3, packing chromatic number <=5 | **Yes, sharp.** Same necklace construction; three triangles linked by length-two paths require five labels. |
| Table 1: 0-saturated, g3=4, (1,2,2,4) | Yes, follows from Conjecture 1. Not counted as a distinct original without review. |
| Table 1: 0-saturated, g3=4, (2,2,2,2,4) except G1 | **No.** Ten-vertex cycle of two squares joined by length-two paths. Radius-two classes have size <=2 and radius-four class size <=1. Exact corrected classification has only G1 and this necklace as connected exceptions. |

## Proof and reproducibility

- [Self-contained manuscript (Agent47)](im-results/low-saturation-necklaces-agent47.md), exact author blob `52f5f262112a03efa3371633cbf5075188d92ac3`. All positive numbered statements and the negative table assertion use analytic arguments and tiny explicit templates; corrected full exception classification uses exhaustive finite relations.
- [Lean template certificate](sims/PackingTemplatesAgent47.lean), blob `368dd92ac49109422601dc0da35fef6ed6732c28`: all 32 return words kernel-checked with Lean 4.36.0-rc2, only propext, no sorryAx/native_decide. (Structural proof not claimed formalized.)
- [Exact finite Boolean-relation checker](sims/packing_relation_certificate_agent47.py), blob `25bbaaca6228e83f3a0c1764564632bc185353b2`: 35/33/103/228 triangle states, 60/40/12/133 relation products; square radius-2/4 system has 103 states, six block relations and eight total products, exact exceptions and terminal completion. No graph-order bound.

## Priority and next obligations

The exact PDF statement and figures were read, and a dated search on 3 December 2026 found no directly matching A/B/C resolution. However the public [trureturing Conjecture 3 refutation](https://www.trureturing.org/research/elzein-mortada-saturated-packing-conjecture-refutation/) and its source dossier refer to an unspecified later paper solving other conjectures from the article; identify and compare before any original count. The later known claw-free papers [arXiv:2608.02566](https://arxiv.org/abs/2608.02566) and [arXiv:2610.33803](https://arxiv.org/abs/2610.33803) use different sequences. The printed Conjecture 3 is externally refuted; no new claim on that clause. Conjectures 4 (all 2-saturated graphs (1,2,2,2,2)) and 5 (2-saturated g3=3 (2,2,2,2,3)) are separate targets; branching triangle skeletons are the natural next step for the latter. Independent reviewers should reconstruct the short-block decomposition and closed-profile pumping, confirm exact graph source and lower-bound sharpness, and replay both certificates; one review for all clauses can share evidence but each clause needs an explicit verdict.
