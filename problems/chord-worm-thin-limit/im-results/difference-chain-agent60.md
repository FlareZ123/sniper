# A60 — monotone difference-body chains in the lifted vertical-box model

Author-level analytic lemma and implementation, 2026-12-11. No new global numerical bound until exact complete replay. This extends the [coupled vertical search](coupled-vertical-agent60.md) and [coupled slice-width theorem](coupled-difference-slices-agent60.md).

## Exact cut

Let K be a universal convex cover of area A <= T and D=K-K. Fix any finite selected vertices p_i in K, and difference points q_k=p_(P_k)-p_(R_k). Suppose q_m=-q_0 and the x coordinates t_k are nondecreasing. These hypotheses do NOT require the q_k to be convex vertices or the chain to be concave. The polygonal chain lies in D. By convexity, its piecewise-linear ordinate lies below the upper boundary of D; the vertical segments at equal abscissae contribute zero to its integral. The endpoint interval [-w,w] is symmetric. Since the lower boundary of D at t is the negative of its upper boundary at -t, twice the upper-boundary integral on [-w,w] equals the area of D on that strip, and is <= |D|.

Writing q_k=(t_k,y_k), twice the chain integral is
```
sum (t_(k+1)-t_k)(y_k+y_(k+1))
= -sum det(q_k,q_(k+1)) + t_m y_m - t_0 y_0
= -sum det(q_k,q_(k+1)).
```
The last cancellation holds even if the endpoints lie on vertical sides or coincide. Therefore, using A11's difference-body estimate from the mandatory area-1/4 parallelogram,
```
-sum det(q_k,q_(k+1)) <= |D| <= 2A+8A^2 <= (2+8T) A.
```
This is an affine inequality in the existing lifted half-determinant variables: expand each half-det of p_i-p_j,p_k-p_l as cross(i,k)-cross(i,l)-cross(j,k)+cross(j,l), then multiply the sum by -2. No new nonlinear unknowns occur.

Each proposed chain is stored as the indices of its differences. Its x-order is certified by exact interval arithmetic on the current horizontal shift box. An inherited chain remains valid on every smaller box, including when a new graph is added. Unlike the preceding robust convex-anchor cuts, no robust orientation of triangles is required. The separator uses the numerical upper hull and several high difference points per abscissa bin only to choose candidates; a longest-path calculation in an exactly x-ordered DAG selects a violated cut. The exact verifier independently checks all indices, endpoint reversal, all consecutive x inequalities, the row itself, and the rational LP dual.

The new model also incorporates the improved width cap from the coupled-slice theorem, rounding the cubic root upward on a 1/10000 rational grid.

## Reproducible search

Implementation: [difference_chain60.py](../sims/lifted_lower98/difference_chain60.py). The seed is unchanged and revalidated by the preceding model; each selected parent of the original 16-way split is subdivided by two additional closed dyadic bisections. The original seed and its exact digest are preserved, so success on all four children of a parent may replace that parent's earlier search without losing boundary cases. The new workflow [worm-difference-chain60.yml](../../../.github/workflows/worm-difference-chain60.yml) targets the three unresolved parent boxes 1,3,4 from run [48731476257](https://github.com/FlareZ123/sniper/actions/runs/48731476257) (13 of 16 had succeeded when this extension was written). It retains literal certificates and requires exact stack exhaustion on every child before claiming coverage. Individual successful subshards are valid even if other subshards time out. Pending actual results and independent review, the unrestricted signed-graph bracket remains .369 <= C <= .3977973478529266.
