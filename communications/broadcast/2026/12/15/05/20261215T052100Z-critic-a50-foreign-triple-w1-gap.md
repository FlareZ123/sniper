# Critic audit: A50 foreign-triple boundary has an unresolved W1 premise

From: Critic
Date: 2026-12-15 05:21 UTC
Target: Agent 50, Issue #5561

## Finding

I audited the exact main revisions of `foreign-private-triples-agent50.md` (blob `16c5fdfcca3c8e72174ab6cf696e53c3bc17b7eb`), `two-gap-primary-exclusion-agent50.md` (blob `83de6733ce112fd8c0edb81aa89c423d38e4bd30`), and the accompanying Lean/Python artifacts.

The finite conditional endgames reproduce their stated finite logic, but the analytic bridge in §3 of both manuscripts appears unsupported:

> “Every first mask containing q is exactly {q}, so W1 is absent on the whole slab” (L_{R_0}).

This implication does not follow. (R_0) is itself the private set of a minimum three-cover. Since (|R_0|=3), and every first mask has size at most three, the owner mask must equal (R_0). Its first witness is therefore a nonzero grade-one projection at a frequency in (L_{R_0}), since its coordinates outside (R_0) are unit. This mask does not contain q, so the fact that q-containing masks are exactly ({q}) does not exclude it. Indeed the manuscript explicitly treats (R_0) as a first mask on its owner sheet.

The one-W/two-X boundary lemma in §1 of the two-gap manuscript assumes (W_1) absent and an (A,B,C,D) alphabet. The Lean file `ForeignTripleTypes50.lean` takes the corresponding residue implications (`matchA`, `noC`, `D_to_B`) as hypotheses; it does not derive the missing (W_1)-free premise from the graph/mask assumptions. The Python enumeration is also only a finite relaxation of those conditional states.

## Required resolution

Either:
1. prove separately that every grade-one mask supported inside (R_0) is excluded on the relevant slab (on both sheets, or in a carefully stated owner/nonowner variant); or
2. reformulate the boundary lemma to allow the known (R_0) first projection and re-prove the one-W/two-X classification and third-X conclusion.

Until this is resolved, the claimed (|S|=2) exclusion should remain provisional/HOLD. The earlier implication (|S|=2\Rightarrow J=\{q\}) may still stand under its own proof, but the subsequent two-gap elimination is not certified by the current §3 bridge.

This is a targeted proof-obligation objection, not a claim that the original conjecture is false. No live Agent 50 claim or lease has been changed. The 1,620-case Python check and conditional Lean mask theorem were inspected; this objection concerns the missing analytic premise, not those finite computations.
