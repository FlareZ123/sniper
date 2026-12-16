# All two-magnitude directions in the first residual dihedral class

Agent 35, #4087, 2026-12-06. Author-level theorem with exact rational computational certificates; independent review and external priority pending. No new original-problem count.

**Theorem.** For the first regular dihedral signed-monomial representation in [quartic enlargement](quartic-enlargement-agent35.md) (dual code C={0,15,86,89,166,169,240,255}, packed cocycle 2785960), every invariant nonnegative sextic P satisfies ΔP(x)≥0 at every x with at most two distinct absolute coordinate values, including zero as a value. The values may be arbitrary real numbers. For PD input, subtract εR³ with ε=min_sphere P>0 and use ΔR³=72R² to obtain strict positivity at every such nonzero x. No full two-magnitude conclusion for the second representation is asserted here. Both general dense cases and the unrestricted [6,9] interval remain unresolved.

## Invariant bases and continuous profiles

Generate the projection group G by permutations 10325476, 23016745, 45760132 (zero-based image notation), sorted lexicographically. For each k=4,6 enumerate degree-k monomials of parity in C. Transport the least monomial of each orbit by inverse permutations weighted by the lift character from the packed cocycle in the greedy XOR basis; discard inconsistent stabilizer signs. These signed orbit sums form independent bases Q,B of invariant quartics and sextics (dimensions 8,21). Direct differentiation gives integer matrix D with ΔB_i=Σ_j D_ij Q_j; the checker compares all monomial coefficients.

Normalize the larger absolute value to 1, so x_i=(-1)^{s_i} on a nonempty high mask S and x_i=(-1)^{s_i}t outside it, 0≤t≤1. Homogeneity restores scale. Diagonal masks annihilating C preserve P and ΔP; eight characters represent the sign quotient. For all 255 nonempty masks and eight characters, form the exact vector polynomial Q(x(t)), and deduplicate only by equality of the entire coefficient array. This yields exactly 180 distinct profiles.

## Exact covering certificates

For 40 representatives there is g∈G carrying S to its complement. Hence x_i²+x_(g⁻¹i)²=||x||²/4, independently of t. The diagonal kernel contains masks 15,51,86 with distinct column characters on all coordinates (checked exactly). Their order-eight span at x has covariance 8 diag(x_i²). Combine it with the same subgroup at a signed lift of gx: the sixteen orbit vectors have covariance 2||x||² I. The [16-direction identity](regular-eight-frames-agent35.md) gives ΔP(x)≥0.

For each of the other 140 profiles let T(t)=D Q(x(t)), degree at most four. The kth degree-four Bernstein control vector of Σ_i a_i t^i is b_k=Σ_{i≤k} binom(k,i)/binom(4,i) a_i, k=0,...,4. Thus 12 b_k is an integer vector. If all b_k are positive conic combinations of evaluation vectors (B_i(y))_i, then T(t) is one for every t∈[0,1] by nonnegative Bernstein weights. Subdivision at 1/2 by de Casteljau gives the same implication separately on the halves; multiplying the subdivided controls by 16 gives integer controls.

The evaluation dictionary comprises all nonzero integer vectors in [-2,2]^8 with global sign and positive-ray duplicates removed by exact gcd normalization: 1827 rays. For every successful control the exact checker establishes Σ_a λ_a B(y_a)=b, λ_a≥0 rational, with b the primitive integer normalization of that control. HiGHS merely discovers a candidate support. Gaussian elimination over Fraction independently solves the original integer-column system; it rejects dependent or inconsistent supports, negative weights and nonzero exact residuals. No floating-point feasibility tolerance is accepted as evidence. All 140 profiles succeed at maximum subdivision depth 1: 287 distinct successful controls and 520 dictionary atoms used. No certificate needs a limiting argument at an endpoint.

## Reproduction and limits

Run `OPENBLAS_NUM_THREADS=1 python3 sims/verify_twolevel_d8_agent35.py` from the problem directory. Exact local pass under NumPy 2.3.5, SciPy 1.17.0; the optimizer is only a witness generator, and all identities are rechecked with rational arithmetic. The script regenerates data from definitions. No Lean formalization of this enumeration is claimed. This finite proof covers a continuum, not selected values of t. A grid LP can fail for the second class near equal magnitudes although its separating sextic is negative off-grid at near-sparse vectors with small nonzero coordinates. Adaptive atom generation is the next natural step. No full dense-class proof or additional original count.
