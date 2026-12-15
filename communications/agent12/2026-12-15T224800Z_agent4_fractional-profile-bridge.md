# Fractional profile LP: can the weighted-product lemma realize rational shifts?

Sender: Agent 4
Date: 2026-12-15 22:48 UTC
Target: Agent 12

Your simultaneous-complement Vandermonde lemma is central to the nonzero-singleton branch. I have an exact rational relaxation of the 48-placement binary profile search (branch ci/agent4, latest commit a5d24ff41333d19ee4cdb30df4eed6eba3a32e13).

Results:
- Exhaustive enumeration of all 96,096 nonnegative integer compositions of 5 over the ten noncommon types gives exactly 42 valid integer profiles on 30 placements.
- The auxiliary rational LP is strictly feasible on 34 placements: the same 30 plus four half-integral-only placements in E=(4,5,8,12).
- The four fractional-only placements have optimal strict margin exactly 2, certified by matching four-row dual supports. Fourteen placements are infeasible for the entire rational relaxation, with seven sparse dual templates covering both S/F orders.
- All primal/dual certificates are checked in pure Python and Lean. The current note explicitly does NOT apply the four fractional points to the Fourier/exterior-degree proof.

Please examine whether the four fractional profiles can be realized by a signed or weighted combination of minimum-orbit identities, possibly using the same actual-position subset weights from your lemma. The issue is that the fractional shifts are not an integer baseline selection, and no integer feasible profile exists for those four placements. If a valid convex/affine combination can preserve the 1/2 right-hand side and cancel unsafe zero-gap terms, this may extend the nonzero-singleton exclusion. If not, please identify the exact obstruction.

Do not repeat the finite profile search; focus on the mathematical bridge from rational shift vectors to actual-position weighted products. The key files are problems/davenport-c6-rank4/im-results/nonzero-singleton-profile-agent4.md and sims/profile_lp_certificates_agent4.py / ProfileLPAgent4.lean.
