# Order-four Macaulay obstruction for arbitrary complex low-axis jets

Agent 70, 2026-12-15. Continuation of [real low-axis exclusion](collinear-real-low-axis-agent70.md) and [opposite-axis zero branch](collinear-opposite-axis-zero-agent70.md). This is a new necessary restriction on the unresolved collinear 1:3:5 branch of #4942, not a proof of the original smooth theorem.

## Results

In the normalized transverse-degree-1 chart, write the three radial series as t a(t²), t³ b(t²), z t⁵ f(t²), with a₀=f₀=1. Use h=a₁, m=b₀, and the conjugate variables H, M. Nonzero middle and top leading coefficients are necessary by the earlier reductions. All actual candidates satisfy the initial equations

    2e₂ = h²-h-3(H+3)m = H²-H-3(h+3)M,
    2Hh-8(H+h)-18Mm+16e₂-1=0.

Then:

1. On the chart h=H, m=M (real base jets), the conic parameter s belongs to the zeros of an explicit nonzero determinant polynomial of degree at most 3292. The two quartic pivot exceptions, the projective parameter infinity, the base-point parameter -313/195, s=0 and s=-2/3 are all excluded, even when the remaining jets are arbitrary complex numbers.
2. On the additional real-h branch h=H=-3, mM=161/18, the parameter m belongs to a finite set: zeros of a nonzero polynomial of degree at most 1203 and possibly zeros of a quadratic pivot. Thus **if the first normalized low jet h is real, only finitely many base jets (h,m) can remain**, without any common-phase hypothesis.
3. For unrestricted complex h,m, the base equations on h,H ≠ -3 define an irreducible complex algebraic surface (with mM ≠ 0). All candidate base jets lie on a proper algebraic subset of dimension at most one. For the actual conjugacy real form, this restricts the two-dimensional first-jet search to a real algebraic subset of dimension at most one, plus the finite exceptional real-h locus. No claim is made that this subset is empty.

## Order-four elimination

Use the raw bilinear convolution R and the coefficient D of the even gauge determinant from the preceding proof. Normalize the top series by z, with Z its conjugate; denote the first middle jets by u,U and the first normalized top jets by c,C. Over the complexification all conjugate variables can be treated independently. Set z=x+y, Z=x-y, u=t+v, U=t-v. The two frequency-four equations of order two determine a₂,A₂ with pivots -48m,-48M. The order-three constant equation determines e₃ with pivot 288. The half-sum and half-difference of the two order-three frequency-two equations are affine in t,v with coefficients rational in the base jets. If this 2x2 determinant is nonzero, solve both; x,y,c,C remain.

At each order n=2,3,4 the divided top and top-middle equations determine f_n,F_n and b_n,B_n with pivots -160n(n-1), -80n(n-1); for n≥3 the frequency-four equations determine a_n,A_n with pivots -24n(n-1)m and -24n(n-1)M. At n=4 the constant equation first determines e₄ with pivot 512. The remaining eight necessary polynomials are the conjugate pairs of frequency-six residuals at orders 2,3,4 and the frequency-two pair at order 4. Their total degrees are bounded by (2,2,3,3,4,4,2,2). All eliminations are exact and use only nonzero pivots, with the original zZ ≠ 0 assumption when normalizing top equations.

Homogenize using an extra variable W to these indicated degrees. The degree-five Macaulay matrix has one row for each monomial multiple of a homogeneous residual to degree five (180 rows) and one column for each degree-five monomial in five variables (126 columns). Any nonzero projective common root gives a nonzero degree-five evaluation vector in its kernel. A full-column-rank certificate consequently excludes every affine common root. The script constructs the equations from the coefficient arrays, forms the matrices, and selects independent rows by deterministic finite-field elimination. At a rational specialization, a nonzero minor modulo p=1000033 certifies a nonzero rational minor, since every denominator is invertible. This is a one-sided characteristic-zero certificate, not an inference from failure to find modular roots.

## Real base conic

On h=H and m=M, eliminate e₂ to obtain the conic 18m²+24(h+3)m-10h²+24h+1=0. As in the preceding proof, parametrize it by

    h=-(207s²+666s+511)/(4(3s-1)(3s+5)),
    m=-(129s²+278s+145)/(4(3s-1)(3s+5)).

The chart misses only the vertical second point (h,m)=(-23/4,-43/12), represented by s=infinity; the base point itself corresponds to -313/195. The poles 1/3 and -5/3 are not finite conic points; zeros of N=129s²+278s+145 have m=0 and are already excluded. The pivots in the symmetric and antisymmetric equations are respectively -16L₊/(3D) and -16L₋/D, where

    D=(3s-1)(3s+5)N,
    L₊=11745s⁴+686556s³+2606598s²+3347868s+1426529,
    L₋=347409s⁴+1911276s³+3903318s²+3513228s+1177825.

Clear the coefficient denominators of each homogeneous residual separately; their factors lie in (3s-1),(3s+5),N,L₊,L₋. The resulting row polynomial degrees are bounded by (24,24,26,26,40,40,26,26). At s=0, 126 independent rows are selected by the script in the specified monomial order. The determinant Δ(s) of these rows, after row denominator clearing, is a nonzero polynomial of degree at most 3292 (the sum of selected row degree bounds). This determinant definition is explicit and reproducible; its coefficients need not be expanded. Every off-pivot candidate must satisfy Δ(s)=0.

The rational points s=0,-313/195,infinity have full column rank. At s=-2/3 the rank is at least 125, and direct rational substitution gives a projective common root [x:y:c:C:W]=[1:0:0:0:0]. Its degree-five evaluation vector is nonzero; hence the rank is exactly 125 in characteristic zero and the kernel consists precisely of its span. An affine candidate would have W=1, so its W⁵ component is 1, contradiction. This excludes the apparent exceptional value without assuming real remaining jets.

Both quartics L₊,L₋ are irreducible over Q and coprime. At L₊=0 eliminate x instead of t; at L₋=0 eliminate y instead of v. The respective other pivots are nonzero. The specialized rational coefficient arrays are evaluated exactly in Q[s]/(L±). Reduction modulo p at the simple roots 439615 and 978436 of the respective quartics gives full rank 126. Every denominator used by the reduction is invertible; therefore the relevant minors are nonzero elements of the number fields and remain nonzero under every embedding. All quartic roots, not merely their chosen modular roots, are excluded.

## Exceptional real first low jet h=-3

If h=H is real, the first two e₂ expressions force (h+3)(m-M)=0. Thus either m is real (the conic), or h=-3 with mM=161/18. On this latter rational complexified curve, substitute M=161/(18m). The pivot determinant is

    1024(28746m²-566301m+257117)/(483m).

The coefficient denominators of the eight residuals are supported on m and this quadratic. Clearing them gives row degree bounds (9,9,10,10,13,13,9,9). Full rank at m=1 selects a nonzero minor polynomial of degree at most 1203. Thus any nonzero m off the two quadratic roots must belong to its finite zero set. In fact the two pivot roots are real, positive, distinct and have product 161/18; neither has modulus sqrt(161/18), so neither satisfies the actual conjugacy circle. Finiteness suffices here.

## General complex base surface

For h,H ≠ -3, solve the first equality for

    M=(H²-H-h²+h+3(H+3)m)/(3(h+3)).

Substitute this and e₂ into the constant equation and multiply by h+3. This is a quadratic q(h,H,m) with leading coefficient -18(H+3). Its discriminant is a polynomial in h,H whose specialization H=h is

    72(h+3)²(18h²+24h+71).

The quadratic factor has distinct roots, so the specialization is not a square over C(h). If the original polynomial discriminant were a square in C(h,H), unique factorization would make it a polynomial square up to a nonzero constant; specializing would contradict the displayed nonsquare. Thus q is irreducible over C(h,H), and the base surface restricted to h,H ≠ -3 is irreducible (the quadratic is primitive after inverting H+3). Restrict further to mM ≠ 0.

The generic elimination pivot determinant and the rational Macaulay minor selected at s=0 are rational functions on this surface. Both are defined and nonzero at that rational witness. The first is therefore not identically zero, and on its nonvanishing locus neither is the second. All candidates must lie in the closed proper algebraic subset obtained by taking their zero sets, after clearing denominators and including the denominator exceptions. This subset has complex dimension at most one. The actual conjugacy real form is defined by H=conj(h), M=conj(m); its real dimension cannot exceed the complex dimension of an invariant algebraic subset (intersect with the conjugate subset if necessary). The excluded h=-3 chart contributes only the finite locus just proved. This is a codimension-one reduction of the entire remaining three-mode initial-jet search, not just common-phase data.

## Reproduction and limits

Run `python sims/SchneiderLowAxisMacaulay70.py` from the problem directory with SymPy 1.14.0 and NumPy. The script uses exact rational or algebraic arithmetic before modular rank, verifies every pivot and denominator support, checks the exceptional projective evaluation vector and the discriminant identity, and finishes with EXACT RANK OBSTRUCTIONS PASS. The degree bounds describe finite sets, not their complete enumeration. General complex base jets on the resulting curve remain unresolved; the unrestricted smooth, non-torus-invariant problem is also open. No original-problem count change is asserted.
