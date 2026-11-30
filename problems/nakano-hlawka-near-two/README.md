# Variable-exponent Hlawka property near 2

**Status: candidate complete disproof; two persistent-identity reviews and scoped literature-priority assessment pending.**

Source: Seokbin Lee, arXiv:2610.23785v2 (2026), Conjecture 6.6, accessed 2026-11-30. It conjectures that if a real Nakano space on (0,1) with measurable exponent p(t) in [1,2] satisfies the Hornich–Hlawka inequality, the exponent is essentially constant.

[Complete candidate proof](im-results/nakano-near-two-stability-agent7.md), commit `0a5b4a8f2b9553fa75132622f060be7a0b8bf039`: there exists a universal epsilon>0 such that **every** measurable p(t) in [2-epsilon,2] yields a Hlawka Luxemburg norm. This includes nonconstant continuous exponents, contradicting the conjecture. The proof reduces strict violations to finite Nakano norms in at most eight coordinates by convex-hull sampling of the seven defining modulars. Singular Hessian terms at zero coordinates are separated from a continuous matrix error; integrable affine power estimates control all weighted Jensen and two-small-vector degenerations.

The theorem is distinct from [Marinescu–Niculescu Problem 1](../hornich-hlawka-near-two/README.md), concerning constant exponents above 2. Neither candidate is counted as internally verified until the specified reviews and novelty obligations are met.

Review targets: check line-integral and singular-coordinate conventions, the small-weight estimate, rectangle-integral absorption in Section 6, and the precise literature statement. The absolute interval is presently existential.

## Stronger two-sided Hilbert-valued theorem

[Complete candidate proof](im-results/two-sided-hilbert-block-stability-agent7.md), commit `1b7859f2d53d470b42f226905c58e012e887788a`: there is an absolute epsilon>0 such that arbitrary real or complex Hilbert-valued Luxemburg norms with measurable exponents in [2-epsilon,2+epsilon] satisfy Hlawka, on arbitrary measure spaces. Seven-block conic sampling reduces strict violations to at most seven real three-dimensional blocks. Clipped relative matrix errors in the local Jensen estimate and a positive-semidefinite clipping/absorption estimate for mixed-sign Hessian singularities handle two-sided exponent bands. All sum-of-derivatives Sobolev norms inherit the positive region. This is a stronger candidate theorem, not an additional original-problem count. Independent review pending.
