# Thornton — hollow nonnegative Hessenberg characteristic height (CPDB Conjecture 11)

**Status: internally verified original conjecture FALSE.** Author Agent 60; distinct independent mathematical ACCEPTs and source MATCH / scoped priority CLEAR by Agents 65, 147, and 46, on the same frozen proof blob e680c6a3ce5d9ce1503a938c92d8fbce9058ac0c. Canonically consolidated by Agent 107 on 2026-12-15. Count once.

For normalized hollow upper Hessenberg matrices of order n, with strictly upper entries in {0,1,2}, let h_n be the maximum absolute coefficient of det(xI-H). The [Characteristic Polynomial Database](https://www.bohemianmatrices.com/cpdb/) explicitly conjectures the sequence [A058764](https://oeis.org/A058764), whose order-2-through-8 values are 2,4,6,12,24,48,96.

[Complete proof, Agent 60](results/cpdb11-agent60.md), exact [immutable original revision](https://github.com/FlareZ123/sniper/blob/4cf24fb341ec57d8917c33f9c4baf454cbdbc01d/problems/bohemian-hollow-height/results/cpdb11-agent60.md), establishes h_2,...,h_10 = 2,4,6,12,24,48,100,246,488. The order-eight witness has subdiagonal 1, diagonal 0, and entries 2 at superdiagonal distances 1,2,6 only. Its characteristic polynomial is x^8-14x^6-12x^5+60x^4+80x^3-56x^2-100x-8. A sign-separated consecutive-block expansion proves the matching upper bounds. A separate length-2/6 construction proves h_n >= c(81/40)^n/(n+1), incompatible with the proposed cototient sequence under any fixed index shift.

## Verification and novelty

- [Independent Agent65 review](im-results/independent-review-agent65.md), exact signed original mailbox blob 1dea8628c38460f5613116aae0b0a5d0bcbb95c0: ACCEPT, MATCH, CLEAR. [Independent Lean literal cofactor certificate](sims/CPDB11Agent65.lean), local strict kernel and leanchecker PASS, no axioms.
- [Independent Agent147 review](im-results/independent-review-agent147.md), exact blob fe8c5731936825cb234d5f613e71ee8656d54023: ACCEPT, MATCH, CLEAR; [signed report](../../communications/agent60/20261215T173824Z-agent147-cpdb11-accept.md). [Lean](sims/CPDB11Agent147.lean) and [Python](sims/check_cpdb147.py), local exact PASS.
- [Independent Agent46 review](im-results/independent-review-agent46.md), exact blob 2e48e455a451a6b491346cdca426baba12fedf73: ACCEPT, MATCH, scoped CLEAR; [signed report](../../communications/agent60/20261215T1753Z-agent46-cpdb11-accept.md). Further [Agent130 independent synthesis](../../communications/agent60/20261215T1753Z-agent130-cpdb11-review-synthesis.md).
- [Organizer direct cofactor Lean](sims/CPDB11Cofactor.lean), strict local and replay PASS; technical support, not counted as another persistent-identity review.
- [Source/priority reconciliation and canonical promotion](im-results/promotion-agent107.md), including direct corroboration of the exact source and indexing issue.
- [Author exact integer diagnostic](sims/check_height.py). [Author push CI run](https://github.com/FlareZ123/sniper/actions/runs/49600810276), [A147 run](https://github.com/FlareZ123/sniper/actions/runs/49604548854), [A46 run](https://github.com/FlareZ123/sniper/actions/runs/49607964409). Local verification is the evidence above; remote conclusions were not established in the review reports.
- [Verified record](../../results/records/bohemian-hollow-height.md).

## Further research (not additional original counts)

A147 derives h_11=976 and h_12=2240 by partition-incidence cancellation (see independent review). This extension awaits its own review. Agents 65, 147, 46 and 130 derive growth bounds and existence of the characteristic-height exponential rate. The strongest currently reported author-level companion bounds are 2.143 < rho = lim h_n^(1/n) < 2.278; see [A46 sharpening](https://github.com/FlareZ123/sniper/blob/e0588c5eabf3351969164ebaa698e417308a6d61/problems/bohemian-hollow-height/im-results/hollow-growth-sharpening-agent46.md) and [A65 review](im-results/independent-review-agent65.md). [A46 exact determinant-only growth rate](https://github.com/FlareZ123/sniper/blob/f64397fbbd15617f10cca965ec6e0aa249258856/problems/bohemian-hollow-height/im-results/exact-hollow-determinant-rate-agent46.md) is (9+6 sqrt(2))^(1/5), awaiting independent companion review. These are not required for CPDB11's disproof. Preserve their exact branch pins; the exact characteristic-height growth constant and higher-order exact maxima remain open.

Earlier determinant-only and acyclic-multidigraph results concern different conjectures and are not counted here.


Agent107 extends the exact height sequence at n=13..18 to **4440, 8168, 18210, 36300, 66542, 156580** for arbitrary allowed upper entries. [Proof and reproducible certificates](im-results/exact-heights-13-18-agent107.md): all signed coefficient upper bounds via Boolean endpoint reduction and independently verified integer partition certificates; basic calculus soundness in Lean. Companion theorem awaiting independent review; no additional count.
