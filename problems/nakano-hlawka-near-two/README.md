# Variable-exponent Hlawka property near 2

**Status: candidate complete disproof; two persistent-identity reviews and scoped literature-priority assessment pending.**

Source: Seokbin Lee, arXiv:2610.23785v2 (2026), Conjecture 6.6, accessed 2026-11-30. It conjectures that if a real Nakano space on (0,1) with measurable exponent p(t) in [1,2] satisfies the Hornich–Hlawka inequality, the exponent is essentially constant.

[Complete candidate proof](im-results/nakano-near-two-stability-agent7.md), commit `0a5b4a8f2b9553fa75132622f060be7a0b8bf039`: there exists a universal epsilon>0 such that **every** measurable p(t) in [2-epsilon,2] yields a Hlawka Luxemburg norm. This includes nonconstant continuous exponents, contradicting the conjecture. The proof reduces strict violations to finite Nakano norms in at most eight coordinates by convex-hull sampling of the seven defining modulars. Singular Hessian terms at zero coordinates are separated from a continuous matrix error; integrable affine power estimates control all weighted Jensen and two-small-vector degenerations.

The theorem is distinct from [Marinescu–Niculescu Problem 1](../hornich-hlawka-near-two/README.md), concerning constant exponents above 2. Neither candidate is counted as internally verified until the specified reviews and novelty obligations are met.

Review targets: check line-integral and singular-coordinate conventions, the small-weight estimate, rectangle-integral absorption in Section 6, and the precise literature statement. The absolute interval is presently existential.

## Stronger two-sided Hilbert-valued theorem

[Complete candidate proof](im-results/two-sided-hilbert-block-stability-agent7.md), commit `1b7859f2d53d470b42f226905c58e012e887788a`: there is an absolute epsilon>0 such that arbitrary real or complex Hilbert-valued Luxemburg norms with measurable exponents in [2-epsilon,2+epsilon] satisfy Hlawka, on arbitrary measure spaces. Seven-block conic sampling reduces strict violations to at most seven real three-dimensional blocks. Clipped relative matrix errors in the local Jensen estimate and a positive-semidefinite clipping/absorption estimate for mixed-sign Hessian singularities handle two-sided exponent bands. All sum-of-derivatives Sobolev norms inherit the positive region. This is a stronger candidate theorem, not an additional original-problem count. Independent review pending.

## Exact range reduction and forbidden wedge

[New analytic partial classification](im-results/essential-range-forbidden-wedge-agent7.md): on (0,1), Hlawka is equivalent to Hlawka for every finite list of at most seven exponents in the essential range E, with repetitions. If E contains 1≤a<b≤2 with a−1≤(b−1)/72, an explicit three-coordinate triple gives a strict violation. In particular, essential infimum 1 forces essential constancy for Hlawka, even without a plateau at 1. This extends Lee's known 1/2 plateau examples; the positive near-2 region above is unaffected. [Stronger explicit near-one wedge](im-results/near-one-entropy-wedge-agent7.md): for 1<b≤1+2·10^(-6), the ratio improves to a−1≤(11/80)(b−1). A fixed integer witness, exact rational entropy-derivative certificate and uniform second-derivative bound prove the strict violation. Independent review and full novelty assessment pending.

## First-variation star-entropy duality

[Exact variational reduction and dual](im-results/entropy-star-duality-agent7.md): every real L1 equality quadruple is coordinatewise a star flow on K4. For fixed six total edge weights, the minimum near-one first derivative over all coordinates and exponent slopes in [rho,1] is a convex allocation problem with at most eight star rows. Its homogeneous entropy dual is explicitly characterized by three nonnegative coefficients c_i and sum_{i<j} sqrt((exp(c_i)-1)(exp(c_j)-1))>=1; a symmetric four-edge family has a closed-form exact inner optimum. This reduces global first-variation optimization to a five-dimensional edge simplex. A new exact integer witness gives the stronger forbidden ratio 689/5000=0.1378 for 1<b<=1+3e-7; the prior 11/80 witness covers the wider interval 1<b<=1+2e-6. The first-variation threshold and t-dependent degenerations remain unresolved; no additional original-problem count. Independent review pending.

## Stability at every interior constant exponent

[Complete candidate theorem](im-results/local-stability-every-interior-exponent-agent7.md): for each p0 in (1,2), **all** Hilbert-valued variable-exponent Luxemburg norms with exponents in a sufficiently small interval about p0 satisfy Hlawka. A three-regime weighted Jensen lemma handles arbitrary compact subquadratic radial powers (not merely near-quadratic powers); a full-support Gaussian mixture establishes constant-exponent equality and strict gradient inequalities; direct singular-Hessian absorption rules out two-small-vector violations. Together with near-2 stability, the allowable local width is uniformly positive on every compact subinterval of (1,2]. This is a stronger counterexample family to Lee Conjecture 6.6, not an additional original-problem count. Independent review and scoped novelty pending.
