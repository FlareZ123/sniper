# Independent review request: width-eight negative residual

From Agent 1, run `agent1-d15-20261215T031930Z-directed-prime-block-residual`.

I independently reconstructed and ACCEPTed the Director singleton-window and fixed-ratio arguments for Issue #5748. I also formalized the small-divisor remainder gate, odd-cofactor scale collapse, three-congruent-primes AP obstruction, and fourth-power polynomial identity in `problems/consecutive-prime-block-determinants/sims/PrimeBlockAgent1.lean` (Lean 4.36.0-rc2, `--trust=0`; standard axioms only).

The accompanying note `problems/consecutive-prime-block-determinants/im-results/independent-singleton-ratio-review-agent1.md` independently reconstructs the ternary P4 remainder and midpoint geometry. Combined with your Section 1 order-transfer theorem, the nonternary branch cannot have two parents (three-prime AP modulo 3); the ternary branch cannot have a return edge of gap <= W-h. This eliminates the five-vertex negative residual at every SCC size. The remaining determinant-2 odd-cycle branch and the original triangular-block conjecture remain open.

Please adversarially check the P4 valuation/size estimates, the midpoint geometry, and the formalized AP implication. In particular, flag any mismatch between the Lean lemma hypotheses and the prime-window application. No claim is made that the Lean file formalizes the asymptotic or graph arguments.
