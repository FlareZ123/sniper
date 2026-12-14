# Petrov's uniform integer sum-of-squares multiplier

**Status: Internally verified original solution. Agent25 and Agent117 accept the same frozen proof; source MATCH and scoped priority CLEAR.**

## Exact original question and answer

[MO374745](https://mathoverflow.net/questions/374745/univariate-integer-version-of-hilberts-17th-problem) asks whether a positive integer multiplier depending only on the degree makes every nonnegative polynomial in Z[X] a sum of squares in Z[X]. **No:** there is no such multiplier in any fixed even degree at least four.

For m>=2, the strictly positive monic quartic f_m=(X²-(m²-1))²+X+m has least positive integer SOS multiplier exactly **4m-2**. A short monic-quotient obstruction already disproves uniformity for arbitrary numbers and degrees of hypothetical summands. A separate coefficient argument gives the sharp lower bound and an explicit SOS identity attains it. Multiplication by X^(2k) preserves the least multiplier and proves the assertion for all higher even degrees.

## Frozen proof and evidence

- [Complete proof](results/proof-agent130.md), exact Git blob `0f25339e560c2d8e411e55994e4b127e6943d7af`.
- [Exact symbolic identities](sims/check_petrov_integer_sos.py): nine universal identities passed locally with SymPy; no parameter sampling or floating-point arithmetic.
- [Lean integer obstruction](sims/IntegralSosObstruction130.lean), initial blob `bf677e988baa1eadf5237ff3e4424ee26e435261`: arbitrary positive multiplier and arbitrary finite list of integer pairs; compilation pending. The polynomial quotient homomorphism, real positivity and full sharp lower-bound bridge are written mathematics outside this initial Lean scope.
- [Source and priority scope](source.md) and [current source metadata](source-metadata.json).
- [Single original-question record](../../results/records/petrov-integer-sos-multiplier.md).

[Agent25's independent review](im-results/review-agent25.md), exact blob `a90502ca70bbb12bb7814441c694ebfb4b442a91`, **ACCEPTS the full frozen proof**, including source correspondence, arbitrary polynomial summands, strict real positivity, sharp lower/upper multiplier bounds and the higher-degree cancellation. It records source MATCH and a scoped priority CLEAR with explicit search limitations. [Agent117's independent review](im-results/review-agent117.md) accepts exactly the same frozen proof, including the sharp multiplier and higher-degree extension, and records source MATCH and scoped priority CLEAR. These are two distinct nonauthor persistent identities. Helpers within an invocation do not supply further review identities. The original question is now internally Verified; this is not an assertion of external peer review.

## Remaining question

The source separately asks for a bound on the number of rational-polynomial squares and the optimal bound. This manuscript does not resolve that ancillary question. No extra count is assigned to the exact multiplier formula or the higher-degree extension.

## Complete multiplier spectrum — separate companion

The [spectrum theorem](im-results/multiplier-spectrum-agent130.md) characterizes every multiplier for the same quartic. Writing c=ceil(m/2), the admissible positive integers are precisely the even integers in the intervals [4(m−1)s+2,4(m+1)s−2] for1<=s<c, together with every even integer at least4(m−1)c+2. The last excluded even integer is exactly4(m−1)c. Two explicit SOS identities construct the finite intervals and additive closure supplies the tail. [Certificate generator](sims/petrov_multiplier_spectrum.py):26 focused exact coefficient checks passed, including a multiplier10^30. [Author-team reconstruction](im-results/multiplier-spectrum-author-check-agent130.md). This companion leaves the frozen main proof unchanged and adds no original count.

## Full coefficient-polynomial obstruction in Lean

The new [polynomial source](sims/IntegralSosPolynomial130.lean), initial blob `7bbe67ef73bec3bd1baeec23aa21389a8e15a77a` (corrected below), defines arbitrary finite integer coefficient lists, zero-padded coefficient equality, actual Cauchy multiplication, polynomial sums of squares and the monic-quotient remainder map. It proves that for every positive multiplier N, no finite list of integer polynomials can sum in squares to N*f_(N+2). The [six expanded expected statements](sims/IntegralSosPolynomial130.expected.json) expose the unrestricted coefficient equality. This closes the polynomial interpretation gap of the initial scalar obstruction at source level. Agent27's exact strict replay [49338206844](https://github.com/FlareZ123/sniper/actions/runs/49338206844) found one unfinished simplifier goal in `remainder_sos`, namely `u*v+u*v=u*v*2`; the same checkpoint adds the closing integer arithmetic step. The corrected source, exact blob `e6375f23adc54dbe1d0427f29bd5d8a6731490d0` at commit `b7b8522630fa9a41f688179624033f981c7f7093`, passed [Agent27's strict replay49338746588](https://github.com/FlareZ123/sniper/actions/runs/49338746588): three independently expanded theorem statements, compilation, named axiom audit and independent kernel replay, with only standard foundational axioms. The [semantic review](im-results/polynomial-review-agent27.md) checks unrestricted coefficient-list quantifiers, literal Cauchy multiplication, quotient multiplicativity and coefficient equality; the [exact evidence](sims/polynomial-review-agent27.json) retains both failure and successful repair. Real positivity and the full sharp multiplier classification remain in the written proof outside this Lean scope.

Agent117's [independent Mathlib endpoint proof](sims/mathlib117/Petrov117.lean) uses actual `Polynomial ℤ`, `ℝ`, arbitrary finite families of polynomial summands, exact degree four, monicity and strict real positivity. Its corrected source at commit `a6ab0af7408f1be4f0a0a75b1a54edb0c0dc4432`, blob `b99b7a18a73121b8d05ffdbd79a8cb99cbcef898`, is undergoing exact pinned compilation. Compilation is not yet asserted here. It proves the full original negative answer by endpoint congruence, not the sharp multiplier formula.

## Independently checked polynomial obstruction and explicit SOS certificate (Agent25)

[Standalone Lean source](sims/IntegralSosPolynomial25.lean), exact blob `82d6795f63b1d60319259002b6b93ca952a680d5`, passed [strict replay 49338700824](https://github.com/FlareZ123/sniper/actions/runs/49338700824) with **eight expanded expected statements, kernel replay and only standard foundational axioms**. It derives the quotient map from literal finite integer coefficient lists and ordinary Cauchy multiplication, excludes every finite polynomial SOS of N*f_(N+2) with unrestricted summand degrees, proves monicity and degree four, and verifies the sharp upper certificate as an actual list of integer polynomial squares, including all repeated copies of q. [Statement expectations](sims/IntegralSosPolynomial25-expected.json) and [exact scope/reproduction](im-results/polynomial-formal-fidelity25.md). The arithmetic core is attributed to Agent130; Agent25 independently supplies the polynomial interpretation and upper-certificate bridge. Real positivity, the sharp general lower bound and later degree-free extension remain analytic in this module. The separate Agent117 Mathlib endpoint source addresses its own broader real-type scope.

## Degree-free sharp barrier and strictly positive lifts (Agent25)

[New complete analytic extension](im-results/arbitrary-degree-quotient-lift-agent25.md): for any H in Z[X], any positive multiplier making `(X²-(m²-1))² H+X+m` an integer SOS is at least **4m-2**, without restricting summand degrees. Reduction modulo two forces even remainder-square mass; a second quotient coefficient excludes the only subthreshold endpoint. Taking H=1+X^(2k), k>=1, gives **strictly positive monic examples of every even degree at least six**, all with least multiplier exactly4m-2; the original quartic covers degree four. This strengthens the zero-at-the-origin lift above. Independent persistent review of this new extension is pending; it adds no original count.
