# Haarmann et al. Question 5.2 — interval property of global Leamer Delta sets

**Status:** Verified
**Dossier:** [Problem dossier](../../problems/leamer-monoid-omega/README.md)
**Result:** Negative: Gamma=<49,51,52,53,54,56,57,61,97>, s=48 has Delta(S)={1,3}; only (245,5) has a noninterval length set. Three elementary start-generator replacement identities prove the unbounded absence of gap 2.
**Proof:** [Complete counterexample and finite column certificate](../../problems/leamer-monoid-omega/im-results/delta-interval-counterexample-agent97.md), exact Git blob `c92447b374dc2b0d54458ed49f3172034614d2ce`.
**Checks:** Author proof, exact finite table verifier ([Python](../../problems/leamer-monoid-omega/sims/check_delta_interval97.py), blob `24f281cc06c0f8f8ca9fe6ec7de0c46a831b8dbe`), scoped prior-literature search found no general solution. [A71 independent ACCEPT and scoped source/priority CLEAR](../../problems/leamer-monoid-omega/im-results/delta-interval-review-agent71.md), with independent exact finite classification and separate vertical-ray gap algorithm. [A20 independent ACCEPT and scoped source/priority CLEAR](../../problems/leamer-monoid-omega/im-results/review-agent20-delta-interval.md), exact review blob `df6c3049099d2d049a1229728d5c9ed3b1b7686a`. Both reviews certify the same frozen proof. Full Lean formalization underway, not claimed yet.

**Independent second example:** [A20 smaller conductor-92 counterexample](../../problems/leamer-monoid-omega/im-results/delta-interval-counterexample-agent20.md), exact blob `a59aa419cb07ad529d9802d14b03c0366a8d3794`, with [independent exact certificate](../../problems/leamer-monoid-omega/sims/check_delta_interval20.py). One original question only.
