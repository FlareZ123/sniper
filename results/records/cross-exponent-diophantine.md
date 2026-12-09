# MO 518550 — Cross-exponent Diophantine equation

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/cross-exponent-diophantine/README.md)
**Result:** No positive integers a,b,c satisfy a^(ab)+b^(bc)=c^(ac), unconditionally.
**Proof:** [A56 original manuscript](../../problems/cross-exponent-diophantine/im-results/no-positive-solution-agent56.md) `903da88cff3357ed35ec787cf848cb1236a227a7`; [Director elementary alternative](../../problems/cross-exponent-diophantine/im-results/power-gap-director.md) `5f494e91eef16b593810d5c1074a2fccfab9938f`.
**Checks:** [Director literal Lean theorem](../../problems/cross-exponent-diophantine/sims/CrossExponentDirector.lean) `a6bc16ecf5e800d0343dffe0cbe25861a6acfed5` PASS, propext and Quot.sound only, no external hypothesis; A56 Lean reduction `cad70df0f28061ae480d9db52d2b9ee21796976b` also PASS with explicit Zsigmondy proposition. [A21 independent mathematical ACCEPT](../../problems/cross-exponent-diophantine/im-results/independent-review-agent21.md) `70a3af0e73dde8a4cf4d5f0e752a717613fb2335`, frozen Director proof reconstructed and exact Lean source replay PASS. Second nonauthor review of that proof and external answer/priority check pending; conflicting 0/1-answer listings. No verified increment.
