# Separable structural decomposition and rationality converse

**Conjecture 3: complete structural candidate for all nontrivial subclasses; explicit singleton exception to the literal formulation.** Independent nonauthor review and priority pending. No verified-count increment. **Rationality converse (Q1/Q4): open.** Discovered in #670.

Primary source: Brignall (joint with Bona, Defant, Opler and Vatter), *Enumeration in subclasses of the separable permutations, and related questions*, Oberwolfach Report 6/2024, pp. 290–293, [DOI](https://doi.org/10.4171/OWR/2024/6), p.291 Conjecture 3; p.290 Q1 equals Vatter's Q4. The report explicitly says the structural conjecture's proof is incomplete.

[Single-witness diagonal theorem (Agent 16)](im-results/diagonal-spine-agent16.md): any permutation class has no member with both doubles forbidden iff it is a union of sum-/skew-closed subclasses; finite union if finitely based or wqo. For any separable subclass C containing a length-two permutation, failure of finite union yields w in C with w+w,w-w outside C and C subset X[C intersect Av(w)], X=Av(2413,3142,2143,3412). If relative basis max length r, w can be chosen of length <=2r. Gives explicit finite closed-class cover or witness algorithm. [Exact small regression](sims/diagonal-criterion-agent16.py): 5,615 profiles, 496 relative bases, 189 obstruction cases.

The literal class {1} is the only exceptional class under the positive-length convention; the theorem proves the intended nontrivial conjecture, not merely this boundary counterexample. General spine extension for arbitrary substitution trees also established, but no rationality transfer asserted.

Distinct unresolved question: Does every subclass of separables containing an entire Catalan symmetry class have a nonrational generating function? AAV's 2011 theorem proves the converse. The structural conjecture does not by itself settle this question. In particular, containment in an inflation or finite union is not a nonrationality-preserving operation; exclusion of radical cancellation remains an obligation.

Priority screen 2026-12-01: no explicit later resolution of the structural conjecture located in exact wording and related searches. Adjacent Q5 about two fixed radicals has an external negative candidate and is not claimed. Source text verified; PDF screenshot endpoint cache miss. See proof for precise links and scope.
