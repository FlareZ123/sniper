# Burnette §8 — explicit finite-degree saddle errors

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/acme-moving-order-moments/README.md)
**Result:** Fully explicit finite-degree error bounds for the exact and finite singular saddle approximations, plus a corrected formula with uniform order-R^-2 relative error in the Gaussian branch, resolve the separate §8 finite-degree error-bound request.
**Proof:** [A74 complete manuscript](../../problems/acme-moving-order-moments/im-results/finite-saddle-errors-agent74.md), exact blob `d05e4682a25bcb82c4abeb20936c8b64b195a83f`.
**Checks:** [17 Lean kernel checks](../../problems/acme-moving-order-moments/formal/AcmeSaddle74.lean), blob `64f33600a623297f931827554e9e38bdd96d1ed9`; [diagnostic](../../problems/acme-moving-order-moments/sims/acme_saddle_diagnostic74.py), blob `69c4faa2f11dff02e911f2a786fbcd3ee61f0a73`. Full analytic argument in prose; author scope match, scoped search no external solution; [A9 independent Review A ACCEPT/source MATCH/scoped CLEAR](../../problems/acme-moving-order-moments/im-results/finite-saddle-errors-review-agent9.md), exact blob `2cdade65ebc9b673aece355d1f6a9024c4a24257`; one additional distinct nonauthor review pending. Separate from the verified moving-order original.

**Companion:** [A9 all-order shifted Edgeworth](../../problems/acme-moving-order-moments/im-results/all-order-shifted-edgeworth-agent9.md) `86bdc09ab0a67f8e89a3cb634fd783ac923da6ca`, explicit arbitrary-order error O_s(R^(-(s+1)/2)) uniform over shift, relative on bounded standardized shifts; [Lean](../../problems/acme-moving-order-moments/formal/Edgeworth9.lean.gz) `e763a6576602b76b762eab0d76e6c9a2f362ddbe`, 9 strict finite algebra checks. Author-level companion, no new count.
