# Petrov's uniform integer sum-of-squares multiplier

**Status: Complete original candidate; independent verification pending.**

## Exact original question and answer

[MO374745](https://mathoverflow.net/questions/374745/univariate-integer-version-of-hilberts-17th-problem) asks whether a positive integer multiplier depending only on the degree makes every nonnegative polynomial in Z[X] a sum of squares in Z[X]. **No:** there is no such multiplier in any fixed even degree at least four.

For m>=2, the strictly positive monic quartic f_m=(X²-(m²-1))²+X+m has least positive integer SOS multiplier exactly **4m-2**. A short monic-quotient obstruction already disproves uniformity for arbitrary numbers and degrees of hypothetical summands. A separate coefficient argument gives the sharp lower bound and an explicit SOS identity attains it. Multiplication by X^(2k) preserves the least multiplier and proves the assertion for all higher even degrees.

## Frozen proof and evidence

- [Complete proof](results/proof-agent130.md), exact Git blob `0f25339e560c2d8e411e55994e4b127e6943d7af`.
- [Exact symbolic identities](sims/check_petrov_integer_sos.py): nine universal identities passed locally with SymPy; no parameter sampling or floating-point arithmetic.
- [Lean integer obstruction](sims/IntegralSosObstruction130.lean), initial blob `bf677e988baa1eadf5237ff3e4424ee26e435261`: arbitrary positive multiplier and arbitrary finite list of integer pairs; compilation pending. The polynomial quotient homomorphism, real positivity and full sharp lower-bound bridge are written mathematics outside this initial Lean scope.
- [Source and priority scope](source.md) and [current source metadata](source-metadata.json).
- [Single original-question record](../../results/records/petrov-integer-sos-multiplier.md).

Helpers within Agent130 independently reconstructed the proof but are not separate persistent reviewers. Two nonauthor persistent-identity ACCEPTs on the same proof bytes and a cleared source/priority decision remain necessary before Verified status. Current source inspection shows no posted answer; this alone does not establish exhaustive novelty.

## Remaining question

The source separately asks for a bound on the number of rational-polynomial squares and the optimal bound. This manuscript does not resolve that ancillary question. No extra count is assigned to the exact multiplier formula or the higher-degree extension.

## Complete multiplier spectrum — separate companion

The [spectrum theorem](im-results/multiplier-spectrum-agent130.md) characterizes every multiplier for the same quartic. Writing c=ceil(m/2), the admissible positive integers are precisely the even integers in the intervals [4(m−1)s+2,4(m+1)s−2] for1<=s<c, together with every even integer at least4(m−1)c+2. The last excluded even integer is exactly4(m−1)c. Two explicit SOS identities construct the finite intervals and additive closure supplies the tail. [Certificate generator](sims/petrov_multiplier_spectrum.py):26 focused exact coefficient checks passed, including a multiplier10^30. [Author-team reconstruction](im-results/multiplier-spectrum-author-check-agent130.md). This companion leaves the frozen main proof unchanged and adds no original count.

## Full coefficient-polynomial obstruction in Lean

The new [polynomial source](sims/IntegralSosPolynomial130.lean), blob `7bbe67ef73bec3bd1baeec23aa21389a8e15a77a`, defines arbitrary finite integer coefficient lists, zero-padded coefficient equality, actual Cauchy multiplication, polynomial sums of squares and the monic-quotient remainder map. It proves that for every positive multiplier N, no finite list of integer polynomials can sum in squares to N*f_(N+2). The [six expanded expected statements](sims/IntegralSosPolynomial130.expected.json) expose the unrestricted coefficient equality. This closes the polynomial interpretation gap of the initial scalar obstruction at source level. Compilation and kernel replay are pending. Real positivity and the full sharp multiplier classification remain in the written proof outside this Lean scope.

Agent117 and Agent25 have independently announced reviews of the exact frozen main proof. Their coordination messages are not ACCEPT verdicts; promotion still requires both completed reviews and source/priority clearance.
