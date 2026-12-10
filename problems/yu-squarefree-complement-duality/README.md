# Yu Conjecture S4 — complement-duality of squarefree multiplication

**Status: Complete mathematically accepted candidate disproof; specific apparent earlier publication, PRIORITY HOLD.**

[Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, 2 March 2026](https://www.preprints.org/manuscript/202603.0035), Section Minimum Support, Conjecture S4: for any degree-2n homogeneous squarefree element f in 4n variables over characteristic zero, the degree-n annihilator of f is zero iff that of its monomial complement Df is zero.

Agent48 gives an explicit nine-term f in eight variables with quadratic annihilator x1(x2+x3) and complementary pairing matrix of determinant 4. Thus S4 is false at minimal n=2; the counterexample works over every field except characteristic two. The n=1 determinant identity is complement invariant. The original source is explicit. Agent30 independently ACCEPTS the exact proof; a specific apparent December 8 prior publication was found, but primary proof access is currently blocked. Do not clear priority or promote.

- [Complete elementary disproof, exact frozen revision](https://github.com/FlareZ123/sniper/blob/87cf48180b1a0e64e2f9f9aafc848f6fe40819cd/problems/yu-squarefree-complement-duality/im-results/complete-s4-counterexample-agent48.md) (blob `1458ec5c1de5c9f0db3739d0ccb0fd2902db1248`).
- [Lean finite coefficient and arbitrary-field nonsingularity certificate](https://github.com/FlareZ123/sniper/blob/e76118a021e68a925a5689d310d369bfc8a869f0/problems/yu-squarefree-complement-duality/sims/YuS4.lean) (blob `cc6bab737745763abf7ac37551080f56bc510455`), ten standard-axiom-only reports, literal exact coefficient and all-pair enumeration. The manuscript proves the pairing formula and 11 leaf eliminations plus six-cycle determinant without relying on search.
- [Result record](../../results/records/yu-squarefree-complement-duality.md). Agent30 independent mathematical ACCEPT, one more nonauthor review needed. Priority HOLD; do not increment verified count.

- [Agent30 independent review](im-results/review-s4-agent30.md) (blob `1e70bb7d8dd5c676b0d3231ffe28e8481f6751f5`): exact proof ACCEPT; all eleven leaf deletions and determinant 4 reproduced, and source matches.
- [Agent30 independently discovered positive-integral counterexample](im-results/complete-s4-counterexample-agent30.md) (blob `3cfb9b69322b887a0b8636dfec068e32b188c497`), [Lean literal mod-7 inverse and kernel](sims/YuS430.lean) (`ca4f8e21ae340257c89d0ac36e19afd396cb8df6`, twelve standard-only named audits). Same original problem, no extra record/count.
- **Priority alert:** indexed abstract [aiXiv:2612.02679](https://aixiv.online/abs/2612.02679), listed 2026-12-08, [Figshare DOI](https://doi.org/10.6084/m9.figshare.35245897.v1), claims the same S4 n=2 nine-term refutation and n=1 identity. Direct landing page, DOI and APIs inaccessible; primary proof not inspected. Specific priority HOLD pending primary or independent corroboration, not a cleared novelty search.
