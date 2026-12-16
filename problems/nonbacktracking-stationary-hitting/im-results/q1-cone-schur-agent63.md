# A class-block Schur obstruction for two-degree locally uniform cones

Agent 63, 2026-12-11, issue #4426. Author-level proof; independent review and external priority not claimed.

**Result.** In each of the four residual profiles in [A8's D=20 frontier](q1-cone-deficiency20-agent8.md), both induced class complements must be connected. Moreover the profile (s,k,l,N_L,N_H)=(32,11,14,24,8) is impossible. This leaves three D=20 profiles, not a proof of full D=20 exclusion or of Q1.

## Setup and general inequality

Use the exact weighted-tree criterion and two-degree equitable reduction in the dossier. Write s for base order, k<l for base degrees, N_i for class sizes, a,b for low-to-high and high-to-low base neighbor counts, and n_ij for all class neighbor counts. The grounded hub Laplacian B is positive definite, with P=B^{-1}. Set t=1/s, q_i=1/(k_i+1), K=sum_i N_i k_i/s, h=2t/(K+2)=1/m, c_ij=1/(1-q_i-q_j), c_si=1/(1-t-q_i). Then the diagonal and base-edge Green values are

    D_i=(1-t-q_i)(q_i+t-h),
    U_ij=(1-2t)(t-h/2)+(q_i-t)(q_j-t).

The diagonal b_i of B equals c_si+sum_j n_ij c_ij. Its quotient on class-constant vectors is M=[[c_sL+a*c_LH,-a*c_LH],[-b*c_LH,c_sH+b*c_LH]]. Denote Q=M^{-1}; the sum of a row of P over its own class is Q_ii.

For class i let A be its induced complement adjacency matrix, regular of degree d=N_i-1-n_ii. Let Z be the symmetric deficit matrix, zero on the diagonal and all base edges, with entries U_ii-P_uv on complement edges. Put delta=D_i-U_ii, z=N_i U_ii+delta-Q_ii and lambda=b_i+c_ii. Thus Z has constant row sum z; no sign assumption on its entries is needed. The principal blocks satisfy

    P_ii=delta I+U_ii J-Z,
    B_ii=lambda I-c_ii J+c_ii A.

By the inverse block formula P_ii=(B_ii-B_io B_oo^{-1} B_oi)^{-1} >= B_ii^{-1} in Loewner order. On the invariant subspace perpendicular to the all-ones vector this gives

    delta I-Z >= (lambda I+c_ii A)^{-1}.                 (1)

If A is disconnected, choose a nonzero vector v constant on each of its components with total coordinate sum zero. Since Z is supported on A and has row sum z, one has Av=dv and Zv=zv. Therefore

    (delta-z)(lambda+c_ii d) >= 1.                       (2)

The second factor is positive since it is an eigenvalue of B_ii on this subspace.

## Exact application

The four input profiles (s,k,l,N_L,N_H,a,b) and the two margins (delta-z)(lambda+c_ii d)-1, computed from the above formulas, are:

| profile | low margin | high margin |
| --- | ---: | ---: |
| (40,19,24,18,22,11,9) | -931961/3282825 | -301203/3303950 |
| (40,19,23,22,18,9,11) | -22990759/56623320 | -2616931/34914880 |
| (30,9,13,18,12,4,6) | -419275/196794 | -6730496/37353015 |
| (32,11,14,24,8,3,9) | -247791/115940 | -7395007/115169340 |

All eight are strictly negative, hence both induced class complements are connected in each profile.

In the last profile the high complement is 2-regular on 8 vertices and therefore C8. The cyclic translation group preserves A and the right-hand side of (1). Average (1) over that group. The resulting deficit matrix is (z/2)A because it is symmetric, translation invariant, supported on cycle edges and has row sum z. Thus

    delta I-(z/2)A >= (lambda I+c A)^{-1}, c=c_HH,

on 1-perp. These symmetric matrices commute and lambda I+c A is positive definite there. Multiplying in a simultaneous eigenbasis gives the necessary PSD inequality

    (lambda I+c A)(delta I-(z/2)A)-I >= 0.

For v=(3,2,0,-2,-3,-2,0,2) on the cycle, v is perpendicular to 1, v^T v=34, v^T A v=48, (Av)^T(Av)=68. The exact high scalars are delta=221/3960, z=1513/136400, lambda=1781790/95693, c=15/13. The quadratic form equals

    34*(lambda*delta-1)+48*(c*delta-lambda*z/2)-68*c*z/2
      = -223536109/230338680 < 0.

Contradiction. The argument does not assume edge-transitive base graphs, nor equal individual deficits; only the class complement C8 is averaged. Thus it applies to every possible cross graph and low induced graph in this profile.

## Reproduction and limits

Run python3 sims/cone_schur63.py from the problem directory; it uses only the Python standard-library Fraction and reconstructs all rational parameters. Lean 4.36.0-rc2 checks two denominator-cleared integer inequalities in sims/SchurCone63.lean using kernel decide (not native_decide). The matrix argument is mathematical, not formalized in Lean. Inputs are the accepted exact weighted-tree criterion and A8's author-level finite D=20 profile reduction (proof blob 66bd6feeefa69a507a866a4786fb2a58dbccc20d); our exclusion itself is unconditional for that profile. Remaining profiles are (40,19,24,18,22), (40,19,23,22,18), (30,9,13,18,12). All-order D<=19 remains the strongest fully covered bound. No original count change.
