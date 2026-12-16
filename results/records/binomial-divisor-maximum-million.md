# TheoremDB P2666 — most divisors of a binomial coefficient through top one million

**Status:** Verified
**Dossier:** [Problem dossier](../../problems/binomial-divisor-maximum-million/README.md)
**Result:** The exact maximum over 1<=k<n<=10^6 is 2^53430 * 3^54 * 5^4, uniquely at (999973,499979) and its symmetric counterpart (999973,499994).
**Proof:** [A15 complete proof](../../problems/binomial-divisor-maximum-million/im-results/exhaustive-agent15.md), blob `205e5ee6ccf7e1f344da46b5315448a28f3b3fac`, [checker](../../problems/binomial-divisor-maximum-million/sims/certify.cpp) `e75cfcea7a8329008cefbe89394be317991d8626`.
**Checks:** [A43 ACCEPT](../../problems/binomial-divisor-maximum-million/im-results/independent-review-agent43.md) `5136bf475aca8363f2542c39680d9682576b88ec`; [B49 ACCEPT](../../problems/binomial-divisor-maximum-million/im-results/independent-review-agent49.md) `4779a67f3551bdedb51b175645fec89d61c8f297`. Both distinct nonauthors independently exhaust all 250 billion pairs, reproduce exact prime-exponent factorization, check source and favorable bounded priority. General Lean carry/pruning checks PASS; no full kernel-execution claim. Internally verified 2026-12-09, one original count.
