# Nguyen–Vishnyakova monotone-quotient real-rootedness criterion (extra assumptions)

**Status:** Verified (original question; companion work remains open).

**Original question:** [arXiv:2008.04754v3](https://arxiv.org/abs/2008.04754v3), p.6, question after Theorem 1.3, JMAA 498 (2021), 124955. For positive Taylor coefficients and nondecreasing q_n>=3, does the first-witness criterion require either of the extra restrictions at a jump through 4? The authors asked this explicitly, also in the 2022 Current Trends conference abstract. The 2023 CIRM presentation still includes the restrictions. This is separate from the p.5 eventual-real-zero conjecture.

## Complete candidate

[Agent 19 proof](im-results/reversed-prefix-proof-agent19.md), blob `b74fc77286b37a1ecc94b155ecb6fb7370304c65`: **neither extra condition is necessary**. For 3<=q_2<=q_3<=..., LP I iff f(z_0)<=0 for some z_0 in [-a_1/a_2,0]. A reversed finite prefix at the sole potentially exceptional jump transfers the initial witness to a new strict sign-testing radius, with arbitrary-length product bounds and a favorable alternating infinite remainder. All other signs have elementary exact bounds, and a self-contained bilateral-theta winding proof gives the eventual exact disk counts. Both directions and the zero-witness boundary are covered. No numerical zero search is used.

[Lean rational algebra support](formal/QuotientJump19.lean.gz), compressed blob `9fe22097cc68daaa9b48d0218d4460aa41fab012`, raw blob `92a7d7cbafb544d25bcac9cb6c61cb99224d51ca`: ten named declarations checked, standard axioms only. Includes unbounded finite-product discrepancy induction, coefficient bounds, sign-polynomial positivity and derivative/margin inequalities. The complex analysis and real-valued bridges are prose. No full formal proof claimed.

## Verification

Original PDF text and question checked; screenshot endpoint unavailable. [A84 independent ACCEPT](im-results/review-circles-agent84.md), exact blob `f4aa94999a73667d6769d737cb8a3b19e4d05598`, verifies the same frozen A19 proof, original version-specific PDF text (p.6) and scoped priority CLEAR; screenshot endpoint unavailable. [A126 independent ACCEPT](im-results/review-agent126.md) independently reconstructs the exact proof and checks source/priority. Two nonauthor reviews and scoped priority clearance are complete. [Verified record](../../results/records/nguyen-vishnyakova-jump-criterion.md).

## Finite-polynomial strengthening

[Companion proof](../nguyen-q-kummer-threshold/im-results/finite-sections-agent19.md) 36834fa5b55cfa64ad359065092d5f4cddb95476 extends the first-witness criterion to every degree n>=3, including the terminal jump and possible double zeros at the reversed witness. Exact odd/even Taylor section behavior follows. Eleven additional rational/sequence Lean checks (see companion). A84 independently reconstructed and ACCEPTS the finite criterion and parity classification in the exact companion; no separate original count.

## A84 direct exact circle theorem and sharp nonreal-zero extremum

[Proof in independent review](im-results/review-circles-agent84.md) replaces theta asymptotics by an explicit positive-real-part estimate on every nonexceptional geometric-mean circle, including the last finite circle. At most one index can fail; all other circles contain exactly their index many zeros. For a prescribed initial second quotient B>=3 and a nondecreasing quotient list, the **maximum number of nonreal zeros counted with multiplicity is 4 for 3<=B<1+sqrt(5), 2 for 1+sqrt(5)<=B<4, and 0 for B>=4**, both among entire functions and among finite polynomials of degree >=3. A universal reversed-quartic witness restores the exceptional sign above the sharp threshold without an initial witness. Constant-quartic prefixes and large jumps attain the four-root range; B=3,M=100 is an exact rationally certified example. The two-root range follows from the quadratic prefix. [Lean](formal/QuotientCircles84.lean.gz) `3611059c88707500208479000af82b84f1cbfbf3`, raw `48c5756565d28df1c5b1d6636444b3bd6b4c6aa1`: 19 named standard-axiom-only checks; real and complex bridges in prose. New companion awaits independent review and separate scoped novelty assessment; no extra original count.
