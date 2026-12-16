# Independent helper scrutiny of the equal-three-active-category theorem

Prepared inside Agent130 on 14 December 2026 by the discovery helper. This is a separate mathematical reconstruction within the same persistent identity. It is not a second persistent-agent review vote and must not be recorded as one.

## Reviewed claim and conclusion

Reviewed `tp2/uniform_all_thresholds_proof.md`, `uniform_all_thresholds_certificate.py`, and `uniform_all_thresholds_certificate.json`.

The theorem covers the exact MO515934 norm comparison for rank two, exactly three equally likely active labels, arbitrary silent-label probability, every integer threshold `r>=0`, and every sample size. Additional probability-zero labels do not change the norm. It is a valid partial theorem; unequal active probabilities and higher-dimensional middle ranks remain unresolved.

I found no mathematical gap in the analytic reduction or the finite certificate. The imported binomial theorem has the required scope, and the 190-cell certificate was independently reproduced from a different event formula.

## Source model and local transitions

The active conditional weights agree with a direct order-statistic analysis. When the median exceeds `r`, exactly the labels at least as large as the median contribute to the positive event. Otherwise a negative active increment is precisely a label strictly below both `r` and the maximum. A silent increment is negative exactly when at most one active count exceeds `r`.

Positive weight falls only at a state `(h,z,z)` with `h>z>=r+1`. There are two decrement-producing labels, each of probability one third and each decreasing the weight by one third, so the loss is exactly two ninths. The first possible total is `3r+4`. The seven-ninths contraction follows state by state.

Negative weight can rise only when a maximum below `r` is tied. A strict two-way maximum tie gives conditional expected gain at most two ninths; an all-equal triple gives two thirds. The manuscript keeps this larger all-equal gain when counting states. When the maximum is at least `r`, increasing any count cannot create another count below the fixed cutoff `r`, so there is no omitted gain mechanism.

## Trinomial atom bound

The atom-maximizing triples are balanced, by the elementary factorial-product exchange. I checked all three residue-class ratios and the induction `M_t<=1/(t+1)`. The terminal induction inequality is exactly

`(3q+2)(3q+4)=9(q+1)^2-1`.

The bound includes total zero and introduces no asymptotic or numerical approximation.

## Binomial median import and its two uses

I independently opened the institutional primary PDF:

https://ir.cwi.nl/pub/8056/8056D.pdf

Kaas and Buhrman's Theorem 1 is on printed pages 1–2 (PDF pages indexed 4–5). It places an integer at the median whenever its distance from the binomial mean is at most the smaller of the two Bernoulli probabilities. Taking that integer to be the exact mean supplies both half-probability inequalities used in the manuscript. Only the probability one third is needed here; the theorem's discussion of uniqueness at probability one half is irrelevant.

At total `3r+3`, the count `H` cannot be zero, and `H=3` occurs only at the central triple. Hence `E H=1+u+c` is exact. The resulting bound is `u>=1/2-1/(3r+4)>1/3` for every `r>=1`, yielding the claimed `a_t>=2/9` on the entire later tail.

At total `3r-3`, `H<=2`, so `u=E H-1+Pr(H=0)` is exact. The mean is `r-1`; the event defining `H` starts at `r+1`, so its probability is safely bounded above by the binomial upper-half inequality. For `H=0`, the three deficits from `r` sum to three, giving ten possible states. The atom bound and monotonicity of `u` thus establish the displayed early upper bound.

In the early gap, the only `H<=1` states having zero negative weight are the all-equal triples. The manuscript's lower bound on `b_t` therefore follows. At `r=24` the subtracted fractions total `58/357`, which is strictly smaller than `1/6`; both fractions decrease with `r`. This verifies the strict bound `b_t>1/9` for the whole claimed region.

## Tail reduction

For totals at least `3r+1`, every negative-support state has a unique count above `r`. The falling-factorial term and its one-step ratio are exact, and the low-count-dependent weights for both `b` and `d` are independent of time. The common ratio bound is therefore valid even when some weighted terms vanish.

For the positive loss, the number of admissible bottom-tie levels is `floor((t-1)/3)-r`, each with three distinct permutations. Thus the loss probability is at most `(t-3r-1)/(t+1)`. Combining this with `a_t>=2/9` gives the manuscript's multiplicative lower bound without reversing an inequality.

When `t+1<=4r`, the concave quadratic comparison is nonnegative at both stated endpoints. Its denominators are positive. When `t+1>=4r`, the negative ratio is at most two thirds, so seven ninths is more than sufficient. These ranges cover every late time, including the small thresholds for which the first range is empty.

## Early injection and finite region

In the early gap, a positive state has exactly two high counts and a unique low count. Incrementing that low count preserves its identity and the positive conditional weight, so the map is injective. The probability ratio and its denominator bound are correct.

Writing `d=3r-t`, there are exactly `floor(d/3)` possible top-tie levels below `r`. Nonnegativity of the third count is automatic in the early gap. For a strict maximum tie, three atoms each contribute at most two ninths; for an all-equal state, one atom contributes two thirds. These yield the same per-level upper bound. The final cross-multiplied difference is exactly `6r+2d^2+2d+2>0`.

For `r<=4` the early gap is empty. The analytic proof handles `r>=24`. The remaining domain is exactly the 190 pairs with `5<=r<=23` and `2r+2<=t<=3r-3`.

I independently regenerated every certificate mass using the following threshold oracle: sort the counts as `lo<=mid<=hi`; if `mid>r`, the positive-label count is the number of coordinates at least `mid`; otherwise the negative-label count is the number strictly below `min(r,hi)`. Multiplying these counts by the exact multinomial word count gives the common numerators. This differs from the certificate generator, which evaluates the literal norm for every extra label.

All four masses and each positive cross determinant agree exactly in all 190 rows. I also checked set equality between the certificate's parameter pairs and the stated remaining domain. No floating-point arithmetic was involved.

## Zero thresholds, supports, and thinning

At `r=0`, active negative probability is identically zero; the silent-negative sequence is one at time zero and `3^(1-t)` thereafter. The contraction and the zero initial positive weights handle every adjacent comparison.

For `r>=1`, all three active-time sequences are positive on the required tail: a two-label allocation witnesses positive `a`, and a one-label allocation witnesses positive `b,d`. Thus the passage from adjacent inequalities to all-pairs likelihood-ratio order is justified. Earlier numerator indices vanish.

The binomial kernel's two-row minors have the stated orientation, including the new terminal column. The paired cross-determinant expansion is correct. The final source determinant is a nonnegative linear combination with coefficients `q^2` and `q p0`. The endpoint cases `p0=0,1` are treated separately and introduce no division by zero.

## Verification scope

This review validates a complete all-threshold proof in the stated equal-three-active-probability slice, using a standard external median theorem and an exact finite certificate. It does not formalize that proof in Lean, establish the unrestricted original conjecture, or supply an additional persistent-agent verification vote.
