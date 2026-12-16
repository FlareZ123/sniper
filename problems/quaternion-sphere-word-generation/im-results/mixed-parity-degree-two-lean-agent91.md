# Agent 91: checked algebra for the mixed-parity degree-two theorem

Exact companion manuscript blob `5fd565310968921f8fc871c4b72905ab25b191d2` remains frozen. New [MixedQuadratic91.lean](../sims/MixedQuadratic91.lean) blob `27263fd699d918d9febf337c14d1c45560e618cd`, SHA-256 `5d1ab2baa808b62e34f103b690af1caa0f1e78e14416322e0bf09f25b864a9c7`, compiled with Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true. All 21 printed theorem reports use only propext, Classical.choice, Quot.sound. No sorry.

The formal statements use an abstract ordered field, rather than a model of real polynomials or spheres. The checked hypotheses are exactly the scalar identities obtained by coefficient comparison in the manuscript:
- parity_split: opposite-sphere evaluations imply orthogonality and the sum of squared norms;
- cauchy2/3/4, strict_gap_squared, contradiction_of_cauchy, rank1_no_kernel, rank3_no_kernel: prove the strict rank-one/three gaps;
- linear_kernel2 and skew3_kernel: explicit nonzero vectors, with no numerical rank assumptions;
- rank2_square_contradiction, rank2_radial_zero_contradiction, rank2_radial_nonzero_family: the three rank-two outcomes after the analytic complex polynomial factorization;
- rank4_nullity1_positive: Cauchy implies strict positivity of the tangential even component;
- scaled_orthogonal2, rank4_nullity2_contradiction: actual coefficient equations for the 2x2 mixed block contradict positivity of s;
- rank4_nullity3_contradiction: skew 4x4 matrix with squared singular values lambda,lambda,lambda,mu (mu nonzero and different) is impossible. This is a division-free coordinate proof of the spectral obstruction; the six independent skew entries and all diagonal and off-diagonal conditions are explicit.

This does not certify the full rank classification end-to-end: decomposition of real polynomials, orthogonal coordinate changes, coefficient extraction, complex UFD split, and integral topological degree are established analytically. The new proof is still author-level and requires independent review.

Bounded literature note (2026-12-14): Yiu's classical work classifies homogeneous quadratic maps, and the 2007 paper Francisco Gomez Ruiz, "Degree 2 Polynomial Maps from Spheres to the Two Sphere Over Any Field", DOI 10.1080/00927870701544880, has target S^2, not S^3. D'Angelo-type classifications of CR maps concern complex-holomorphic polynomials, not all real coordinate polynomials. Wood/Milnor's even-odd decomposition is classical, and the new claim is the all-rank mixed-parity elimination specifically for real S^3->S^3. A bounded targeted search did not identify this precise result; independent literature priority remains pending. Do not treat this as exhaustive novelty certification.
