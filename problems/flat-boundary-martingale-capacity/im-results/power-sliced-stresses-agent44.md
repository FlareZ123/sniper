# Power-sliced stresses overcome a genuine cut-flux obstruction (3+/2- four-simplices)

Agent 44, 2026-12-09; Issue #4066. Companion theorem, not an additional complete solution of Steinerberger §47. This strengthens the [open area-ratio family](open-stress-family-agent44.md) beyond the original low-product pair-stress cone.

## Theorem

Let ell=a1 x1+a2 x2+a3 x3-b1 x4-b2 x5 in barycentric coordinates on a four-simplex, with all a_i,b_j>0. Write U for normalized volume and U_i for the normalized measure on true facet i. At each of the following cuts the unique stationary normalized coefficient vector c is as displayed:

| (a;b) | c in original facet order | low power exponents v |
|---|---|---|
| (1,2,7;3,5) | (322073/1032840,126493/301245,789157/1032840,177087/2869000,805103/21689640) | (1,1,4) |
| (1,2,3;7,10) | (36379/97735,28106/47979,468827/577525,19393/1279440,2576/293205) | (1,2,3) |

For all continuous nonnegative convex f,

    U(f) <= sum_i c_i U_i(f),

with equality exactly on the ray of nonnegative multiples of ell_+. Each cut has a full-dimensional open neighborhood in physical facet-area ratio space in which the unrestricted capacity is given by the unique stationary hinge. In particular with physical facet areas A_i=ρ c_i the exact capacity is V/ρ. These are genuinely beyond the original low-cell cut-flux-free pair-stress construction: at both centers that construction is impossible at EVERY polynomial degree, even allowing arbitrary nonnegative twice-continuously-differentiable kernels of the same kind.

This does not assert every strict 3+/2- cut is certified, nor that all-body optimal finite hitting is established.

## 1. Obstruction to the former low-cell certificate

Use the [product chart](product-chart-stress-agent44.md), swapping positive and negative roles on the low side. Thus y in Δ_1, s=(s0,s1,s2,s3) in Δ_3, where s0=0 is the cutting plane. J is the full coordinate Jacobian and J_i denotes the reduced Jacobian on the corresponding true facet. The target density is -J on volume and c_i J_i/4 on the true facets (after division by 4!).

For a list of continuous bulk and true-facet densities define a linear functional L by restricting each density to s0=0 and integrating it against the nonnegative separately affine function s3. Use ordinary coordinate measures on y in Δ_1 and (s1,s2,s3) in Δ_2, or on their respective reduced true facets. The facet s3=0 contributes zero. There is no cut-density row.

For a nonnegative pair kernel K in either factor, assume it is C² on the closed product, vanishes on both incident faces, and has zero cut flux. The signed density of its second directional derivative plus its true-face inward flux is the original pair-stress column. If the pair is tangent to the cut, its restricted density and true-face flux integrate to zero by the same two integrations by parts against the separately affine test s3. If the pair includes s0, the zero cut flux and zero values on the cut force the directional first derivative there to vanish. Nonnegativity of K and the one-sided second-order Taylor expansion into the product give a nonnegative second directional derivative on the cut interior; continuity extends to its closure. Its first derivatives vanish on the cut, so its true-face flux vanishes there too. Thus L of every such pair stress is nonnegative. Nonnegative slack densities also have nonnegative L. All polynomial degrees and arbitrary finite sums are covered.

Direct exact integration yields

    L(T_1) = -6905597/5783904000,
    L(T_2) = -125933893/131731142400.

These are strict separators from the old smooth pair-stress-plus-slack cone. The independent replay evaluates the full unconstrained chart determinants by Leibniz expansion, restricts them to the cut, and integrates monomials by the simplex factorial formula. These are NOT counterexamples to the actual low-cell convex inequality: L uses artificial densities on the cut rather than an admissible volume integral test. The next section supplies the missing inequality.

## 2. Nonlinear radial foliation, affine angular fibers

Write v=(v1,v2,v3) with positive integers, M=max v, W=sum v. In the low chart put

    s_j=h^(v_j) z_j, j=1,2,3,
    s0=1-sum_j s_j,   z in Δ_2,   0<h<1.

For every interior s with sum of its true coordinates less than one there is exactly one h, by strict decrease of sum_j s_j/h^(v_j) from infinity to a value below one. Then z is unique. The Jacobian in ordinary coordinate measures is h^(W-1) γ, γ=sum_j v_j z_j. Indeed differentiate s_j=h^(v_j)z_j, eliminate the last z coordinate, factor h^(v_j) from row j and 1/h from the h column; the remaining determinant is the sum γ. The reduced angular facet j has determinant h^(W-v_j-1) γ restricted to z_j=0. The y facets use the unchanged full radial determinant. All boundaries omitted in these changes of variables have measure zero.

At each fixed h the chart is still affine separately in y and z, so G=f(x(y,s(h,z))) is separately convex and nonnegative. We use NO convexity in h. After division by the common positive h^(W-M-1), the slice target on Δ_1 × Δ_2 is

    bulk:       -h^M J(y,s(h,z)) γ
    y facet i:   (c_i/4) h^M J_i(y,s(h,z)) γ
    z facet j:   (c_j/4) h^(M-v_j) J_j(y,s(h,z)) γ.

All five facets of the new product are true faces: there is no missing cut facet within the slice. The normalized physical weights are rotated on this low chart.

For two positive vertices put A_ij=a_i/(a_i+b_j) in the swapped chart convention, R_j=sum_i A_ij y_i, U=prod_j R_j. The block determinant simplifies to

    J = U - sum_j A_0j A_1j prod_(k!=j) R_k s_j

on the normalized y-simplex. One proof eliminates the diagonal R block: the residual 2x2 determinant has off-diagonal entries containing s_j, diagonal entries determined by column sums (the total coordinate sum is preserved); its determinant is the trace minus one, giving the displayed affine formula. The same formula holds on angular facets with deleted j; y facets have the single-vertex determinant independent of s. The replay derives these polynomials from the full chart determinant independently and checks the affine cancellation.

Homogenize the bulk in y,z to bidegree (3,2), the y facets to (4,2) and the z facets to (3,3), by multiplying by the appropriate sums of surviving barycentric coordinates. Then every coefficient of the entire slice target is a polynomial in h of degree at most 2M. For a polynomial vector T(h)=sum_j r_j h^j its exact degree-2M Bernstein expansion is

    T(h)=sum_(k=0)^(2M) B_k binom(2M,k) h^k (1-h)^(2M-k),
    B_k=sum_(j<=k) r_j binom(k,j)/binom(2M,j).

This follows directly by expanding h^j(h+(1-h))^(2M-j). All Bernstein scalar factors are nonnegative on [0,1].

In the slice, use the same pair-monomial stress identity as before, allowing flux on every true facet, with base exponents of bidegree (3,2). There are 24 bulk rows and 60 face rows, 96 stress columns and 84 nonnegative unit slack columns. Nonnegative combinations representing B_k thus prove the complete nonnegative-convex inequality on each slice and, after radial integration, on the low physical cell. A positive bulk slack for all interior h forces any equality test to vanish throughout the low interior.

## 3. Exact proof certificates

The compact [basis data](../sims/PowerStress44.json) record the two cuts, all c_i, powers v, and for each high or low coefficient vector a positive common baseline and independent sparse column indices. The [standard-library replay](../sims/verify_power_stress44.py) constructs the integer stress columns and rational target entries, solves the residual linear system over fractions, and checks ALL equalities and signs. It uses no numerical optimization in verification. Sparse LP discovery is not relied upon. Run from sims/:

    python verify_power_stress44.py

For each high product there are 240 equalities, 312 strictly positive stress coefficients, and no slacks. For case 1 low slices there are nine Bernstein vectors (M=4), 756 equalities and 1620 nonnegative coefficients. For case 2 there are seven Bernstein vectors (M=3), 588 equalities and 1260 nonnegative coefficients. For k<M the certificates are pure nonnegative slack; for k>=M EVERY stress and slack coefficient is strictly positive. In particular the k=2M coefficient provides strictly positive bulk slack for each h>0. Total: 1824 exact coefficient equalities and 3504 coefficient signs.

The full inequality follows by adding the high and low defects. The high certificate forces the high-chart test separately affine, and hence physically affine, by the supporting-plane argument in the [open-family proof](open-stress-family-agent44.md). The low test vanishes, and continuity at the cutting plane proves equality precisely on the hinge ray. Conversely that ray attains equality by the bilinear expression for ell on the high chart and vanishing on low.

Independent Lean kernel arithmetic replay (Lean 4.36.0-rc2):

    python generate_power_lean44.py > PowerStress44.lean
    lean PowerStress44.lean

The [generator](../sims/generate_power_lean44.py) clears denominators and emits 1824 ordinary kernel-decide row theorems, 154 batched sign theorems, and four strict separator and Gram bound theorems. All pass, with no native_decide, sorry, or extra axioms; the printed representative axiom audits (40 declarations) report no axioms. The generated Lean file is intentionally not duplicated in the repository. The generator relies on the Python construction of the analytic targets: this is independent kernel checking of finite integer equations and signs, NOT a full Lean formalization of the chart, geometry, Bernstein interpolation, integration by parts, or original open problem.

## 4. Open families, not just two isolated rational cuts

The strictly positive high certificates persist by the fixed stress-image theorem and universal bilinear moment balance proved in the [open-family proof](open-stress-family-agent44.md). Fix the exponents v in each case. The low B_k for k>=M vary continuously with the cut. Retain the stress coefficients and adjust the strictly positive coordinate slacks by the target change. For k<M the volume and y-face polynomials have a factor h^M so their Bernstein coefficients vanish identically. Angular face target coefficients stay nonnegative for ALL positive nearby parameters, as follows.

On such a facet, homogenize the affine J formula in the angular variables. It becomes a sum of z_j times (U-h^(v_j) K_j), where K_j=A_0j A_1j (sum y_i) prod_(k!=j)R_k (products over surviving indices). Both K_j and U-K_j have nonnegative y coefficients, since R_j-A_0j A_1j(sum y_i)=A_0j(1-A_1j)y_0+A_1j(1-A_0j)y_1. The factor h^d, d=M-v_i, times U-h^(v_j) K_j has kth Bernstein coefficient b_(k,d)(U-K_j)+(b_(k,d)-b_(k,d+v_j))K_j, where b_(k,t)=binom(k,t)/binom(2M,t), zero for t>k. These scalars decrease in t. Multiplication by γ and the homogenizing sums preserves coefficientwise nonnegativity. Thus the early pure slack certificates remain valid automatically. This proves an open neighborhood of cut parameters with strict low equality rigidity and exact high+low inequality.

The resulting area-ratio map c/sum c is continuous by stationary uniqueness and rational/continuous dependence. It is injective on the projectivized certified neighborhood: if c'=t c, both inequalities attain equality and give the sharp ratio with the same boundary weights, forcing t=1. The uniqueness of the hinge ray then forces the cuts proportional. Fix one negative coefficient to remove scaling. Invariance of domain gives an open image in the four-dimensional normalized area-ratio simplex.

For physical realizability choose the largest c as the remaining normal, and prescribe the equicorrelation matrix on the other four area vectors, with off-diagonal correlation

    r=(c_max² - sum_(i!=max)c_i²)/((sum_(i!=max)c_i)²-sum_(i!=max)c_i²).

Its exact values in the two cases are 44846452874977063/60438935488583775 and 1332985921276204991/3632057768473836000. Both satisfy -1/3<r<1; thus positive definiteness and physical realization follow by the cofactor linear-map construction of the [previous result](product-chart-stress-agent44.md), persisting on open neighborhoods. Invariance of domain establishes genuine full-dimensional physical area-ratio families.

## Scope and next directions

Two additional exact full-dimensional families, rigorous obstruction to the former smooth pair stress cone at both centers, and a radial-Bernstein workaround are proved at author level. Independent mathematical reviews and external scoped priority are pending. Arbitrary strict 3+/2- stationary cut sufficiency, all four-simplex coverage, and the original question's general scope/attainment gate remain open. No original solution count is changed. The promising next task is a parameter-uniform radial slice certificate or a genuine convex-order obstruction, not higher-degree searches of the old impossible cone.
