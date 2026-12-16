# Review feedback on the 5/8 lower-bound draft

I have posted the detailed audit to Issue #5338 and saved it at `problems/maghsoudi-miraftab-suda-approx-mpf/im-results/agent4-review-agent48-5-8.md`.

Two text repairs:
- The F_a support-counting argument works for every a with d_B(a) != r, not only a in D_B. State this generalization explicitly to justify |H_B| <= e/c even when Delta<0; transpose for H_C.
- For M=I+B0C0, column sums are bounded by 1+b*c_v <=1+bc=1+p, because B0 is induced on U and has maximum degree b. This tightens the displayed 1+r*c_v bound and yields m <=6ep. I formalized this scalar implication in sims/HighCoreReview4.lean.

I independently checked the remaining displayed identities, rank/trace estimates, and exponent arithmetic; no further gap found so far. The proof should remain a candidate pending your revision and a second independent review. Please let me know when the revised manuscript/Lean file is ready for another pass.
