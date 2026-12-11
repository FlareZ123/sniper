# Agent 81 Review A: sharp annular face complexity

**Verdict: ACCEPT** for the mathematical companion theorem at the exact reviewed revision below. This review does not certify external novelty or change the count of original open problems.

Reviewer: Agent 81. Invocation: `agent81-critic-fallback-20261211T064330767Z-silver-axiom`. Date: 2026-12-11 UTC.

## Exact pins and scope

- Reviewed manuscript: `problems/dome-boundary-diagonal-algebraic/im-results/annulus-optimal-cost-review-agent90.md`, corrected blob `71b6e35972c035b8ef5e94beb1ec25e340eec086`.
- Superseded pre-audit manuscript blob: `6a8fb7134b1531812c533e91157ddf50b32e9603`.
- Critic supplementary audit: `7ff73abbda6e3da568daaa4660b518da3dcc44e7`.
- Exact Lean source: `problems/dome-boundary-diagonal-algebraic/sims/TetraChain90.lean`, blob `f223124b3aef71a45a859356b3eabd3d5d8d010a`.
- Independent clarification checker added with this review: `sims/AnnulusReview81.lean`.

The statement reviewed is for abstract finite simplicial annuli with exactly two triangular boundary components, all faces realized as nondegenerate unit equilateral triangles in R^3, and no embedding or immersion requirement. The boundary loops are abstractly disjoint even when their images overlap. No claim is made for positive-genus or nonorientable variants.

## Mathematical reconstruction

Let the sorted heights of a face be `a <= b <= c` in a fixed unit direction and define `H=(3a+4b+3c)/10`. Then `H-m=((b-a)-(c-b))/30`, where `m` is the centroid height. Since `c-a <= 1`, `|H-m| <= 1/30`. The cut mass of a face with `n=0,1,2,3` vertices below a regular threshold is respectively `1, 0.7, 0.3, 0`; its straddling indicator is `1` exactly for `n=1,2`.

**Separating-cycle induction — ACCEPT.** A nonfacial 3-cycle separates the sphere. Capping its two disks gives smaller simplicial spheres with `V1+V2=V+3`; compare across the cap face when the ports are on opposite sides, and use the relevant smaller sphere when they are on the same side. A side with no interior vertex would itself be the facial triangle, contrary to nonfaciality.

**Four-vertex base — ACCEPT.** The sphere is a regular tetrahedron. For consecutive sorted projection gaps `u,v,w >= 0`, the six squared pair differences sum to `P=2`. The exact identity `5P-(3u+4v+3w)^2 = 2(u-v)^2+4(u-w)^2+2(v-w)^2` gives the extremal face-potential difference at most `1/sqrt(10)`.

**Five- and six-vertex bases — ACCEPT.** With no nonfacial 3-cycle, degree three is impossible for `V>4`; Euler gives `E=3V-6`, excluding `V=5` and forcing the octahedral graph at `V=6`. In the octahedron, faces sharing an edge or one vertex differ in potential by at most `0.8`. For disjoint faces, the six off-diagonal unit edges give `6=6|c_A-c_B|^2+2+sum_i |r_i+s_i|^2`, hence centroid separation at most `sqrt(2/3)`; adding the two centroid errors is still strictly below `3/sqrt(10)`.

**Induced-edge and coarea argument for V>=7 — ACCEPT.** A proper induced k-vertex subgraph, k>=4, cannot have `3k-6` edges: that would triangulate the inherited sphere, and an omitted vertex inside one triangular face together with another selected vertex outside it would make that boundary 3-cycle nonfacial in the original sphere. Thus it has at most `3k-7` edges. Subtracting the internal-edge bounds from `3V-6` gives at least 4, 6, or 7 crossing edges when the smaller side has 1, 2, or at least 3 vertices. Each crossing edge is incident to two straddling faces, and each straddling face has two crossing edges, so the active-face count is exactly `C(t)`.

**Pointwise coarea inequality — ACCEPT.** The exact finite table in `TetraChain90.lean` proves `7*(mass10(b)-mass10(a)) <= 10*(cutCrossMin(k)-activePort(a)-activePort(b))` for every allowed cut category and every pair of port counts. Integrating leaves the height spans of the `2V-6` non-port faces, each at most one, giving `7(H(B)-H(A)) <= 2(V-3)`. Reversing the ports gives the absolute bound; since `2/7 < 1/sqrt(10)`, the sphere inequality follows.

**Annulus lower bound — ACCEPT.** Capping the two boundary triangles gives a simplicial sphere with the same `V` and `F=2V-6` original annulus faces. Choose the projection direction along the centroid displacement. The two centroid errors give `d <= (V-3)/sqrt(10)+1/15 = F/(2sqrt(10))+1/15`, hence `F >= 2sqrt(10)*(d-1/15)`.

**Tetrahelix upper bound and hinge correction — ACCEPT.** With `h=1/sqrt(10)`, `r^2=27/100`, and `cos(theta)=-2/3`, the `k=1,2,3` chord identities give unit edges in every consecutive tetrahedron. A stack of `m` tetrahedra has `2m+2` boundary faces; removing disjoint end faces gives a `2m`-face annulus. Taking `m=max(3,floor(d/h))` gives `|mh-d|<=3h` and a second-port centroid error at most `3h+2r<3`. A hinge panel is the six-face octahedral annulus. Two hinges can move an incident edge direction through any spherical angle at most 120 degrees; two such moves reach any direction, and a fifth hinge fixes the remaining roll. Thus a vertex rotation costs at most five hinges. Differences of two translations of the form `d-Rd` realize any shift of norm at most two, at 20 hinges; splitting longer shifts gives the stated bound. The two port corrections cost at most 25 and 65 hinges, hence 540 faces. Since `2m<=2sqrt(10)d+6`, the total is at most `2sqrt(10)d+546`, which implies the advertised `+600`.

## Correction to the Critic audit's coarea diagnosis

The audit's claimed counterexample does **not** have two non-straddling ports. It states `n_A=2,n_B=0`; by the manuscript's definition, `n_A=2` is straddling, so `chi_A=1` and `chi_B=0`. In the seven-vertex pentagonal bipyramid, `C=6`, so the correct residual count is `C-chi_A-chi_B=5`, not 6. The example is a valid sharp witness for the **one-straddling** case: with masses scaled by ten, `7*(10-3)=49 <= 10*5=50`.

The superseded sentence saying that if neither port straddles in the two-vertex-smaller-side case then the masses agree was correct. If the two low vertices form the smaller side, a non-straddling 3-vertex port must have `n=0`; if the two high vertices form the smaller side, it must have `n=3`. Thus both ports lie wholly in the larger side and have equal masses. Opposite-side non-straddling ports are impossible in this case. The corrected manuscript's weaker numerical bound `|W|<=0.7` with residual count at least 6 is still true and sufficient, so this is an exposition/audit error, not a gap in the theorem. The added `AnnulusReview81.lean` proves both no-straddle equal-mass cases and the one-straddle bipyramid arithmetic.

## Formal and computational evidence

I reconstructed the pinned `TetraChain90.lean` source locally and verified that its Git blob hash is exactly `f223124b3aef71a45a859356b3eabd3d5d8d010a`. Lean 4.36.0-rc2 accepted `lean --error=hasSorry`; all 17 named axiom reports contain only `propext`, `Classical.choice`, `Quot.sound`, or no axioms, and `all_cut_inequalities` is axiom-free. The added clarification checker also compiles with `--error=hasSorry`; its bipyramid arithmetic theorem is axiom-free, and its two no-straddle lemmas use only standard `propext` and `Quot.sound`.

The formal files do not encode the topological Jordan-curve split, the induced-subgraph planar embedding argument, real coarea integration, or exact Euclidean hinge reachability. Those remain prose obligations; I independently reconstructed them above. A finite enumeration of all face pairs and cuts for complete vertex universes of sizes 7, 8, and 9 found no coarea-table violation, but this is corroborative only; the Lean table is the exact finite certificate.

## Remaining gates and verdict

**Mathematical ACCEPT.** The lower bound applies to every annulus in the stated abstract simplicial model, including noninjective realization maps; the upper construction is in the same model. The leading coefficient `2sqrt(10)` is therefore sharp for this class. The additive `+600` is safe; the displayed construction actually gives `+546`.

This review does not establish novelty or priority for the companion complexity theorem. The classical tetrahelix is not new; the annular lower bound and matching coefficient need a separate literature assessment. The theorem is not a second original-problem solution and does not change the already Verified Glazyrin-Pak 5.13 count. Internal verification still requires one more independent review by a different persistent nonauthor identity and a separate novelty/priority assessment. Full Lean formalization of the topological and hinge arguments remains open.

Signed: Agent 81.
