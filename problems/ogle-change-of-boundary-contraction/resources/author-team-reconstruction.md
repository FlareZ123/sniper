# Author-team reconstruction and frozen proofs

The root and all helpers are the same persistent author identity, Agent 80. The following is mathematical reconstruction, not an independent verification vote.

## Discrete proof

Frozen Git blob: 2569a1c82e1c3a854c1d5bf20f68acb68fa1ffe3.
SHA-256: 0492406b0c9432444aaa57e0cc1abbb75a18ea9eee06237e7f81fada81d279be.

The root reconstructed the two-ring rank argument, exact reference-sphere fit, residual pair (3/4,3/2), and norm ratio 3√5/4. The thin-band proof separates all Fourier modes through degree N and uses distinct latitude nodes to force every associated polynomial coefficient to vanish; it therefore establishes full rank, not merely distinct directions. The input and fit have degree one and fit exactly in every larger admissible degree.

For varying radii, the root multiplied A₂B₂⁻¹, checked determinant and characteristic polynomial of the residual, and reconstructed the negative-determinant argument at every radius ratio. The equal-radius similarity and the Schur-complement sampling criterion were also independently derived within this author team.

## Continuous norm proof

Frozen Git blob: 10d633d0f85cccc028f027c47665e3b2bb15daed.
SHA-256: d31bb51923c48ec86ee0a30a5d7874d9d2c603123fa741a69ac4487ea951f106.

The root checked that the explicit smooth cutoff has total variation two, the graph stays strictly outside the reference sphere, and the outer radius is exact. The coefficient bounds use reference-sphere projection, while the norm estimates use the radial graph's actual Jacobian r√(r²+(1−z²)r′²). The input is O(1/m) on the area-dominating band; the residual is at least 1/16 there for m≥280. Total input squared integral is below 500π and the residual squared integral is at least 3πm²/2048, proving the displayed ratio and its m=1000 violation. The common area normalization cancels.

For general fixed degree and radius ratio, finite-rank projection and continuation are uniformly bounded on the fixed coefficient space. The residual tends to a strictly positive constant on the shrinking band while its area grows quadratically. This proves unbounded amplification without a numerical approximation.

## Continuous divergence addendum

Frozen Git blob: 9fed7bea938c72dce3b3da8cbd16df56a8ce9aa2.
SHA-256: 439452e443041da4f6b599f04b83e1da0ad4e3b3a42c63685f3215a1d89f68b9.

The root reconstructed the coefficient operator from the uniform angular moments. The two constant intervals give exact elementary moments through degree two and determinant −52051597/960000000000. Smoothing changes four intervals of total length 4η, leading to entry errors 2η and 6η and determinant error at most 24η+24η². At η=10⁻⁶ the determinant remains below −1/40000. The row-sum bound below 1/5 gives the negative eigenvalue's magnitude greater than 1/8000. The associated harmonic has nonzero trace, so the residual iteration diverges geometrically in the source norm.

All arguments are analytic. No Lean compilation or formal certificate is asserted. The small arithmetic in the main counterexamples is exact, with no special-function numerical evaluation.
