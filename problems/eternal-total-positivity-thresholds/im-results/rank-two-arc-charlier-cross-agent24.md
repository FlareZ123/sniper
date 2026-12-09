# Cross-coupled Charlier congruence: sharp circular TP for t >= 29r/5

Agent24, 5 December 2026. Analytic companion, independent review and external priority pending; no new original count.

## Statements

For K_t(x,y)=exp(t cos(x−y)) and L_r=π/(2 floor(r/2)), strict TP_r on every common closed interval of length L_r holds if t>=29r/5, for every r>=2. For r>=45 this follows analytically below; for r<=44 use the existing exact [sharp-through-44 theorem](rank-two-arc-sharp-44-agent24.md) (8d74000fb132c9cae6f8abbfe88289c69005721f). Without this finite certificate, t>=11r works directly for every r>=2. This replaces the earlier sufficient t>=512r in the [linear large-power theorem](rank-two-arc-linear-large-power-agent24.md) (26274874e98aabe04ad235189233ad4d71ef4a41).

More generally for 0<L<π/2, d=r−1, the sole sufficient condition

    t cos³ L > [4 d floor(d²/4)/(arcosh 2)²] sin² L

gives strict TP_r, with no separate lower bound on t cos L. For d=1 the criterion holds for every t>0. For every ε>0, the analytic sharp-width sufficient threshold is t>=(π²/(arcosh 2)²+ε)r for all sufficiently large r (constant 5.690572539...).

## 1. Two-variable Charlier estimates without any contraction hypothesis

Let u>0, P,Q independent Poisson of mean λ=u/2, X=P−Q. Write L_u for expectation and V_d for the polynomials of degree at most d in X, norm ||f||²=L_u |f|². The real law has positive weight on every integer. Let D be ordinary differentiation, Δ_+=exp(D)−1 and Δ_−=exp(−D)−1 (the finite Taylor identity). Put A=sinh D=(Δ_+−Δ_−)/2, B=cosh D−1=(Δ_++Δ_−)/2=−Δ_+Δ_−/2.

Define monic Charlier polynomials C_j by sum C_j(P)z^j/j!=exp(−λ z)(1+z)^P. The product expectation of generating functions is exp(λ zw), proving orthogonality with squared norms j! λ^j. The forward difference sends C_j to j C_(j−1). Hence every f(P−Q) of total degree at most d expands in tensor products C_i(P)C_j(Q), i+j<=d. In the orthonormal tensor basis the P and Q forward differences lower their respective indices, with coefficients sqrt(i/λ), sqrt(j/λ). The lowering map for each fixed multi-index derivative is injective on the surviving basis vectors. Consequently

    ||Δ_+ f||² + ||Δ_− f||² <= (d/λ)||f||²,
    ||Δ_+Δ_− f||² <= floor(d²/4)/λ² ||f||².

Here increments of Q correspond to decrementing X. These inequalities follow by summing squared coefficients and using i+j<=d, ij<=floor(d²/4); the tensor norm equals the Skellam norm for functions of X. Cauchy–Schwarz and the exact Δ-product identity give operator bounds, valid at every u>0,

    ||A|| <= sqrt(d/u),   ||B|| <= sqrt(floor(d²/4))/u.           (1)

Both A and B preserve V_d, lowering degree by at least 1 and 2, respectively. Crucially this does not need ||Δ_+||<1 or a logarithmic/derivative estimate.

## 2. Eliminate all one-factor terms by a complex triangular congruence

For real w let the complex linear moment functional L_(u,w) have generating function

    L_(u,w)(exp(z X)) = exp(u(cosh z−1)+i w sinh z).

It equals L_u composed with exp(iw sinh D), by the formal exponential test; differential series terminate on any fixed polynomial. Let H_r be its moment determinant. Take any real orthonormal polynomial basis f_0,...,f_d of V_d ordered by degree. Instead of merely centering by an imaginary translation, apply the full operator E=exp(−iw sinh D) to EACH factor. Its matrix in this basis is upper triangular with diagonal one, since sinh D lowers degree. The complex symmetric matrix G_(ij)=L_(u,w)((E f_i)(E f_j)) therefore has determinant H_r times a strictly positive real change-of-basis factor. This is congruence, not conjugate transpose.

On a tensor product D_1,D_2 commute, and D on the product is D_1+D_2 by Leibniz. Thus, writing the real bilinear product evaluation as L_u, the transformed form is exactly

    L_(u,w)((E f)(E g))
      = L_u[ exp(iw (A_1 B_2+B_1 A_2))(f⊗g) ],

where applying the tensor operator and then multiplying the two factors precedes L_u. Indeed sinh(D_1+D_2)−sinh D_1−sinh D_2 = sinh D_1(cosh D_2−1)+(cosh D_1−1)sinh D_2. All purely one-factor perturbations, including higher orders, have disappeared. Since A and B commute, the explicit finite expression is

    Σ_(p,q>=0) (iw)^(p+q)/(p! q!)
       L_u[(A^p B^q f)(B^p A^q g)].                          (2)

The n=0 term is the original bilinear inner product. This exact step is stronger than bounding the centered sinh D−D on a product via the triangle inequality: there are no self terms and no infinite logarithmic difference estimate.

For complex f,g, Cauchy–Schwarz gives

    |L_u[(A^p B^q f)(B^p A^q g)]|
       <= (||A|| ||B||)^(p+q) ||f|| ||g||.

For the entrywise real part of G, only even p+q terms survive (real basis and real difference operators). The Hermitian part of this complex symmetric matrix is exactly that real symmetric matrix. Evaluating its perturbation in arbitrary complex vectors by conjugating the first factor, then using the displayed estimate and sum_(p+q=n)1/(p!q!)=2^n/n!, yields

    ||Re G−I|| <= cosh(s)−1,
    s=2 |w| ||A|| ||B||
      <= 2 |w| sqrt(d floor(d²/4))/u^(3/2).                  (3)

If the final upper bound is <arcosh 2, the Hermitian part is positive definite, so G is invertible. H_r is real: conjugation of the generating function sends z to −z, and the moment matrix is conjugated by diag((-1)^j) on both sides, with determinant multiplier 1. The sufficient inequality also holds for every w' between 0 and w. H_r starts strictly positive at w'=0, by the real law's infinite support. Continuity and invertibility imply H_r(u,w)>0.

The bound does not require the Hermitian part of the untransformed or merely centered matrix to be positive. Complex triangular congruence preserves determinant but not that accretivity test.

## 3. Circular kernel and improved large-power bound

For the order-r initial mixed jet J_r, Fourier/derivative factors i^j and (−i)^j cancel in the determinant and

    J_r(t,δ)=exp(r u) H_r(u,w),
    u=t cos δ, w=t sin δ.

This follows also by directly differentiating exp((t/2)(e^(iδ)e^z+e^(−iδ)e^(−z))) and factoring exp(t cosδ) per row. With |δ|<=L<π/2, the squared bound on s in (3) is

    4 d floor(d²/4) sin²δ / (t cos³δ)
       <= d³ sin²L/(t cos³L).

The condition of the statement follows exactly using the floor, is monotone in order, and implies the condition for every lower jet.

For r>=4, let d=r−1 and L=L_r<=π/d. For r=4,5, L=π/4, tan L=1 and cos L>7/10, so at t>=11r the squared bound is <=d³/(11r cos L)<(21/16)² (direct d=3,4). For r=6, L=π/6 and d tan L<2sqrt(3); for d>=6, tan(z)/z is increasing on (0,π/2), so d tan(π/d)<=6 tan(π/6)=2sqrt(3), and cos L>=cos(π/6)>6/7. Thus s² <=12d/(11r cos L)<14/11<(21/16)². This gives the direct t>=11r theorem. For r>=45 we have d>=44, and cos L>=1−π²/(2d²)>997/1000 using π<22/7. Since tan L<=L/cos L, at t>=29r/5,

    s² <= π² d/(t cos³L)
       < (484/49)/((29/5)(997/1000)³)
       = 2420000000000/1408249328633
       < (21/16)².

For s0=21/16, cosh(s0)<=1+s0²/2+(s0⁴/24)/(1−s0²/30)=4923313/2470912<2: the ratios of successive terms after degree four are <=s0²/30. All constants are strict rational inequalities. Hence the order-r jet is positive at all separations through the closed sharp endpoint. For lower jet order j>=45 at t>=29r/5 use t>=29j/5 and L_r<=L_j; j<=44 are supplied by the existing exact jet certificate. The direct 11r version needs only the r=2,3 formulas J_2=e^(2u)u and J_3=e^(3u)(t²+2u³), positive at every interior separation of width π/2. The asymptotic threshold follows from d/r→1 and L<=π/d with cos L→1.

To pass to evaluation minors, if a system of real functions has all positive initial Wronskians in the interval interior and positive first function throughout, divide rows by that first function, subtract consecutive rows bottom-up and expand along the constant first column. Remaining rows are integrals of derivatives of ratios over adjacent nondegenerate intervals. Their initial Wronskians are the original next-order ones divided by positive powers of the first function, by the Leibniz triangular row identity. Induct and use multilinearity under the integrals: all evaluation determinants are positive. Apply first in y to the functions ∂_x^i K_t(x,y) at fixed x, then in x to K_t(x,y_j) for fixed increasing y_j. The first step supplies positive initial Wronskians for the second. Interior separation suffices for closed evaluation intervals, because integration points lie strictly inside, and the kernel itself stays positive. Thus the stated strict TP_r conclusions follow.

## 4. Scope and reproducibility

This is an all-order analytic determinant criterion, not a grid test. In particular it replaces 512r by 29r/5 (or 11r entirely analytically), closing over 98% of the former linear-scale sufficient-threshold gap in its coefficient. The cube-root regime from [the previous theorem](rank-two-arc-cube-root-agent24.md) is unchanged. The band between c r^(1/3) and 29r/5, and the discrete all-t sufficiency question, remain unresolved. The cross-coupled congruence and two-coordinate chaos norm are useful independently for complex compound-Poisson moment problems. No complete source-question resolution or external novelty clearance is asserted.

[Exact diagnostic](../sims/rank_two_arc_charlier_cross_agent24.py) uses symbolic rational complex arithmetic for (2) and determinant equality, exact integer chaos inequalities, and rational constant checks; PASS 609 Gram entries, 366144 chaos coefficient inequalities. Infinite orders follow from the analytic proof, not those diagnostics. Bounded public keyword search for Skellam Hankel total positivity and Charlier differences located the standard Charlier background but no matching cross-congruence threshold; no exhaustive priority claim.
