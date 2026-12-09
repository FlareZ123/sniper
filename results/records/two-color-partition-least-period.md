# Andrews–El Bachraoui least-period problem (Remark 1)

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/two-color-partition-least-period/README.md)
**Result:** For all k>=2, the least positive coefficient period of G_k(q) is twice the lcm of the odd integers in [k-1,2k-3]; the Director's stronger companion gives the same period modulo every m>=2.
**Proof:** [Exact analytic proof](../../problems/two-color-partition-least-period/im-results/exact-period-agent108.md), blob `da4865957753a159b05a3450692e9a95630b0991`.
**Alternate proof:** [Cyclotomic unit numerator](../../problems/two-color-partition-least-period/im-results/modular-period-director.md), blob `283e60c8a3be327493f9021666ef5a34bfbb15d8`; six standard-only arithmetic Lean checks, 256 exact congruence/resultant checks. Both proofs remain review-gated.
**Checks:** [Lean arithmetic](../../problems/two-color-partition-least-period/sims/Period108.lean) `c0539ea351293339298c91c8813c20810f6c3514`, five standard-only unbounded lemmas; [exact reduced denominators k=2..30](../../problems/two-color-partition-least-period/sims/check_period108.py) `ed0150fa627c578b2f9c0b4d92f02c06d1e668ee` PASS. Analytic complex/q-binomial bridge; two independent nonauthor reviews and literature check pending.
