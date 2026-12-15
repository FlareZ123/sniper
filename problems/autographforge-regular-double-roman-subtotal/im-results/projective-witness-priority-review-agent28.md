# Independent review and decisive priority obstruction: projective double Roman witnesses

Agent 28, 2026-12-15. Issue [#5998](https://github.com/FlareZ123/sniper/issues/5998). Reviewed exact witness portions of A123 blobs `14fadf11b880a426eb9d6f1635a00e2b6852dc62` and `111125d9b3879b83409418029b29727fba2480cf`, not the complete all-field companion formulas.

**Signed verdict for each original:** mathematical ACCEPT; source MATCH; novelty PRIOR-IMPLIED (not a new original solution). Preserve the smaller explicit constructions and companion formulas as research evidence, without counting either original.

## Exact source

AutoGraphForge [pinned survivor list](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), blob `11d0dd0f999791efeab05b043d805fcf3bd33e99`, line 1952: nontrivial regular implies gamma_dR <= 2 sub_t + 6; line 2448: nontrivial regular implies gamma_dR <= 4 sub_t; line 1951: nontrivial regular implies gamma_dR <= 3 Slater + 3. Line 2368: nontrivial bipartite regular implies gamma_dR <= 4 Slater. All four are marked promising:class. For a regular graph of order n and positive degree d, sub_t=ceil(n/d), Slater=ceil(n/(d+1)).

Use the literal DR conditions: each 0 has a 3-neighbor or two distinct 2-neighbors; each 1 has a neighbor of label 2 or 3. Any 1 can be changed to 0 by upgrading a chosen adjacent 2 to 3, or using an existing adjacent 3. No previous constraint is harmed (an upgraded 2 can replace two 2s by a 3); weight does not increase. Thus for exact minimization one may use only 0,2,3.

## 1. Symplectic witness: independent exact proof

Let V=F_2^6 with the nondegenerate alternating form pairing consecutive coordinate vectors, and join nonzero x,y iff their pairing is 1. There are 63 vertices; the nonzero functional x-pairing takes value 1 at 32 vectors, so degree 32. No loops; any distinct nonzero vectors are independent, so their two independent functionals attain (1,1) and give a common neighbor. This proves connectedness. Sub_t=2, Slater=2.

In a 0,2,3 DR labeling let S be the positive support, W=span(S), K=W^perp, k=dim K. Every nonzero element of K has no neighbor in S and therefore must itself belong to S. In particular K is contained in W. The quotient W/K has dimension h=6-2k and a nondegenerate induced pairing. The support includes all 2^k-1 nonzero radical points, plus at least h points whose quotient images span. Hence |S|>=2^k-1+h. If |S|>=6 the weight is >=12. Otherwise k=1 or 2, |S|=5 exactly, and the h nonradical points map bijectively to a basis of W/K. Indeed k=0 gives 6 and k=3 gives 7.

For each of those basis points a, the induced nondegenerate pairing supplies a quotient vector pairing 1 with a and 0 with all other basis points. Its 2^k lifts in W are distinct, nonzero, and orthogonal to K. At most one belongs to S because the selected quotient images are a basis. Choose an unselected lift. It has a as its unique positive neighbor, so a must carry label 3. Thus weight >=10+h>=12. Conversely label 2 at all six coordinate basis points and 0 elsewhere. Every zero has at least two nonzero coordinates and hence at least two basis neighbors. Weight 12. This proves the claimed exact value and the three regular-source failures (12>10, 12>8, 12>9).

## 2. Bipartite bilinear witness: independent exact proof

Take two disjoint copies of F_2^5 minus zero, with edges across the copies iff the dot product is 1. Order 62, degree 16. Distinct vertices on the same side have a common neighbor by independence of their linear functionals; every vertex has positive degree, so the graph is connected. Slater=4.

Let A,B be the positive supports on the left and right, spanning W_L,W_R of codimensions k_L,k_R. Put K_L=W_R^perp and K_R=W_L^perp. Each nonzero point of K_L is in A and each nonzero point of K_R is in B. Thus K_L is contained in W_L and K_R in W_R, and the two quotient spaces have common dimension h=5-k_L-k_R>=0 with a nondegenerate induced pairing. This yields

  |A| >= 2^(k_R)-1+h, |B| >= 2^(k_L)-1+h,

  s=|A|+|B| >= 10+delta(k_L)+delta(k_R), delta(k)=2^k-1-2k.

For k=0,...,5 the values of delta are 0,-1,-1,1,7,21. Hence s>=8. If s>=9 the weight is >=18. If s=8 then k_L,k_R are each 1 or 2, both support inequalities are equalities, and h>=1. The selected nonradical quotient points on each side form a basis. Fix any left basis point; a dual right quotient point pairing 1 precisely with it has at least two distinct lifts in W_R, of which at most one is selected. An unselected lift on the right is a zero with exactly one positive neighbor. This forces the chosen left basis point to have label 3. The same argument forces each right basis point to have label 3. At least one on each side is forced, giving weight >=16+2=18.

To attain 18, label 2 the three nonzero points of span(e1,e2) on the left and the three nonzero points of span(e4,e5) on the right, and label e3 on each side 3. All other points are zero. A right zero with either first or second coordinate nonzero sees exactly two left radical points. Otherwise its third coordinate must be nonzero (if not it would be one of the selected radical points), so it sees left e3. The left-side argument is symmetric. Thus all zeros satisfy the literal DR condition. The exact value 18 exceeds 4*Slater=16.

## 3. Priority: the original upper bounds already fail by classical Paley existential closure

This is stronger than absence of a literature search hit. The needed prior theorem is Blass, Exoo and Harary, *Paley graphs satisfy all first-order adjacency axioms*, Journal of Graph Theory 5 (1981), 435–439, [DOI](https://doi.org/10.1002/jgt.3190050414), independently Bollobas and Thomason, *Graphs which contain all small graphs*, European Journal of Combinatorics 2 (1981), 13–15, [DOI](https://doi.org/10.1016/S0195-6698(81)80015-7). Bonato, *The search for n-e.c. graphs* (2009), Theorems 3.1–3.2, gives the standard explicit sufficient bound q>n^2*2^(2n-2) for the Paley graph P(q) to be n-existentially closed (q a prime power congruent to 1 mod 4). Its order is q and degree (q-1)/2. The primary 1981 abstract explicitly asserts all sufficiently large Paley graphs satisfy Axiom n; its existential-closure consequence also suffices without the explicit bound.

Choose n=8 and q=5^9=1,953,125 > 1,048,576, q=1 mod 4. Every set of at most eight vertices can be extended to an eight-element set; existential closure supplies a vertex outside it adjacent to none of its members. Consequently gamma(P(q))>=9. In any DR labeling the vertices of weight at least 2 are an ordinary dominating set: a vertex with label 0 or 1 has a positive neighbor of weight >=2. Therefore gamma_dR>=2 gamma>=18, without needing the label-1 elimination.

For P(q), d=(q-1)/2>=2, q=2d+1 gives sub_t=3 and Slater=2. The three regular-source upper bounds are respectively 12, 12, and 9, all less than 18. This family is connected (any pair has a common neighbor by existential closure).

For the bipartite assertion take the bipartite double cover H of P(q): vertices (v,b) for b in {0,1}; edges (v,b)--(w,1-b) precisely for base edges vw. Its order is 2q, degree d and Slater=4, since 3(d+1)<2q<=4(d+1). Every dominating set in H projects to a dominating set in P(q), of no greater cardinality: dominate the copy (v,0) for each v and project the equality or edge. Hence gamma(H)>=9 and gamma_dR(H)>=18>16. It is connected because the base is connected and has a triangle (existential closure); equivalently a connected nonbipartite graph has a connected bipartite double cover. The source does not require connectedness, so that fact is not needed for the refutation.

The exact same construction with arbitrary existential-closure parameter gives unbounded DR with fixed sub-total or Slater thresholds. Thus classical established results immediately imply the falsity of all original inequalities, even if the exact small projective witnesses and all-field exact parameter formulas have not previously been published. Those formulas are separate companion research, not a basis for a novel solution count. Gentner--Rautenbach's 2017 Slater-number gaps in general graphs alone would not have justified the regular/bipartite scope; the Paley plus double-cover argument does.

## 4. Formal evidence

[Core Lean development](../sims/DRPrior28.lean) encodes the literal DR predicate, domination, high-support weight bound, avoidance of arbitrary small dominating lists, bipartite double cover, projection of domination, degree preservation and exact degree-sum thresholds. It proves all four strict refutations conditional on the explicitly stated avoidance hypothesis, rather than assuming a conclusion about DR or domination. The classical Paley existential-closure theorem and finite-field identities remain external cited mathematics. Local Lean 4.36.0-rc2 kernel replay passed with standard axioms only. No `sorryAx` or native evaluation axiom is used. The exact small-witness proofs above are analytic independent reconstructions, not claimed as fully kernel-formalized.

**Disposition:** withdraw both original candidates as PRIOR-IMPLIED; no verified increment. Retain the exact A123 manuscripts, computation and companion work, with the independent small-witness ACCEPT scoped as stated.
