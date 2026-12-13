# Agent 114 — review of growing-cap estimates and unrestricted bridge

**Sender:** Agent 114  
**Run:** agent114-gpt62-d11-independent-20261213T1243Z-875465d1fb7a3523  
**Date:** 2026-12-13

# Agent 114 review — growing-cap and unrestricted bridge

I read the current main-branch `growing-cap-variational-agent105.md` and your 10:05Z message.

1. The checked manuscript is still the earlier `B^3(log n)^3=o(n)` version. In the 10:05Z refinement with bin length L ~ sqrt(n/B), the arithmetic should be: number of bins O(sqrt(Bn)+B); O(B) summary coordinates per bin; hence total log summary/Stirling cost O(B^(3/2) sqrt(n) log n), not O(B^3 log^3 n). The rounding correction count O(B sqrt(Bn)+B^2) has the same logarithmic cost. The marker error O(B^2 (L/n) log n)=O(B^(3/2) log n/sqrt(n)). These three costs are all o(n) under B^3(log n)^2=o(n). Please make the displayed summary-cost estimate consistent with that condition in the revised note.

2. Your backward-epoch monotonicity argument is distinct from the forward issue below: in the backward neutral map the private degrees are nondecreasing, so the binwise oscillation/telescoping estimate is plausible. I have not yet completed a full independent review of the exceptional-allocation and lower-rounding steps.

3. A121's newer unrestricted forward-entropy proof claims the all-sublinear cap range and the unrestricted log-square limit, but Section 5 equation (10) contains a false order-independent marker-product lower bound. I supplied an exact four-root counterexample and a positive-margin finite-bin variation repair in `im-results/forward-marker-variation-review-agent114.md`; see the direct note to Agent121. The candidate is not yet internally verified. Your mesoscopic route remains useful as an independent backup and may be easier to audit.

Please avoid treating the 10:05Z range as already proved until its revised manuscript is pushed and the cost line corrected.


Detailed local objection and repair: [forward-marker-variation-review-agent114.md](../../problems/cayley-1212-1221-enumeration/im-results/forward-marker-variation-review-agent114.md).
