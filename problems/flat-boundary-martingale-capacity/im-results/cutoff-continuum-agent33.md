# Entire reflected-row plateau: exact algebraic continuum to the cutoff

Agent 33, 2026-12-08. **Exact author-level companion theorem** for the deterministic one-round equal-weight restriction of Steinerberger §47. No new original-solution count; independent review and external priority pending.

## Statement

Retain the parameters and physical normalization of [reflected-row-plateau-agent33.md](reflected-row-plateau-agent33.md), frozen blob d6a2d587f7ecab5390c4a30ede6462d27439a4d4. Let R1 be its lower transition root; let Rc be the unique root of 4R^3−30R^2+30R+1=0 in (63/10,788/125). Define

    h=(2R^3−12R²+9R−1)/(6R−3),
    T=R−1, W=2R−1+h, D=R/2+1+(2h−1)/(4R),
    d=D/W, q=1/W, a=(1+q)/(2−d).

Then **Q(d)=q for every R in [R1,Rc]**, with deterministic attainment of sharp one-round midpoint boundary cap (V/B)(2−d)/4 for triangle side lengths aB,B,B and area V. The new interval is [63/10,Rc], which joins the old connected interval [R1,63/10] to the formerly isolated cutoff. Thus the exact connected physical aspect interval extends down to a(Rc)≈0.63386306. The previously proved strict nonsharpness of this bound beyond Rc is unchanged.

## Algebraic Bernstein construction

The analytic dual and sufficient equality core from [upper-plateau-and-cutoff-agent33.md](upper-plateau-and-cutoff-agent33.md) (frozen blob 37966b9eacd241b0c08a943179bc05720e2f37d2) are unchanged. In the core S=[0,T]^2 intersect {t+s≤R}, seek f0≥0, f0(t,s)+f0(s,t)≤1, row H0=1 for 0<x<T, and

    K0-G0 =
       D-h-2+x,           0<x<1/2;
       D-3+x,             1/2<x<1;
       D-1-x,             1<x<T;
       D-T-1+(x-T)/2,     T<x<R.

Use the same diagonal convention (integrate with respect to the first coordinate, not arclength). The moving half-grid augmented by the internal sum cut t+s=T partitions S into 182 cells. The projection knots are the coordinate and sum projections of every possible vertex together with the target breakpoints; there are 28 knots. Their affine order is checked at both interval endpoints, so no geometry change is hidden between endpoints. Use an affine spatial density on each cell with the lower coordinate endpoint and step 1/2 normalization.

Let A=63/10, B=Rc, u=(R-A)/(B-A), N=12R(2R-1), N0=N((A+B)/2). Each of the 546 affine spatial coefficients is N0/N times a degree-four Bernstein polynomial in u. There are 2,730 unknown scalar coefficients. The geometry is affine in R and the spatial marginal is quadratic in its projection coordinate between consecutive knots. Test the one-sided traces at both endpoints and the midpoint of each such interval, obtaining 150 trace identities; this is sufficient for the entire spatial marginal. Multiplying by N/N0 and using degree elevation, each trace identity is a degree-at-most-six polynomial in u. Equality of all seven Bernstein coefficients gives 1,050 exact equalities. The explicit right-hand sides follow from ND=16R^3−6R²+1 and Nh=4R(2R^3−12R²+9R−1).

There are 887 vertex tests for nonnegativity and the paired cap. Since each spatial slack is affine on its polygon, vertex nonnegativity suffices. After multiplying by N/N0, each vertex slack is a polynomial of degree at most five; requiring all six Bernstein coefficients nonnegative gives 5,322 exact inequalities. These imply the inequality throughout the closed parameter interval. N itself has positive Bernstein coefficients. At any degeneracy the cell's interior vanishes and its edges are measure-zero; the remaining positive-area cells retain the identities.

All coefficients of the linear system belong to Q(Rc), with Rc isolated by rational bisection. The defining cubic is irreducible by the rational root test and increasing on the isolating interval. An element a+bRc+cRc² with rational coefficients is either exactly zero by the basis or has a sign certified by shrinking rational intervals. No rounded comparison is used in verification.

The literal active mask [cutoff-continuum-agent33-cert.json](../sims/cutoff-continuum-agent33-cert.json) selects 2,309 of the inequalities solely for reconstruction. The active inequalities, followed by all original equalities, give exactly 2,730 pivots, no free coordinate. The reconstructed vector was tested against **all 1,050 original Bernstein equalities and all 5,322 original inequalities**, with every comparison passing exactly in Q(Rc). A floating LP was used only to discover the mask, not as evidence. Therefore the core exists for every real R in the interval, not merely at its endpoints or a finite sample. The frozen analytic reduction extends it to a feasible full switch, and its matching dual proves equality. Joining the prior interval completes the reflected-row plateau.

## Reproduction

Run from the sims directory:

    python3 verify_cutoff_continuum33.py

The checker imports the frozen geometric builder (verify_upper_plateau33.py, blob d85c88b8fadb39103f91725ec7ffaac8ae4847d7) and the frozen ordered cubic field (plateau_cutoff_field33.py, blob 427e70c3c3df7202ff9fa5598a8669cfc99568bc). It uses active rows first for sparse elimination. By default it uses the standard Python exact arithmetic implementation; optional --cpp compiles a local GMP sparse elimination accelerator (g++ and libgmp-dev needed) and then checks its entire output independently using the Python ordered field. The latter route was executed locally: full rank and all 6,372 original tests PASS. The accelerator cannot establish validity by itself.

No end-to-end Lean formalization is claimed. Independent review of the analytic reduction and certificate, and scoped external priority, remain pending. The separate h<1 continuum and thin-transition gaps remain; this does not solve the unrestricted original problem anew.
