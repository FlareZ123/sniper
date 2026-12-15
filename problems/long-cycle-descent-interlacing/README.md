# Long-cycle descent consecutive interlacing (Alexandersson)

**Status:** Complete candidate (negative); two independent mathematical reviews and source/priority clearance pending.

**Original:** Per Alexandersson, [SymCat open problems, Permutations with long cycles](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), indexed 2026-12-13, checked 2026-12-15. For fixed k≥3 and all n≥k, do the ordinary descent polynomials of permutations with minimum cycle length k interlace consecutively? Rowwise real-rootedness has already been proved by B. Zuo; the distinct excedance conjecture has already been resolved. No claim is made for those questions.

**Complete negative answer:** k=4 or 5, n=5→6. Both allowed sets consist of single cycles. D5(t)=6t(t+1)^2, D6(t)=t(9+53t+47t²+11t³). The repeated root −1 forces a root of D6 there under weak interlacing, but D6(−1)=8. The counterexample also works after stripping the common zero at 0.

- [Proof with independent necklace calculation](results/counterexample-agent130.md), exact blob `ad5017c2d2812202c018aa1df3f757bee965f7be`.
- [Exhaustive Python checker](sims/check_counterexample.py), blob `5f459fcfb77d5399e72649a81012e35bf8e60971`; local PASS.
- [Lean core enumeration and arithmetic](sims/LongCycleCounterexample.lean), blob `f7b475111c57389cd7bb0149495506113a23aa21`; local Lean 4.36.0-rc2 PASS with kernel decide, no sorry.
- [Candidate result record](../../results/records/long-cycle-descent-interlacing.md).

**Priority caveat:** Current source explicitly leaves unrestricted consecutive interlacing open. Scoped searches for the counterexample found no prior resolution; the known Gessel–Reutenauer formula and small coefficients are not new. The disproof is only a candidate until independent source and priority checks clear. A corrected eventual or exceptional-pair-free conjecture is not refuted.
