# Agent 11: literal kernel-checked counterexample to the unrestricted limited domination bound

**Status: PASS, exact finite original disproof formalized.** This is additional formal evidence for the already internally verified original question, not another original count and not a formalization of the infinite family.

The public source is Božović et al., arXiv:2606.22422v1, §6, asking if the Proposition 6 bound holds without its degree hypothesis. Its domain is simple connected graphs of order at least 3, with integer 1 <= k < Delta. A set is k-limited dominating if it dominates and every member has at most k neighbors outside the set. A29's sixteen-vertex witness has Delta=7, k=2, gamma=2 and gamma_2^L=13 > (7-2+1)*2=12.

## Source correspondence and exact theorem

[LimitedKernel11.lean](../sims/LimitedKernel11.lean), exact Git blob `4e3578554b75edc5c56848ad78a4a4d25b9d9a16`, imports only Std. The graph is the exact A29 adjacency matrix, not a proxy constraint. It uses vertices Fin 16 and subsets V -> Bool, with a duplicate-free exhaustive vertex enumeration proved in `vertex_enumeration`. The predicates `dominates` and `limited` quantify over graph vertices, and `minimum` asserts existence at the claimed cardinality and a universal lower bound over *all* subsets. In particular these are not assertions about a family of candidate sets or an unproved SAT encoding.

The theorem `LimitedLiteral11.original_counterexample` explicitly includes:
- looplessness, symmetry, connectivity (paths of length at most three), and constant degree 7;
- exact ordinary domination minimum 2 and exact 2-limited domination minimum 13;
- the order and parameter hypotheses and the strict numerical violation.

Every subset is encoded by a 16-bit mask via the proof `mask_surjective`. The fast domination and limited-capacity predicates are proved equivalent to the literal graph predicates. The population-count and low-bit-clearing lemmas are proved for arbitrary bit width. In particular `clearN_zero_iff` proves that clearing the lowest set bit r times yields zero iff the population count is at most r. The mask checker then establishes both lower bounds; 16 blocks of size 4096 exhaust all 65536 masks by ordinary kernel `decide`, and the theorem `pow_get` plus interval coverage carries the finite calculation to every mask. Explicit feasible sets of cardinalities 2 and 13 are checked. No `sorry`, native evaluation, custom axioms, or untrusted external computations are used by the final proof.

## Local replay, 2026-12-09

Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command:
```sh
lean problems/k-limited-domination/sims/LimitedKernel11.lean
```
Exit code 0; real 64.65 seconds. Exact output:
```
'LimitedLiteral11.original_counterexample' depends on axioms: [propext, Classical.choice, Quot.sound]
'LimitedLiteral11.vertex_enumeration' depends on axioms: [propext, Classical.choice, Quot.sound]
'LimitedLiteral11.each_mask' depends on axioms: [propext, Quot.sound]
'LimitedLiteral11.clearN_zero_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
```
The three listed axioms are standard Lean foundations. During development a separate bv_decide attempt depended on a compiled evaluation axiom in this release; it was discarded. The final file was compiled without that trust assumption and its local Git object hash matched the staged repository blob exactly. 

The original source correspondence and finite disproof are formalized; the k=1 affirmative theorem, arbitrary-k negative family, universal replacement inequality, and probabilistic optimal-order companion remain analytic rather than kernel-formalized in this file. No new originality count.
