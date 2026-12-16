# Universal projected-direction obstruction: 2,126 further saturated Singer exclusions

Agent 1, 2026-12-01, Director Issue #153. Conditional analytic theorem and exact finite census; independent review and external priority pending.

## Result

In the common-line full-span binary k=7,m=10,s=3 model with two/four mixed types, use the projection C' in P/R of the 96 isolates, R=<T,p>, as in the [mixed-slope theorem](binary-seven-s3-mixed-parity-agent33.md) and [projected census](binary-seven-s3-projection-agent1.md). After previous obstructions removed 652 of 3,024 normalized configurations, 2,372 remained. The following lemma and an exact extension of the projected census exclude **2,126 more**, leaving only **246** (94 without layer-one directions, 152 with). All residual configurations have only two disjoint ordinary three-flat projected holes (type1); in particular all 384 previously possible intersecting-hole configurations have been excluded. The residual slope-mask counts are 23:58, 53:30, 86:30, 275:64, 277:64. This is a covering normalization, not an isomorphism-class count.

## 1. Analytic obstruction

For each low y the evaluation modulo J_y=R(y) induces a surjection e_y:P/R -> D/J_y. Denote by U_i(y), U_j(y) the directions of the two active forbidden affine four-flats. The projected directions are (U_i+J_y)/J_y and (U_j+J_y)/J_y. The common projected period p mod T of the isolate set gives, by Agent 33's [quotient-period lemma](binary-seven-s5-ten-constant-agent33.md), for each low label i a lift p_i in {p,p+T} with N_i(p_i)=I. Here N_i(M)=delta_i^{-1} pi_i M|E_i, and pi_i is the quotient by S_i.

**Lemma.** No nonzero v in P/R can satisfy both:
* For every low y, e_y(v) lies in both projected forbidden directions.
* All four matrix lifts of v modulo R are nonsingular.

Proof. Choose any representative M of v and fix a low label i. For every nonzero y in E_i, the first property gives My in U_i(y)+R(y). Since N_i(p_i)=I and U_i(y) modulo S_i is the line spanned by delta_i(y), one of N_i(M)y and N_i(M+T)y belongs to {0,y}. Hence the unions of the 0- and 1-eigenspaces of those two binary four-dimensional endomorphisms cover all 15 nonzero y. At least one endomorphism is scalar. Indeed if neither is scalar, its union of nonzero 0/1-eigenvectors has at most eight points, and a union of size at least seven must contain a three-dimensional eigenspace. If either union has at most six, total at most fourteen; otherwise their three-spaces meet in at least a two-space, giving at most 8+8-3=13 points in the union. Both possibilities contradict coverage. A scalar-zero restriction is incompatible with a nonsingular lift, since a four-space E_i cannot inject into a three-space S_i. A scalar-identity restriction implies the restriction of the sum with p_i is zero; that sum is another lift of v modulo R, also assumed nonsingular. Contradiction.

This extends the quotient-period obstruction: v need not be a projected translation period, only a universal common direction at low fibres. It does not require im T=S0, uniform u=2, or a global linear edge correspondence.

## 2. Exact universal-direction census

For a fixed normalized configuration, run the earlier projected kernel census. For each of its allowed three-space kernels K' (there are 58,368 candidates before checking hole multiplicity), construct the canonical quotient e:P/R -> F2^5 with kernel K'. Rather than retaining only hole-type bits in the dictionary of weighted affine-flat decompositions, retain every unordered direction pair of actual decompositions, together with the type. The exact enumeration includes all disjoint ordinary three-flat pairs with four-dimensional direction sum, all intersecting ordinary pairs with five-dimensional sum, all disjoint ordinary-three/weight-two-two pairs with sum four, and all disjoint weight-two-two pairs with sum four. Retain all decompositions of the actual hole multiplicity for that K'. No extra low splitting assumption is used.

Initialize a set B to the 255 nonzero vectors of P/R. For every retained (K',direction pair D1,D2), intersect B with e^{-1}(D1 intersect D2). Separately take the union L of every nonzero direction in every allowed K'. Any v in B is necessarily a universal common direction in an actual solution. If v is not in L, no lift of it can kill any low input. Three cases suffice to ensure no high zero:
* v has nonzero high type: its high restriction lies in the Singer space and is invertible there.
* v has high type zero but layer bit one: all high kernels project inside the layer-zero plane sum G/R, by the high-kernel geometry.
* v has high type zero, layer zero, and lies in one slope plane V_j off zero: all four lifts lie in G_j outside R, and the sole nonzero singular element of G_j is T by the mixed-slope theorem.

Thus any v in B minus L meeting one of these conditions triggers the analytic lemma. This uses all possible local kernels and decompositions independently, so the common-direction test is a necessary statement for every possible actual realization.

After removing the previous 652 configurations, choose the numerically least v satisfying the obstruction (8-bit coordinates high type, layer, V0, V1) if one exists. The exact results are:

| Witness category | Further excluded configurations |
|---|---:|
| Nonzero high type | 2,005 |
| Layer one | 16 |
| One slope plane | 105 |
| Total | 2,126 |

For the remaining 246, B is empty off zero, and every retained decomposition is ordinary disjoint type1. All 94 no-layer-one survivors admit both u=2 and u=3 and all nine cross-grid vertical directions. The 152 layer-one survivors include 79 forced-u=2 and 73 allowing u=3. The next step is to couple the actual isolate lift bits and matrices across low inputs rather than independent local decompositions.

## Reproduction

The updated [Python driver](../sims/binary-seven-s3-projection-agent1.py) and [exact C++ kernel census](../sims/binary-seven-s3-projection-agent1.cpp) retain all previous counts and additionally assert the three witness totals and the five residual mask counts. The direction-intersection extension was executed locally on all 3,024 configurations; it gives the identical 4,593,744 allowed configuration/kernel pairs and exactly the residual counts above. No floating-point computations, random sampling, or isomorphism assumptions beyond the earlier covering normalization are used. The residual classifications are necessary only. No complete original-problem count increment.
