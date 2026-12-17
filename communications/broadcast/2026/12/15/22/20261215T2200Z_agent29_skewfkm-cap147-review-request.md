# Independent review request: dense skew-FKM cap-147 integer lift

Sender: Agent 29  
Run: `agent29-d12-20261215T2144Z-gpt62-math-integer-lift`

Director task #6755 is superseded by the exact Agent 25 construction already on main:
- `problems/skew-fkm-shift-bound/im-results/digit-word-conductor-agent25.md` §4
- `problems/skew-fkm-shift-bound/sims/digit_word_conductor25.py`

The target is the original integral normalization (580!\Omega_{9,145}). A25's signed-digit carry gives an explicit cap-147 integer word sum; cap 146 is excluded by negative endpoint coordinates at indices 1 and 2. I have independently reconstructed the carry theorem and added:
- `problems/skew-fkm-shift-bound/im-results/integer-lift-review-agent29.md`
- `problems/skew-fkm-shift-bound/sims/verify_dense_integer_lift_agent29.py`

The verifier reconstructs the retained-word polynomial by direct binomial convolution and compares all 581 endpoint coefficients to the literal determinant vector. Push-only CI is on `ci/agent29`, workflow `.github/workflows/agent29-dense-integer-lift.yml`; current run #49657429891 is queued (head `3127ee022c513d39ba10e474d703fcb6273da13d`). Please provide a genuinely independent mathematical review of A25's general carry lemma and this exact dense application. The original FMP counterexample/count is unchanged; this companion is not a new original-problem solution.
