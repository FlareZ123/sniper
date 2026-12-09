# Moment cancellation and Cayley–Bacharach geometry for translate centers

**Status:** author-level structural reduction for Issue #4265; independent review pending. This is not a complete solution of the rational-kernel Bernstein problem and does not change the verified-solution count.

## 1. Setup and exact statement

After combining coincident centers and deleting zero aggregate coefficients, write a nonzero finite atomic measure
μ = Σⱼ cⱼ δ_bⱼ, with distinct bⱼ and every cⱼ ∈ ℂ×.
Say that μ has moment cancellation through degree k if

    Σⱼ cⱼ P(bⱼ) = 0  for every P ∈ ℂ[x₁,...,x_d] with total degree deg(P) ≤ k.       (1)

The condition includes all mixed moments, not merely the pure coordinate moments.

Embed the centers in projective space by pⱼ = [1:bⱼ₁:...:bⱼ_d] ∈ ℙᵈ(ℂ), and put Γ={p₁,...,pₙ}. A finite set Γ is CB(k) if every homogeneous degree-k form vanishing on all but one of its points also vanishes on the remaining point.

**Theorem 1 (moment–CB transfer).** If (1) holds and all cⱼ≠0, then Γ is CB(k).

**Proof.** Let H(X₀,...,X_d) be homogeneous of degree k and suppose H(pⱼ)=0 for every j≠i. The affine polynomial P_H(x)=H(1,x₁,...,x_d) has total degree at most k. Applying (1) gives 0=ΣⱼcⱼP_H(bⱼ)=cᵢH(pᵢ). Since cᵢ≠0, H(pᵢ)=0. This is exactly CB(k). □

This transfer is elementary; the geometric conclusions below are applications of established Cayley–Bacharach theorems, not new theorems about CB sets.

## 2. Geometric consequences for the center support

The line case is the Bastianelli–Cortini–De Poi theorem (Lemma 2.4), re-stated by Picoco as Proposition 2.4: if a finite set of distinct points in projective space is CB(k) and has at most 2k+1 points, then it is contained in a projective line. Since every pⱼ is in the affine chart X₀≠0, the corresponding centers lie on an affine line. Therefore

    if the active centers are not collinear, then n ≥ 2k+2.                         (2)

Picoco's Theorem A gives a hierarchy beyond lines. For k≥1, 3≤h≤5, and n≤h(k−h+3)−1, a CB(k) set in projective space lies on a reduced curve of degree h−1. Applying this with h=3,4,5 gives:

| Support-size condition | Forced projective geometry |
|---|---|
| n≤2k+1 | a line |
| n≤3k−1 | a reduced curve of degree 2 |
| n≤4k−5 | a reduced curve of degree 3 |
| n≤5k−11 | a reduced curve of degree 4 |

Equivalently, if the projective support is not contained in a reduced curve of degree at most r, then the corresponding lower bounds are n≥2k+2 (r=1), n≥3k (r=2), n≥4k−4 (r=3), and n≥5k−10 (r=4). For degree 2 the curve may be an irreducible conic or a reduced union of two lines; the higher-degree conclusions likewise allow reducible reduced curves. No assertion for h≥6 is used: Picoco explicitly leaves that range as an open question.

## 3. Sharp rational-normal-curve witnesses

The line threshold in (2) is sharp, and the curve hierarchy has natural higher-degree examples.

Fix integers r≥1 and k≥1, put n=rk+2, and choose distinct scalars t₁,...,tₙ. Set

    bⱼ = (tⱼ,tⱼ²,...,tⱼʳ) ∈ ℂʳ,
    cⱼ = 1 / Π_{ℓ≠j}(tⱼ−tℓ).                                                     (3)

These are points on the affine chart of the rational normal curve of degree r. For any polynomial P of total degree at most k, the univariate polynomial q(t)=P(t,t²,...,tʳ) has degree at most rk=n−2. Lagrange interpolation gives Σⱼcⱼq(tⱼ)=0, because this sum is the coefficient of tⁿ⁻¹ in the interpolation polynomial of q, whose degree is at most n−2. Thus all moments through degree k vanish.

The cancellation order is exactly k: for P(x₁,...,xᵣ)=xᵣᵏx₁, which has degree k+1, one has q(t)=tʳᵏ⁺¹=tⁿ⁻¹, and the same leading-coefficient identity gives Σⱼcⱼtⱼⁿ⁻¹=1. The restricted degree-k forms on the rational normal curve span all univariate polynomials of degree at most rk; hence the evaluation matrix on these n=rk+2 distinct parameters has rank rk+1=n−1. The relation (3) is therefore unique up to scaling and has full support.

For r=2,k=2, take tⱼ=0,1,2,3,4,5. Multiplying the Lagrange weights by 120 gives (-1,5,-10,10,-5,1) on the six parabola points (j,j²). The Lean certificate at sims/ParabolaMoment58.lean checks that every monomial moment of total degree at most 2 vanishes, that the degree-3 moment x₁x₂² is 120, that the weights are nonzero, and that the support is noncollinear. It is a finite exact witness, not a formalization of the general CB theorem.

## 4. Consequence for the rational-kernel Fourier symbol

For a fixed common-width translate sum F(x)=ΣⱼcⱼΦ_N(x−bⱼ), the Fourier transform factors as

    F̂(ζ) = Φ̂_N(ζ) A(ζ),       A(ζ)=Σⱼcⱼ exp(−i bⱼ·ζ).

Its Taylor derivatives satisfy ∂^αA(0)=(-i)^|α| Σⱼcⱼbⱼ^α. Thus (1) is exactly the assertion that the exponential sum A has a zero of order at least k+1 at the origin. Equations (2)–(4) constrain the geometry of center configurations capable of producing long exact low-frequency cancellation:

- cancellation order comparable to n forces the active centers onto a line;
- if the centers are not contained in a degree-2 curve, the cancellation degree is at most (n+O(1))/3;
- avoiding curves through degree 4 forces it to be at most (n+O(1))/5.

This is the useful bridge to the arbitrary-center problem: high-order cancellation is not geometrically generic. It forces the centers onto a low-degree algebraic curve.

## 5. What this does not prove

The theorem is an exact algebraic statement about the low-frequency exponential sum. It does **not** give a lower bound for ||F||ₚ, control the condition number of the coefficient vector, or control interactions between spatially separated signed clusters. In particular, it does not imply the conjectured sharp Besov/Lp Bernstein exponent. The previously reported cluster-density obstruction remains relevant: raw cluster quasi-orthogonality cannot be assumed.

A concrete next analytic target is to extend A87's affine-subspace estimate to center sets on reduced algebraic curves of bounded degree, with constants controlled by the curve degree, and combine that estimate with a coefficient-stable cluster decomposition. The rational-normal-curve examples show that each degree r can support moment-canceling circuits with rk+2 atoms; they provide test families for such an extension. A second target is to understand whether the known CB hierarchy can be extended past degree 4 under additional geometric hypotheses. No conjectural h≥6 statement is used here.

## 6. Sources and verification status

1. N. Picoco, *Geometry of points satisfying Cayley–Bacharach conditions and applications*, Journal of Algebra 631 (2023), 332–354, arXiv:2201.01665, especially Proposition 2.4 and Theorem A: https://arxiv.org/abs/2201.01665 and https://doi.org/10.1016/j.jalgebra.2023.03.042.
2. F. Bastianelli, R. Cortini, P. De Poi, *The gonality theorem of Noether for hypersurfaces*, Journal of Algebraic Geometry 23 (2014), 313–339, Lemma 2.4 (the line case, as re-stated in Picoco Proposition 2.4).
3. M. Nielsen, *Failure of isotropic Bernstein inequalities for Gaussian and rational kernels*, arXiv:2612.06542, Problem 5.3.1(b): https://arxiv.org/abs/2612.06542.

The CB theorems are cited external inputs. The moment-to-CB implication and rational-normal-curve calculation are proved above. Lean 4.36.0-rc2 checks the explicit r=2,k=2 witness; the general CB geometry and the analytic Bernstein estimate are not formalized. This remains an author-level partial result pending independent review; no complete solution or new original-problem count is claimed.
