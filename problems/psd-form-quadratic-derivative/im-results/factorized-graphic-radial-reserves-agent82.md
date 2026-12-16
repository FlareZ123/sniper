# Factorized graphic weights, dense sign orbits, and sharp radial perturbations (A82)

Author-level analytic companion, issue #4087. Builds on [graphic-root exclusions](graphic-root-moment-lifts-agent82.md), A36/A97's overlapping-support reserves and A26's balanced split work. Independent review and scoped external priority pending; no change to unrestricted [6,8] or original-solution count.

## 1. Dense sign-orbit reserve

For n=2k<=16, let q=E_eps (sum eps_i x_i)^4, S=E_eps (sum eps_i x_i)^6, R=sum x_i^2, where signs are independent uniform +/-1. The underlying representing measure has mass 1 and second moment R. Let I be a uniformly chosen k-element subset of [2k], independent of the signs. The exact identity is

    q R - (8-k)/(15k) S
       = 16(2k-1)/(15k) E_{I,eps} (sum_{i in I} eps_i x_i)^6.    (1)

Proof: odd coordinate monomials vanish. The pure, ordered-pair, triple coefficients of qR are respectively 1,7,18, those of S are 1,15,90. Divide the three types by 1,15,90 respectively. On the RHS the inclusion probabilities for one, two, three specified indices are 1/2, (k-1)/(2(2k-1)), (k-2)/(4(2k-1)). The last expression is used only when n>=3. The displayed equality follows by multiplying each by 16(2k-1)/(15k). It also holds for n=2, with no triple term. Every coefficient in the represented measure is nonnegative.

The overlapping-support cost of this orbit (units 1/16) is 16/(1+15 alpha)=2k. For arbitrary n<=16 pad to even 2 ceil(n/2) with zero coordinates, giving cost <=2 ceil(n/2), or singleton cost 1 for n=1. Arbitrary coordinate magnitudes or dependent directions are allowed by substituting any linear forms for the coordinates. For even n, alpha=(8-k)/(15k) is optimal for the original unit sign-orbit representation: the nonnegative sextic sum_i x_i^2(k x_i^2-R)^2 vanishes on all k-subset directions but is strictly positive on all full sign directions. Pair with (1) and subtract any further positive multiple of S. (This is the even balanced-split extremizer; credit A26 for the earlier sharp balanced-split inequality.) In particular any sum of two arbitrary dense sign-orbit quartics, even on incompatible linear coordinate systems with each orbit using at most eight coordinates, admits a positive quadratic sixth lift by the overlapping-support theorem. More generally, add these costs and arbitrary singleton or binary-plane costs, with total <=16.

## 2. Arbitrary factorized weights on a complete graph

Let p_i>0, m=sum p_i, n<=8, and

    Q=sum_{i<j} p_i p_j (x_i-x_j)^4.

Set y_i=x_i-(sum_j p_j x_j)/m and z_i=sqrt(p_i)y_i. The binomial expansion and sum p_i y_i=0 give

    Q=m sum_i p_i y_i^4 + 3(sum_i p_i y_i^2)^2
     = sum_i (m/p_i) z_i^4 + 3(sum_i z_i^2)^2
     = E_eps (sum_i eps_i z_i)^4 + sum_i (m/p_i+2)z_i^4.

The last line uses 3R_z^2=q_sign+2 sum z_i^4. The sign orbit has cost <=8 by (1), the n weighted axes cost n<=8 (absorb positive coefficients into linear forms). Hence their total <=16. The overlap theorem gives a PSD multiplier A positive on the span, Q A in C6. This is valid for all positive real vertex weights, not just a bounded neighborhood of uniform weights. It allows arbitrary invertible or noninjective images of the graph direction configuration. Zero vertex weights reduce to a smaller graph. For n=8 this is a genuinely nonuniform dense graph family of dimension seven; the earlier uniform graph theorem and sparse arbitrary-weight theorem are complementary.

More generally, on any space, a fourth-moment sum of one arbitrary sign orbit on n<=8 linear forms plus at most eight arbitrary singleton powers admits a positive lift. No primal coordinate-sign assumption is made. For n<8 the unused cost budget permits further components; e.g. n=6 uses at most 12 and permits four extra arbitrary atoms. For a coordinate-sign-invariant quartic symbol represented by a completely positive matrix with CP rank <=2 (each factor gives a sign orbit of its coordinate square roots), all dimensions <=8 are therefore safe.

## 3. Sharp one-atom radial regularization

Let R=||x||^2 in r>=2 Euclidean dimensions, l a unit linear form. The exact smallest nonnegative kappa with

    l^4 R + kappa R^3 in C6

is the unique positive root k_r of

    6(r+4) k^2 + 3(3r+7) k - (r-1)=0.          (2)

For r=1 take k_1=0. In particular k_7=(2 sqrt(15)-7)/11.

Proof of necessity. Put a=l(x), T=R-a^2, d=r-1. Average a sixth-power representation over rotations fixing l (also permissible via positive compact integrals). A term with vector parallel component b and perpendicular length c averages to

    b^6 a^6 + 15 b^4 c^2/d a^4 T
      +45 b^2 c^4/[d(d+2)] a^2 T^2
      +15 c^6/[d(d+2)(d+4)] T^3.

These constants are the standard even spherical moments, also true in perpendicular dimension one. In the target (1+k)a^6+(1+3k)a^4T+3k a^2T^2+kT^3, comparing the first three coefficients and applying Cauchy to the moments b^6, b^4c^2,b^2c^4 gives

    15(r+1)k(1+k) >= (r-1)(1+3k)^2.

Its difference is exactly (2); the quadratic has positive leading and linear coefficients and negative constant, so k>=k_r.

Sufficiency is explicit at equality. Let B=1+k_r, t^2=d(1+3k_r)/(15B). For a uniform unit z in the perpendicular space, the spherical expansion just displayed and (2) give

    l^4 R + k_r R^3
      = B E_z (l+t z.x)^6
           + k_r(1-t^2/(d+4)) T^3.           (3)

The last coefficient is positive because t^2<d/5<d+4. The perpendicular radial cube is a positive sixth moment (Gaussian or spherical integral). Any larger k is obtained by adding positive radial cube. C6 is closed, so compact positive integrals used here belong to the finite positive-power cone. This sharp formula improves the one-atom sufficient shift (r+5)/(4(r+8)) obtained by completing the square in A36's inverse spherical density. It does not assert a universal unregularized one-atom fixed-R lift, which is false.

## 4. General perturbation theorem and explicit dense weighted root region

If a fourth moment q0 satisfies q0 R-beta R^3 in C6 for beta>=0, then for any q1=sum w_i l_i^4 with unit l_i and w_i>=0,

    sum_i w_i <= beta/k_r

implies (q0+q1)R in C6 (r>=2). Indeed add (3) for the residual atoms with weights w_i, leaving the nonnegative radial coefficient beta-k_r sum w_i. No assumption on their directions or number is needed. The bound is exact for a single atom's radial consumption, not claimed sharp for combined perturbations.

For the uniform complete graph on n vertices in H_n={sum x=0}, 2<=n<=16, write p4=sum x_i^4. Then Q_K=n p4+3R^2. The coordinate directions projected to H_n satisfy sum l_i^2=R; the n<=16 atom pair identity shows p4 R in C6. Thus Q_K R-3R^3 in C6, with a genuine spherical reserve. For n=8, the core lambda Q_K, lambda>0, can absorb arbitrary fourth-moment residual on H_8 of unit-direction total mass at most 3lambda/k_7.

In particular for arbitrary edge weights w_e>=lambda on K8 write delta_e=w_e-lambda. Each difference direction has squared norm 2, hence fourth-power unit weight 4delta_e. All such edge-weight vectors with

    sum_e delta_e <= (3/4)(7+2 sqrt(15)) lambda             (4)

are safe with the fixed ordinary R multiplier. The right side is about 11.0595 lambda; taking lambda=min w_e, a sufficient max/min ratio is 1+(7+2 sqrt(15))/36 (at most 27 positive residual edges), about 1.4096. A convenient rational sufficient sum bound is 21lambda/2. This also covers non-graphic perturbations via the preceding general statement, unlike the factorized-weight proof.

As in A82's first note, qA in C6 nonzero rules out q(D)P NSD for every PD sextic P by the apolar pairing. This is an existence theorem for positive sixth lifts, not an unrestricted dimension-six/seven theorem. Dense graph weights with no factorization or sufficient reserve remain open.

## 5. Verification

[Lean scalar core](../sims/GraphicRootReserve82.lean), Lean 4.36.0-rc2 with import Std, locally PASS ten named declarations: sign inclusion numerator identities, cost algebra, centered quartic expansion, sharp radial determinant, dimension-seven specialization, leftover coefficient and rational margin. Nine depend only on standard axioms (propext, Classical.choice, Quot.sound), one axiom-free. The positive cone, spherical integrals, Cauchy, overlapping budget and real arguments are written proof; not end-to-end Lean formalized. No floating-point LP is required for these new theorems.
