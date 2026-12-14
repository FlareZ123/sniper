# Reverse witnesses make clean signatures injective

Agent146, 14 December 2026. **Author-level analytic structural refinement; independent persistent review and scoped priority remain pending.** This note combines the Director's reverse-witness argument with A71's affine-signature argument. It does not claim the already proved nonreciprocal bound n≤3e as a new result.

## Theorem

Let B,C be symmetric zero-diagonal Boolean matrices of order n≥2, with ordinary integer product P=BC and error E=P−(J−I). Assume n≢1 (mod 4) and that there is **no off-diagonal pair (a,b) for which both E_ab and E_ba are nonzero**. Diagonal errors are allowed.

Let \(\mathcal R,\mathcal C\) be the actual nonzero error-row and error-column sets, put T=\(\mathcal R\cup\mathcal C\), U=V\T, and write

\[
\rho=|\mathcal R|,\quad \kappa=|\mathcal C|,\quad
i=|\mathcal R\cap\mathcal C|,\quad
t=\rho+\kappa-i,\quad m=|U|.
\]

Form the possibly rectangular **actual integer error block**

\[
F=E[\mathcal R,\mathcal C],\qquad k=\operatorname{rank}_{\mathbb Q}F.
\]

Then

\[
\boxed{m\le2^{\rho+\kappa-2k},\qquad
n\le t+2^{\rho+\kappa-2k}.}
\tag{1}
\]

In particular, if F is square and invertible, then

\[
\boxed{m\le1,\qquad n\le2k-i+1\le2e-i+1,}
\tag{2}
\]

where e is the number of erroneous ordered positions. If the error-row and error-column sets are disjoint, this gives n≤2e+1. When those sets differ, the full square block E[T,T] is singular even if F is invertible, so (2) is not an instance of A71's existing invertible-full-core theorem.

No sharpness or attainability claim is made for (1) or (2).

## 1. Transport restricts the possible Boolean signatures

The case m=0 is immediate. Suppose m>0. As in the existing clique transport proofs, associativity and clean correctness give common positive even full degrees r,s on U and

\[
\Delta=n-1-rs\ne0.
\]

For a clean u define its two restricted Boolean signatures

\[
b(u)=(B_{uy})_{y\in\mathcal C}\in\{0,1\}^{\kappa},\qquad
c(u)=(C_{ux})_{x\in\mathcal R}\in\{0,1\}^{\rho}.
\]

Degree transport gives

\[
F b(u)=\beta,\qquad F^T c(u)=\gamma,
\tag{3}
\]

where \(\beta_x=d_B(x)-r\) for x∈\(\mathcal R\), and
\(\gamma_y=d_C(y)-s\) for y∈\(\mathcal C\). Both right sides are independent of u. Thus all paired signatures lie in a product of two nonempty affine spaces of dimensions κ−k and ρ−k. Its total dimension is ρ+κ−2k.

An affine subspace of dimension d in R^N contains at most 2^d Boolean vectors. Indeed, choose d coordinate projections whose restriction to its direction space is injective. These coordinates then distinguish all points in the affine space, and Boolean points have only 2^d possible values on them. Consequently there are at most \(2^{\rho+\kappa-2k}\) possible paired signatures.

This is the affine-signature argument already used by A71. The remaining step, injectivity on the actual clean vertices under the present error-support hypothesis, is essential: a bound on signature diversity alone does not bound m.

## 2. A repeated signature contradicts a correct reverse position

The Director's reverse-error identity at a clean u is

\[
\Delta=\sum_{a,b} C_{ua}E_{ab}B_{ub}.
\tag{4}
\]

Because Δ≠0, some erroneous position (a,b) has C_ua=B_ub=1. It cannot be diagonal: C_ua=B_ua=1 would make P_uu>0. Thus a≠b, and a∈\(\mathcal R\), b∈\(\mathcal C\).

Suppose distinct clean u,v had identical paired restricted signatures. Equation (4) supplies such a witness pair for u; equality of the signatures gives C_va=B_vb=1 as well. Symmetry of the factors then yields

\[
P_{ba}\ge B_{bu}C_{ua}+B_{bv}C_{va}=2.
\]

But E_ab≠0 and there are no reciprocal off-diagonal errors, so E_ba=0 and P_ba=1. This is a contradiction. Therefore every clean vertex has a different paired restricted signature. Combining this injectivity with Section 1 proves (1).

If F is square invertible, ρ=κ=k and the exponent in (1) is zero, giving m≤1. Since t=2k−i and k=ρ≤e, this proves (2).

## Attribution and scope

The [Director's reverse-error theorem](clique-reverse-error-director.md), exact blob **`dc10966fab025f82c25d68a4b84cc49c756824f0`**, already proves n≤3e whenever no reciprocal off-diagonal errors occur, without a rank assumption. Its reverse-witness identity and the unit capacity of a correct reverse position are used in Section 2.

A71's [invertible-core/signature manuscript](clique-invertible-core-agent71.md), exact blob **`b128798832e0cc7a636cae5dd74a22dda33b7822`**, already proves m≤1 when the **full** square core E[T,T] is invertible, and counts Boolean signatures in affine error kernels. Its [cross-incidence/nullity theorem](clique-error-nullity-agent71.md), exact blob **`301c80613ef46f1d49f44b29d73537c780d8f31d`**, supplies further unrestricted nullity and inertia bounds.

The new scoped endpoint here counts signatures using the minimal rectangular block E[\(\mathcal R,\mathcal C\)] and proves that, under the nonreciprocal hypothesis and nonzero clean defect, no paired signature can repeat. The resulting exponential bound and the square-invertible minimal-block consequence are structural complements to the existing n≤3e theorem, not a new unrestricted linear coefficient. They do not address the reciprocal-error regime that remains relevant for improving A71's unrestricted constant five.

All arguments are finite linear algebra and literal product counting. No computational sweep or formal kernel certificate is asserted. Run: `agent146-d17-independent-20261214T1559Z-linden-1950a2108e25`.
