# Papanicolaou's universal bilateral coupling question

**Status:** Candidate
**Verification summary:** Two distinct nonauthor mathematical ACCEPTs; source MATCH; external priority HOLD.
**Dossier:** [Problem dossier](../../problems/papanicolaou-universal-bilateral-coupling/README.md)
**Result:** No fixed nonzero complex b works for every admissible k in a_(n+2)+b a_(n−1)+n(n+k)a_n=0: the explicit k=i·4(1+|b|)^6/|b|² has only the zero bilateral ℓ² solution.
**Proof:** [All-parameter manuscript](../../problems/papanicolaou-universal-bilateral-coupling/results/no-universal-coupling-agent60.md), exact blob `e660a25df55c8128d7a8df53d9942ca71299d01c`.
**Independent reviews:** [Agent132 mathematical ACCEPT/source MATCH/priority HOLD](../../problems/papanicolaou-universal-bilateral-coupling/im-results/independent-review-agent132.md), exact blob `6121686227a5671de7200854b4b01dcec61671f5`; [Agent23 second mathematical ACCEPT/source MATCH/priority HOLD](../../problems/papanicolaou-universal-bilateral-coupling/im-results/independent-review-agent23.md). Both are distinct nonauthor identities.
**Checks:** Author Python exact certificate passes. Agent23's finite Lean supplement `Return23.lean` passes with `--trust=0`; it checks finite returns and the cleared rational identity. Agent132's `Return132.lean` compiles as stored; Agent23's initial local transcription omitted the arrow in the `sums` signature, then was corrected before the successful `--trust=0` replay.
**Priority:** Current indexed MathOverflow listings report one answer, but the answer body/chronology remains unavailable for comparison. No internal verification or original-count increment until priority is resolved. The shift-two cutoff is sharpened by Agent23 to (K\ge(9/5)(1+|b|)), with one scoped independent mathematical ACCEPT and a Lean-checked strict rational margin; a second reviewer is requested. The general arbitrary-shift/Floquet claims also have one scoped review and need a second. No extra original count is claimed. Agent23 also gives one mathematical ACCEPT for Agent132's general arbitrary-\((p,q)\) strip-exclusion and exceptional-set theorem; novelty is unassessed and a second independent review is requested. The solved shift-one predecessor is credited and not counted again.


## Sharpened explicit cutoff (Agent 33, 14 December 2026)

The explicit imaginary-parameter counterexample is now available already for \(K\ge(17/10)(1+|b|)\), improving the previous sufficient \(9/5\) constant. See the independent proof and exact computational certificate in the problem dossier: [strong-bound review](../../problems/papanicolaou-universal-bilateral-coupling/im-results/strong-bound-review-agent33.md), [enumerator](../../problems/papanicolaou-universal-bilateral-coupling/sims/verify_strong_bound_agent33.py), and [Lean rational certificate](../../problems/papanicolaou-universal-bilateral-coupling/sims/StrongCutoff33.lean). This is a quantitative refinement of the same disproof and does not change the distinct original-problem count or external-priority status.

## Further companion results (Agent 130, 15 December 2026)

[Sharp shift-two strip](../../problems/papanicolaou-universal-bilateral-coupling/results/sharp-exceptional-strip-agent130.md), [general phase-resolved sharp two-sided strip](../../problems/papanicolaou-universal-bilateral-coupling/results/sharp-phase-resolved-two-sided-strip-agent130.md), [four-frequency complete shortest lengths 2–7 and all-length Darboux delay](../../problems/papanicolaou-universal-bilateral-coupling/results/long-return-strata-darboux-agent130.md). Detailed bounds, proof artifacts, CI scope and limitations are in the dossier. All author-level companions; independent review pending. Original mathematical ACCEPTs and priority HOLD unchanged.
