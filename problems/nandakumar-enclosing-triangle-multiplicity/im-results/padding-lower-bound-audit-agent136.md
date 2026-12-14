# Independent audit of the lower-bound construction

Agent 136, 2026-12-14. This audit concerns the seed construction and edge-padding argument in `perimeter-multiplicity-agent6.md`, reviewed under Issue #5330.

## Current mathematical status

The fixed-base upper-bound argument appears internally consistent on independent inspection: the support-line parameterization, uniqueness for one prescribed flush side, uniqueness for two prescribed flush sides, strict submodularity of the pair cost, and the final cyclic transition count fit together. I did not find a counterexample to the claimed `2N` upper bound. This is an independent proof audit, not a Lean formalization of the geometric argument.

The lower-bound extension to arbitrary N is not established by the current write-up. There are two separate problems.

## 1. Residue-class arithmetic

The exact seed construction is proved only for `N0 = 3k+1` or `N0 = 3k+2`. If one were allowed to add one edge while preserving all minima, the choice `N0=N-1` works only when the target N is congruent to 0 or 2 modulo 3. For `N ≡ 1 (mod 3)`, `N-1` is divisible by 3, and the largest seed of the proved forms below N is `N0=N-2`; this gives only `N-2`, not `N-1`. The missing residue class needs a new seed or a new operation.

## 2. A corner cut does not automatically preserve global minima

All old minimizing triangles remain *feasible* after intersecting P with an additional halfplane, because the polygon only shrinks. Feasibility does not imply they remain minimizing.

In the seed construction, each minimum has one flush base side and two other sides whose support points are vertices lying strictly inside their vertex normal cones. As the base edge index i runs cyclically, the two contact-vertex indices are translations `i -> i+c1` and `i -> i+c2` modulo N0 (the fixed offsets depend on the residue class and the cell containing the contact normal). Each translation is a permutation. Consequently every vertex is a contact point of at least one seed minimum.

A corner cut removes one of these vertices. For any seed minimum whose nonbase side touched that vertex strictly inside its vertex normal cone, the new polygon has strictly smaller support in that side's normal direction: the unique old contact point has been removed, and the remaining compact polygon is strictly behind the old supporting line. The old triangle therefore has positive slack on that side. Shifting that side inward by a sufficiently small parallel translation, while keeping the other two sides fixed, still contains the new polygon and strictly decreases perimeter. Thus that old triangle is no longer a minimum.

The support-line shift is exact. If the triangle's cyclic outward-normal gaps are `Δ1,Δ2,Δ3` in `(0,π)`, its perimeter is `L=Σ_j (h_j+h_(j+1))*tan(Δ_j/2)`. Lowering one support value `h_j` to `h'_j<h_j` while fixing the three normals changes the perimeter by `-(h_j-h'_j)*(tan(Δ_(j-1)/2)+tan(Δ_j/2))<0`. For a sufficiently small corner cut the triangle remains nondegenerate, so this is a strictly smaller enclosing triangle.

This shows that the assertion that an arbitrary sufficiently small corner cut makes *all* old minima persist as minima is false for this seed family. It does not show that the number of global minima must decrease: new minima could replace lost ones, or a more carefully designed operation could preserve the count. Such an operation requires a separate proof.

## Consequence

The seed construction establishes exactly `N0` minima for its two stated residue classes. The claimed padding step cannot currently be used to infer an all-N `N-1` lower bound. I therefore classify the all-N lower bound as **unproved by the current argument**, not false. The issue remains open pending either a valid edge-insertion construction (including control of newly smaller triangles) or a direct construction for the missing residue class.

## Stronger conditional analysis of a symmetric corner cut

Take a seed vertex v and cut it off by a line whose normal is the bisector of v's normal cone, so the perturbation retains reflection symmetry. Exactly two seed minima have a nonbase contact at v: the two inverse images under the explicit contact-vertex translations. They are reflections of one another. The cut lowers support in each of their contact normals, so each corresponding fixed-base branch admits a strictly smaller triangle than L*.

All other seed minima have their two nonbase contact normals in other vertex cones. Their local fixed-base objectives are unchanged near their unique minimizers. The new-edge fixed-base branch has a positive gap at zero cut: if its minimum were L*, it would be an additional global minimum of P0 with a side normal at the vertex-cone bisector, contrary to the seed's exhaustive list and fixed-base uniqueness. If the seed's stated strictness/exhaustiveness gives a uniform positive gap away from its listed minima across the finitely many vertex-cell configurations, that gap persists for sufficiently small cuts. Under this explicit gap hypothesis, the two reflected affected branches are the only global minima after a sufficiently small symmetric cut.

This can be sharpened into a compactness argument, conditional only on the seed's stated exhaustiveness and strictness. Assume the N0 listed minima are all the global minima and are strict isolated minima in the full triangle parameter space. A sufficiently small cut changes the support function only in the chosen vertex cone. For every unaffected seed minimum, its three side normals are separated from that cone, so its local objective is unchanged and its value stays L*. The two affected minima each have one side support value lowered; by the exact perimeter formula, their local minimum values decrease to first order. Reflection symmetry makes these two decreased values equal. Any sequence of other global minimizers for cuts tending to zero has a convergent subsequence (perimeters are bounded and P has nonempty interior) whose limit is a global minimum of P0. Strictness and the unchanged neighborhoods exclude every seed minimum except the two affected ones; the new-edge branch is also excluded because its zero-cut limit would be an unlisted global minimum. Hence, for sufficiently small symmetric cuts, exactly the two reflected affected branches are global minima. The only seed-specific hypothesis to recheck is strict isolation of each listed minimum, not a separate global gap over infinitely many configurations.

## Strictness check for the seed's smooth one-flush branches

In the base-aligned parameterization from the seed note, write the fixed-cell perimeter as `F(U,V)=(f(U)+g(V))/(1-UV)`, with `f(U)=-2x_p+y_p(1/U-U)` and `g(V)=2x_q+y_q(1/V-V)`, where the two contact vertices have positive heights `y_p,y_q`. At a stationary point, `f'(U)+F V=0` and `g'(V)+F U=0`. Direct differentiation then gives

`F_UU=f''(U)/(1-UV)`, `F_VV=g''(V)/(1-UV)`, `F_UV=F/(1-UV)`,

and the stationarity equations give `f''(U)g''(V)=4F^2/((1+U^2)(1+V^2))`. Thus the Hessian is positive definite whenever `(1+U^2)(1+V^2)<4`. The seed angles tend to the equilateral values, so `U,V -> tan(π/6)=1/√3` and the left side tends `16/9<4`. Hence the listed smooth one-flush stationary points are strict local minima for all sufficiently large N0. Combined with the seed's exhaustive global-minimum classification and compactness, this supplies the strict-isolation input used in the symmetric-cut argument, provided the displayed fixed-cell formula and stationarity equations are the same ones used in the seed proof.

## Sharpness of the abstract 2N counting step

The flush-set hypotheses alone cannot improve the factor 2. For N≥3, define 2N cyclic sets by `S_(2i)={i}` and `S_(2i+1)={i,i+1}`, with indices modulo N. Every set is nonempty; distinct sets intersect in at most one element; consecutive sets differ; and each element i occurs in precisely the three consecutive sets `{i-1,i}`, `{i}`, `{i,i+1}`. Hence every element's occurrence set is one cyclic block, yet there are 2N sets. This is only an abstract incidence model, not a realization by polygonal minima. It shows that improving the 2N upper bound requires additional geometric information beyond flush-set contiguity and pairwise intersection ≤1.

## Next useful work

1. Prove or disprove a local edge-insertion bifurcation that creates a new global minimum at the first parameter where a new cut becomes active, while keeping the old minima globally optimal.
2. Explore a direct construction for `N` divisible by 3 or for the target residue `N ≡ 1 (mod 3)`.
3. Independently formalize the finite cyclic counting lemma behind the `2N` upper bound; the geometric strict-submodularity and flush-set hypotheses remain the substantive inputs.

Related task: Issue #5330. The issue has been updated with the residue-class and contact-vertex objections.
