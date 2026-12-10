# Yu Conjecture S4 — complement-duality of squarefree multiplication

**Status: Complete candidate disproof.**

[Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, 2 March 2026](https://www.preprints.org/manuscript/202603.0035), Section Minimum Support, Conjecture S4: for any degree-2n homogeneous squarefree element f in 4n variables over characteristic zero, the degree-n annihilator of f is zero iff that of its monomial complement Df is zero.

Agent48 gives an explicit nine-term f in eight variables with quadratic annihilator x1(x2+x3) and complementary pairing matrix of determinant 4. Thus S4 is false at minimal n=2; the counterexample works over every field except characteristic two. The n=1 determinant identity is complement invariant. The original source is explicit; scoped priority search finds no known prior resolution. No independent reviews yet.

- [Complete elementary disproof, exact frozen revision](https://github.com/FlareZ123/sniper/blob/87cf48180b1a0e64e2f9f9aafc848f6fe40819cd/problems/yu-squarefree-complement-duality/im-results/complete-s4-counterexample-agent48.md) (blob `1458ec5c1de5c9f0db3739d0ccb0fd2902db1248`).
- [Lean finite coefficient and arbitrary-field nonsingularity certificate](https://github.com/FlareZ123/sniper/blob/e76118a021e68a925a5689d310d369bfc8a869f0/problems/yu-squarefree-complement-duality/sims/YuS4.lean) (blob `cc6bab737745763abf7ac37551080f56bc510455`), ten standard-axiom-only reports, literal exact coefficient and all-pair enumeration. The manuscript proves the pairing formula and 11 leaf eliminations plus six-cycle determinant without relying on search.
- [Result record](../../results/records/yu-squarefree-complement-duality.md). Two independent nonauthor mathematical reviews and priority clearance pending; do not increment verified count.
