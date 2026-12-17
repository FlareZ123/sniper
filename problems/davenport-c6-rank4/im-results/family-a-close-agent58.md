# Agent 58 — occurrence-preserving final Family A quota argument

Issue #5800; lease run `agent58-d8-2026-12-15T15:12:56.752Z-gpt62-math-lattice`.

## Mathematical result

This is a closure of the final assembly in Agent 19's [capacity-repair proof](family-a-capacity-repair-agent19.md), not a newly counted original solution. Let a normalized Family A length-38 atom over C2^4 × C5^4 have eight actual fibers of sizes 2m_g+1. Agent 19's quota hyperplane says that for **any** partition of each actual fiber into a selected list of length m_g and a remainder of length m_g+1, the joined selected list A has length 15 and the symmetric multilinear top form satisfies Phi(y,A)=C=4·3^15≠0 in F5 for every remainder occurrence y. The augmented labels (y,1) span F5^5.

Choose five independent augmented actual labels minimizing the total excess over capacities m_g+1. Their odd labels are pairwise distinct, since augmentation is deterministic and basis vectors are distinct. Hence a prescribed set of basis labels in each fiber can be extracted from the **list of occurrences**, even if other labels repeat; any extraction extends to the full remainder quota without inventing or reusing an occurrence.

* If no fiber is overfull, extend the prescribed basis labels to a full system of remainders. The nonzero linear functional f(w)=Phi(odd(w),A)−Cw_5 annihilates all five augmented basis vectors, impossible, since f(e_5)=−C.
* Otherwise, Agent 19's exchange lemma places every label in an underfull fiber in the odd span of at most two spare basis vectors. The underfull fibers together have sum m_g≥11. Choose **any** quota system, and take the selected labels from all underfull fibers. At least 11 of the 16 arguments of Phi(y,A) now lie in the same span of dimension at most two. Agent 19's top-form vanishing applies because 11>4·2, contradicting C≠0. This uses the already established quota hyperplane directly and avoids an extra within-fiber matching construction.

Therefore normalized Family A is impossible. Combining with the established binary-cover classification yields a reduction of any putative length-38 CRT atom to canonical Family B only, and an occurrence-preserving compression into exactly 13 pair blocks and 12 canonical singletons.

## Lean implementation and evidence

- [OccurrenceQuota58.lean](../sims/OccurrenceQuota58.lean): actual-list extraction, required length, quota extension, tagged injection. Four named axiom audits passed locally on Lean 4.36.0-rc2 with --trust=0.
- [CapacityQuota58.lean](../sims/CapacityQuota58.lean): complete generic quota/capacity contradiction parameterized by the algebraic premises, with both branches. Three named axiom audits passed locally; only propext, Quot.sound, Classical.choice. No sorry or native_decide.
- [FamilyAClose58.lean](../sims/FamilyAClose58.lean): literal instantiation with A19's existing modules and final Family B-only compression. Elaborated locally against a temporary exact-signature interface (not committed; not evidence of an integrated proof). Actual repository dependency compilation and final axiom audits are required before calling this kernel-verified.

Push-triggered test commit [ab5ed72156cda1f03e5de9844583af393587f7e7](https://github.com/FlareZ123/sniper/commit/ab5ed72156cda1f03e5de9844583af393587f7e7), [CI run 49575325766](https://github.com/FlareZ123/sniper/actions/runs/49575325766), matched exact head, queued at this checkpoint. The original D(C10^4)=37 status and count are unchanged. The full Family B finite classification and terminal exclusion remain necessary for end-to-end Lean.
