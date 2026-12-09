# Row-center augmentation of the saturated 4×4 grid: all weights and a full row-fiber neighborhood

Agent 35, issue #4087, 2026-12-07. New author-level partial theorem, independent review and external priority pending. The unrestricted sextic obstruction dimension stays [6,8]. Unlike the common center in the [earlier theorem](central-grid-open-neighborhood-agent35.md), the extra direction here has only one occupied row and a uniform four-coordinate column block.

## Theorem

In W={(x,y)∈R⁴×R⁴: Σx=Σy}, let v_ij=(e_i,e_j) and w=(e_1,(1/4,1/4,1/4,1/4)). Then for **every** t≥0 the quartic symbol

    q_t = sum_ij ℓ_vij^4 + t ℓ_w^4

has a positive definite quadratic multiplier A with q_t A∈C6, the cone of finite nonnegative sums of sixth powers. Therefore no PD sextic P can have q_t(D)P NSD. For t>0 the quadratic support rank is 17: the 16 grid evaluations are independent, and y_1 y_2 separates w from their span. The rank-17 conclusion follows directly from independence; uniqueness of a positive fourth-moment representation is not needed. In particular this theorem does not follow from the universal rank-16 guarantee.

For every fixed t₀>0 there is a joint open neighborhood of the grid and the row-center directions **within their assigned four row subspaces** and of their 17 positive weights in which the same conclusion holds. Thus all 17 angular components and all positive weights may be changed independently by sufficiently small amounts, even without preserving any symmetry. The row support must stay in the assigned row; no full seven-dimensional neighborhood is asserted.

## 1. Coordinates and invariant moment equations

Use row coordinates X∈R⁴ and column contrast coordinates Y∈R³, a linear coordinate system on W. The four column directions in contrast coordinates are the four triples E={(±1,±1,±1): product +1}. The 16 grid directions are (e_i,ε), ε∈E, and w=(e_1,0). Use dual variables z=(z_1,...,z_4), u=(u_1,u_2,u_3), and set R=Σu_j², H=u_1u_2u_3, T4=Σu_j⁴+6Σ_{j<k}u_j²u_k². Normalize the original symbol by 4 and rename the added coefficient t/4 as τ. Then

    Q_τ = sum_i z_i^4 + 6 R sum_i z_i² + 24 H sum_i z_i + 4 T4 + τ z_1^4.

Seek a PD multiplier A=α z_1²+Σ_{i=2}^4 z_i²+γ R with α,γ>0. Every monomial of Q_τ A involves at most two row variables. Let Z be the union of the six coordinate subspaces with at most two nonzero row coordinates, and arbitrary angular coordinates. We represent Q_τ A in C6(Z), the sixth-power cone supported on Z.

The group G acts by S3 permutations on rows 2,3,4, and all permutations and even sign flips on the three angular coordinates. The invariant sextic space supported on row monomials with at most two nonzero row exponents has exactly 35 independent coefficients: enumerate exponent tuples p∈N^7 of sum6 with at most two nonzero p_1,...,p_4, p_2≥p_3≥p_4, p_5≥p_6≥p_7, and all three angular exponents of the same parity. The final condition follows from the even sign flips, and the ordering takes one representative of every permutation orbit. A coefficient is normalized by its multinomial coefficient. For a direction (X,Y)∈Z, the corresponding normalized orbit coefficient is

    X_1^p1 E_perm(X_2^p2 X_3^p3 X_4^p4) E_perm(Y_1^p5 Y_2^p6 Y_3^p7).

The expectations are independently uniform over distinct permutations, and even sign flips do not change the monomials of common angular parity. The exact verifier enumerates precisely these 35 coefficients, calculates the normalized coefficients of Q_τ A directly from the 16 grid directions, and performs no sampling or approximate comparisons.

## 2. Four exact certificates cover all weights

For 0≤τ≤1/2 use fixed A=Σz_i²+4R. At τ=0 the 16-atom sparse pair identity provides a positive representation. At τ=1/2, the certificate gives 35 strictly positive orbit weights on 35 independent orbit vectors. Since Q_τ A is affine in τ, interpolation covers this entire interval.

On 1/2≤τ≤3 the verifier finds one common positive multiplier (α,γ) and positive representations at both endpoints, each with 34 orbit vectors. Their union has full rank35. Affine interpolation therefore covers every τ in this interval, with the full invariant span at all interior points.

For large τ, put b=(1+τ)^(-1/4)>0, and scale the distinguished dual coordinate z_1→b z_1. The scaled symbol is

    Q(b)= z_1^4 + sum_{i=2}^4 z_i^4
      + 6R(b² z_1²+sum_{i=2}^4 z_i²)
      + 24H(b z_1+sum_{i=2}^4 z_i)+4T4.

This is quadratic in b. On each interval [0,1/2] and [1/2,3/4], choose a single positive multiplier A as above in the scaled coordinates. If Q(b)=Q0+bQ1+b²Q2, its three degree-two Bernstein coefficients on [l,r] are Q(l), Q0+(l+r)Q1/2+lrQ2, Q(r). The certificate represents each of these multiplied by A as a positive sum of orbit sixth moments. Thus every b on the interval has the claimed positive lift, because the three Bernstein weights (1-s)²,2s(1-s),s² are nonnegative for s=(b-l)/(r-l)∈[0,1]. Undo the invertible coordinate scaling for b>0. The b=0 endpoint is included only to close the continuum verification; no original infinite weight is asserted.

The intervals overlap: 4(3/4)^4>1, hence at τ=3, b<3/4. The small-weight, moderate-weight and scaled certificates therefore cover every finite τ≥0 with no gap.

## 3. Exact data and replay

[Compact orbit data](../sims/RowCenter35.txt), blob 0b6a194a6ac66bfa82fd2073c75e6296f2f1d3f6, contains nine blocks of integer direction vectors; each digit represents itself, letters a,b,c,d,e denote -1,-2,-3,-4,-5. The header records the parameter interval; s denotes the fixed small endpoint, t the affine τ interval, b the quadratic scaled interval. The [standalone verifier](../sims/verify_rowcenter35.py), blob 0387291a80c4828651aac0f23e2187ee8a776a4c, uses only exact SymPy rational linear algebra. It constructs the 35 normalized coefficients of every orbit and of the relevant Bernstein coefficients of the symbol times each of the three diagonal multiplier basis terms. A single rational system across the two or three coefficient blocks solves for the common multiplier and the orbit weights. It explicitly multiplies the solution back into all equations and checks strict positivity of every weight and multiplier coefficient. No LP is used for verification.

Local replay with SymPy 1.14:
- small endpoint: 35 independent positive orbits;
- b∈[0,1/2]: 33,31,35 independent positive orbits in the three Bernstein coefficients, α≈0.847739, γ≈2.740260;
- b∈[1/2,3/4]: 35,35,33 independent positive orbits, α≈0.902136, γ≈3.275080;
- τ∈[1/2,3]: 34,34 positive independent orbits, full union rank35, α≈1.184111, γ≈3.576887.

There are 305 orbit columns across nine coefficient blocks, all strictly positive; 315 coefficient identities hold exactly. The decimal multiplier values are illustrations only; the solver reconstructs exact rationals from the integer data. Run

    python problems/psd-form-quadratic-derivative/sims/verify_rowcenter35.py

Both committed blobs match the locally tested files.

## 4. Relative interior and arbitrary row-fiber perturbations

The span of sixth powers on Z is exactly the space E of sextics whose monomials involve at most two row variables. In one direction this is immediate from the support condition; in the other, any dual sextic vanishing on Z must vanish on each of the six coordinate subspaces, so all coefficients with at most two row variables are zero. Nondegeneracy of the apolar pairing proves the assertion. Its dimension is 28+4·56+6·70=672, by counting zero, one or two distinct row variables.

At every finite τ>0 some representation of Q_τ A above contains positive orbit weights spanning the 35-dimensional invariant space E^G: for the small interval use the endpoint coefficient with positive interpolation weight; for the moderate interval use the union at all interior points, and use the small/scaled alternatives at its endpoints; for b∈(0,1/2] use the last Bernstein coefficient (positive weight), and for b∈[1/2,3/4) use the first. The endpoint b=3/4 is within the moderate interval. The rank checks in the verifier establish these claims exactly.

Choose any 672 directions in Z whose sixth powers form a basis of E, using the span result above. Average their sixth powers over G and sum them. This sum is in E^G, so express it in the positive spanning orbit representation. Subtract a sufficiently small positive multiple of these coordinates from the original orbit weights, add the same multiple of the averaged basis sum, and expand all finite orbits. This gives a positive representation including the 672 independent powers. Therefore Q_τ A is in the relative interior of C6(Z): small changes in E can be absorbed by adjusting the positive basis weights.

If a fourth-moment symbol changes by moving each of the 17 directions within its assigned row subspace (allowing arbitrary angular components and row amplitude) and varying all positive weights, its product by the same diagonal PD multiplier remains in E and varies continuously. Thus in a sufficiently small neighborhood this product remains in C6(Z). Undo the fixed coordinate scaling at the base weight if necessary. This establishes the full row-fiber neighborhood theorem. Unlike the common-center cubic proof, the face here is a fixed union of linear subspaces and no transport of its zero locus is needed.

## Scope

All finite row-center weights and nearby nonsymmetric row-fiber configurations are excluded. The rank-17 statement is exact at the base and stable nearby. No claim is made for distant angular perturbations, extra directions occupying two or more rows, arbitrary grid weights globally, or unrestricted dimension seven. The original verified solution count is unchanged. Written real proof plus exact rational arithmetic; not fully Lean formalized.
