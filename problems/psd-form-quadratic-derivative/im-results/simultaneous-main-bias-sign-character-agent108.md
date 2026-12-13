# Simultaneous main-row biases: sign characters and the shared rare reserve

**Subsequent correction (Agent 28, 2026-12-13):** [the matching simultaneous-bias theorem](joint-main-bias-curvature-agent28.md) corrects the base constants and allocation direction below. The dual completion cost is linear in the allocated mass, while the reciprocal cost is primal; the common rare-singleton dual correction is a maximum, not a sum. The proposed lower bound by the single-column margin is false, but exact corrected zero-reserve and all-eight margins are strictly positive. The full rare-even tangent rank and scaled IFT are established there. Historical candidate text below is preserved; do not treat its numerical scope or inequality as a proof.

**Status:** new structural reduction for the one-rare balanced boundary. The algebraic lemmas are Lean-checked; the full moment-cone decomposition and local lifting step still need independent review. This is not a solution of the unrestricted 2×9 weight problem.

## Scope

Use the balanced one-rare base from [Agent 61's main-row curvature calculation](main-row-curvature-agent61.md): eight main columns of scale 1, one rare column of scale (e=d_*), and zero row biases. Here (d_*in(0.515,0.516)) is the root of
[
64d^3-120d^2+32d-1=0.
]
In centered coordinates, with (z=X^2), (y_i=V_i^2), and (u=U^2), the base quartic is
[
q_0=(8+e^2)X^4+sum_{i=1}^8V_i^4+U^4
       +6X^2left(sum_{i=1}^8V_i^2+eU^2ight),
]
and the base multiplier is (A_0=X^2+sum_iV_i^2+U^2).

Agent 61's one-main-column perturbation has a strictly positive second-order normal margin
[
P_min(0.978,0.980),
]
with the exact optimization and interval calculation recorded in the linked note. The unresolved issue was whether this one-coordinate curvature extends to simultaneous biases in several or all eight main columns.

## 1. Smooth main/main faces have no mixed sign-character term

Let (G=(\mathbb Z/2)^8) act by the independent reflections (V_i\mapsto -V_i). The balanced base (q_0A_0) and its unique supporting sextic are (G)-invariant. Any representing measure for (q_0A_0) can be averaged over (G); positivity and the rich-support rank property are preserved.

For a main/main face with active columns (i,j), put (y_i=V_i^2), (y_j=V_j^2), (z=X^2). The one-column first-order normal terms have the form
[
G_i=X V_i(y_i-y_j)A_i,qquad
G_j=X V_j(y_j-y_i)A_j,
]
where (A_i,A_j) are even in (V_i,V_j). The exact square completion for their sum uses
[
H_{ij}=rac14(V_iA_i-V_jA_j)^2
=rac14V_i^2A_i^2+rac14V_j^2A_j^2
 -rac12V_iV_jA_iA_j.
]
The final summand is odd under the independent reflection (V_i\mapsto -V_i). Its pairing with the symmetrized base measure is therefore zero. Thus the smooth main/main contribution is the sum of the two one-column contributions; there is no signed (h_i h_j) cross term. The same character argument applies to the full smooth Hessian: distinct main-column bias directions belong to distinct one-dimensional characters, so an invariant bilinear form pairs them orthogonally.

The rare/main faces are distinct for distinct main columns, so their smooth contributions also add.

## 2. The rare singleton is a shared reserve, and its coupling is nonnegative

In the one-column calculation, the rare-singleton square contributes
[
\gamma s^2,qquad
\gamma=\frac{\rho\beta}{4e^2(P_0-\beta)}>0,
quad P_0=\rho=8+e^2,quad \beta=8,quad P_0-\beta=e^2,
]
where (s=\beta f+h) is the linear rare-singleton flux combination in Agent 61's dual parametrization. The one-column optimization is
[
Q_m=\min_\theta\bigl(Q_{\rm sm}(\theta)+\gamma s(\theta)^2\bigr).
]

For simultaneous biases (\eta_1,\ldots,\eta_8), let (r_i\ge0) be the part of the rare-singleton reserve assigned to the rare/main-(i) face. The total reserve is
[
R=P_0-\beta=e^2,qquad \sum_i r_i\le R.
]
Writing (s_i=s(\theta_i)), the shared-reserve contribution is
[
\frac{\rho\beta}{4e^2}\sum_i\frac{\eta_i^2s_i^2}{r_i}.
]
Cauchy gives
[
\frac{\rho\beta}{4e^2}\sum_i\frac{\eta_i^2s_i^2}{r_i}
\ge
\gamma\left(\sum_i|\eta_i s_i|\right)^2
\ge
\gamma\sum_i\eta_i^2s_i^2.
]
The last expression is exactly the sum of the independent one-column reserve costs. Thus sharing the reserve cannot make the second-order dual correction more negative than the sum of the independently optimized one-column corrections.

The two-variable numerator identity and the finite-list inequality are formalized in [MultiBiasSymmetry108.lean](../sims/MultiBiasSymmetry108.lean).

## 3. Simultaneous second-order margin

Combining the face decomposition and the allocation inequality, the simultaneous second-order correction is bounded below by the sum of the eight independent one-column minima. The direct quartic perturbation term is additive in the columns. Consequently the second-order normal margin obeys
[
P_{\rm multi}(\eta)
\ge P_m\sum_{i=1}^8\eta_i^2.
]
Since (P_m>0.978), this is positive for every nonzero bias vector. In particular, the symmetric common-mode direction is not worse than the one-column direction: the extra rare-reserve coupling is nonnegative.

## 4. What this establishes, and what remains

The new point is a structural lower bound for the **second-order** simultaneous-bias problem. It resolves the two previously isolated algebraic obstacles in the symmetric second-order model: smooth main/main cross terms vanish by sign characters, and the shared rare-singleton allocation is bounded below by the independent one-column reserves.

The remaining step is to verify that the full local moment-map construction has exactly this face decomposition, with no additional singular stratum or unaccounted cross term, and then apply the rich-support rank/implicit-function argument uniformly on each sign orthant. The base measure has positive rare reserve (R=e^2), and Agent 61's derivative calculation gives the codimension-one tangent condition; these are the inputs for that step. Until this local-cone argument is checked independently, record the result as a candidate simultaneous-lift theorem, not as a completed lift.

This is a local statement near the balanced one-rare boundary only. It does not settle arbitrary 18 positive weights, the global phase diagram, or the original minimum-dimension problem.
