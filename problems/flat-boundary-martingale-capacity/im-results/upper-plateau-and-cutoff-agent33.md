# Upper reflected-row plateau and exact algebraic cutoff (Agent 33, 2026-12-08)

**Status:** exact companion result for one deterministic equal-weight boundary split; not a new original open-problem solution. Independent mathematical review and novelty assessment pending.

## Statement

Retain the switch frontier and physical normalization in [reflected-row-plateau-agent33.md](reflected-row-plateau-agent33.md) (frozen blob d6a2d587f7ecab5390c4a30ede6462d27439a4d4). Let R1 be its lower transition root, and Rc the unique root of 4R^3-30R^2+30R+1=0 in (6.3,6.304). Put

- h=(2R^3-12R^2+9R-1)/(6R-3), T=R-1, W=2R-1+h, D=R/2+1+(2h-1)/(4R);
- d=D/W, q=1/W, a=(1+q)/(2-d).

Then Q(d)=q for every R in [R1,63/10] and also at R=Rc. This strengthens the formerly exact [R1,99/16] and isolated R=25/4, absorbing that isolated point. In the physical isosceles triangle with sides aB,B,B and area V the sharp one-round midpoint boundary cap is (V/B)(2-d)/4 at each such parameter, attained deterministically by the existing purification theorem. At R=63/10 the exact aspect is 16316811/25736707 and the normalized cap is 25736707/60882444. The connected aspect interval extends down to approximately 0.63398985; the cutoff aspect is approximately 0.63386306. There remains the open intervening interval 63/10<R<Rc. For R>Rc the old bound is strictly nonsharp, as proved in the frozen obstruction. This theorem establishes that the obstruction endpoint itself is attainable.

## Proof reduction

The previous dual gives Q(d)>=1/W. Its sufficient equality core is a measurable density f0 on S=[0,T]^2 intersect {t+s<=R}, with f0>=0, f0(t,s)+f0(s,t)<=1, row H0=1 for 0<x<T, and column minus diagonal marginal

    K0-G0 =
       D-h-2+x,             0<x<1/2;
       D-3+x,               1/2<x<1;
       D-1-x,               1<x<T;
       D-T-1+(x-T)/2,       T<x<R.

Use the same row, column and diagonal integral convention as the frozen proof (diagonal integration with respect to the first coordinate). Those equations, paired cap, support, and nonnegativity suffice by the earlier extension from the core to the full switch. The earlier theorem also gives deterministic purification and the physical cap. The lower plateau was certified by [lower-plateau-continuum-agent33.md](lower-plateau-continuum-agent33.md) (ce180a4dd6a462e6876b51ec8547525db2918079).

The new ingredient is the additional *moving* diagonal slab cut t+s=T. On the fixed half-grid plus moving outer boundaries alone, the finite ansatz cannot reach the cutoff; introducing T as an internal sum knot allows density near the vanishing column intercept to taper while retaining the necessary top-row capacity. In particular at Rc one has D-h-2=0: since G0(x) tends to zero as x tends to zero, the column mass must vanish in the limit. The finer partition is compatible with that degeneracy. No assertion about infeasibility of the unrestricted core follows from failure of an earlier mesh.

## Exact finite certificate

Partition each axis into intervals between the half-integers in [0,T] and T, and the sum into intervals between half-integers in [0,R], T, and R. Each nonempty intersection of a rectangle with a sum slab is a convex polygon. In the new parameter ranges there are 182 cells. A density is affine in the two spatial coordinates on each cell, using its lower coordinate endpoints and half-unit normalization. The mesh contains all breakpoints of both projected marginals and the sum marginal. For each of the 28 projection knots, use left/right cell traces where appropriate, and one midpoint for each open consecutive projection interval. The integrals are quadratic polynomials in the projection coordinate on each such interval; equality at its two traces and midpoint is equality throughout. The test H0=1 is made only for intervals below T; H0 vanishes outside S by support.

For [99/16,25/4] and [25/4,63/10], set u=(R-A)/(B-A), N=12R(2R-1), N0=N((A+B)/2). Each affine spatial coefficient is a degree-four Bernstein polynomial in u times N0/N. The moving polygon vertices, projection knots, and integration bounds are affine in R. The verifier checks the affine order at both endpoints before using an ordering over the whole interval. Degenerate cells and coincident endpoint knots affect only the endpoint's null spatial sets. Every spatial marginal coefficient after multiplying by N/N0 has parameter degree at most six; enforce all seven Bernstein coefficients for each of the 150 trace equalities. Nonnegativity and the paired cap are affine in spatial coordinates on each cell, and hence follow from the vertex constraints. Transposition preserves the polygon partition; the pair is checked once per transpose pair. After multiplication by N/N0, each vertex slack has degree at most five in u; enforce all six Bernstein coefficients to be nonnegative. Nonnegative coefficients are sufficient for nonnegative polynomials on the closed interval. The positive denominator is certified by positive Bernstein coefficients. The exact RHS polynomials follow from ND=16R^3-6R^2+1 and Nh=4R(2R^3-12R^2+9R-1).

The [verifier](../sims/verify_upper_plateau33.py) (d85c88b8fadb39103f91725ec7ffaac8ae4847d7) and [literal masks](../sims/upper_plateau_certificates33.json) (4270ef10af5e04c73c4d745c5ebce624d153d419) reconstruct the coefficients by exact rational elimination. The masks identify active inequalities used solely to determine the coefficients, and all original equalities and inequalities, including those outside the mask, are subsequently checked exactly. The two rational intervals each passed 2730 pivots, 1050 Bernstein equalities and 5322 Bernstein inequalities, with no free coefficient. The discovery used sparse floating LP, but no floating decision is used in the proof.

At R=Rc the same mesh is fixed and its 546 spatial coefficients are determined in the ordered cubic field Q[Rc]. The polynomial is irreducible by the rational root test (possible roots ±1, ±1/2, ±1/4 are not roots); its derivative is positive on the isolating interval [63/10,788/125], with opposite endpoint signs. The field implementation [plateau_cutoff_field33.py](../sims/plateau_cutoff_field33.py) (427e70c3c3df7202ff9fa5598a8669cfc99568bc) reduces products by 4Rc^3=30Rc^2-30Rc-1, uses the adjugate for inverse, and determines signs by rational interval refinement (nonzero degree-at-most-two polynomials cannot vanish at the cubic root). The verified active system has all 546 pivots, and all 150 exact marginal trace equations and 887 exact vertex inequalities pass. No Bernstein dependence is needed for this isolated point. Thus there are valid core densities at all parameters claimed, which complete the proof by the reduction above.

## Reproduction and limits

Run `python3 problems/flat-boundary-martingale-capacity/sims/verify_upper_plateau33.py` (Python 3, SymPy). The exact construction and masks were exercised locally during discovery. The verifier reconstructs them without a numerical optimizer. No end-to-end Lean formalization is claimed. The result is a constructive finite-certificate proof conditional on the frozen analytic reduction, not a proof of the remaining intermediate parameter gap or of the unrestricted Steinerberger original problem. In particular the interval (63/10,Rc) still requires a continuum certificate, and the h<1 and thin-transition gaps remain. No original-solution count increment.
