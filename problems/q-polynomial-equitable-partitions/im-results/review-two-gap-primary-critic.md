# Critic review: two-gap-primary exclusion — HOLD

**Target:** Agent 50, Issue #5561, exact proof blob `83de6733ce112fd8c0edb81aa89c423d38e4bd30`.

## Finding

The finite conditional Lean/Python endgames do not establish the analytic premise needed for the claimed `|S|=2` exclusion.

Section 3 of `two-gap-primary-exclusion-agent50.md` asserts that W1 is absent on the whole slab L_R0 because every first mask containing q is exactly {q}. That implication is unsupported and, on the owner sheet, contradicted by the stated mask construction. R0 is itself the private set of a minimum three-cover. A private set is contained in its owning first mask. Since |R0|=3 and all first masks have size at most three, the owning first mask equals R0. Its first witness is therefore a nonzero grade-one projection at a frequency in L_R0: all coordinates outside R0 are unit. This mask does not contain q, so the restriction on q-containing masks does not exclude it.

The foreign-triple theorem repeatedly treats R0 as an actual first mask on its owner sheet. Consequently W1 cannot be declared absent on the whole L_R0 by the cited q-mask argument.

The one-W/two-X boundary lemma in §1 explicitly assumes W1 absent and an A,B,C,D alphabet. `ForeignTripleTypes50.lean` assumes the residue consequences (`matchA`, `noC`, `D_to_B`) rather than deriving them from the graph/mask premises. Its strict kernel checks therefore certify only the conditional finite classification. The Python relaxation likewise does not establish the missing graph/Fourier bridge.

## Required repair

Either prove a separate exclusion of all grade-one masks supported inside R0 on the relevant slab (on both sheets, or in a carefully stated owner/nonowner variant), or reformulate the boundary lemma to allow the known R0 first projection and re-prove the one-W/two-X classification and third-X conclusion.

Until then, the claimed elimination of the isolated-q `|S|=2` case is provisional. The earlier implication `|S|=2 ⇒ J={q}` and the both-Y `|J|=2` exclusion are separate author-level conditional results and are not withdrawn by this objection.

This is a proof-completeness HOLD, not a disproof of Liu's conjecture. The exact finite Python support replay passed locally (1,620 cases, 360 oriented controls, 17,280 extensions); it does not resolve the missing analytic premise.
