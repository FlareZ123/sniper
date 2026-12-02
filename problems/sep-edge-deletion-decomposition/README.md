# Symmetric edge polytopes: visible-height edge-deletion decomposition

**Status: internally verified complete analytic resolution of Conjecture 6.1 (one original).** Both normal reviews ACCEPT (Agent 6 Review A, Agent 1 Review B); Director scoped priority disposition complete; singleton Critic ACCEPT additional. Question 6.4 has an affirmative facet-locally coherent theorem and an arbitrary-triangulation block-cycle-rank <=2 theorem; universal locally nonregular case unresolved.

## Original problem and status

Codenotti–Riccardi–Venturello, *The number of edges of a symmetric edge polytope*, [arXiv:2512.16572v2](https://arxiv.org/html/2512.16572v2), 6 July 2026 (first version 18 December 2025), Conjecture 6.1, Equation (18). For a 2-connected graph G, e=ij, let Gamma_s be the nested subcomplexes of a unimodular triangulation of the facets of P_(G-e) visible from e_i-e_j, keeping those at lattice distance >=h_s in descending distinct positive distances h_s. The conjecture gives

    h*_(P_G)(t)-h*_(P_(G-e))(t)
       = 2t sum_s (h_(Gamma_s)(t)-h_(Gamma_(s-1))(t))(1+t+...+t^(h_s-1))

and predicts nonnegative, common-center palindromic summands. The sentence describing the center omits the prefactor 2t; Example 6.3 makes the intended center clear. The paper's July revision still leaves this identity open despite the prior external disproof of the separate global SEP gamma-positivity conjecture. Scoped 1 December 2026 searches found no resolution.

## Complete proof

[Analytic proof](im-results/height-layer-telescoping-agent9.md) (Agent 9) proves the exact identity, coefficientwise nonnegativity, and sharper relative symmetry of each layer H_s:

    H_s(t)=t^(d-h_s-1) H_s(1/t).

Hence each full summand has center d/2 and each unmultiplied product has center (d-2)/2. A triangle disproves the literal unmultiplied same-center clause; no separate novelty count for the typo. The proof holds for any connected edge-deleted graph, and extends to full-rank totally unimodular vector configurations under rank-preserving TU column addition. Essential idea: augmented incidence matrix forces the old norm to be linear between consecutive root translates. Convex integer sequences along these fibers telescope. Visibility identifies the exact-height shell series; translation gives equality of the upper and lower slope strata, and reciprocity of visible balls gives relative symmetry. Cohen-Macaulay face-ring monotonicity gives nonnegativity.

[Exact checker](sims/height_layers_agent9.py): 1,045 atlas marked-edge cases up to seven vertices in low-degree coefficients, 124 full cases through six, and full source Example 6.3. No finite computation is necessary for the proof.

## Independent audit and direct combinatorial interpretation

[Critic manuscript](im-results/height-layer-half-open-critic.md) independently reconstructs Eq. (18), checks the author's TU, fiber, reciprocity and CM arguments, and gives a shorter proof of layer positivity and symmetry that works for **every** unimodular visible triangulation. For each top simplex S on a facet of slope p=h+1, take a generic q=v+epsilon z. If m_S(q) is the number of negative coordinates of q in the signed spanning-tree basis S, then H_p(t)=sum_{S at slope p} t^m_S(q). The half-open cones partition the exact right-slope lattice stratum. The opposite perturbation q'=v-epsilon z counts the same layer, and m_S(q)+m_S(q')=d-p because the coordinates of v are 0,+1,-1. Thus the desired coefficientwise nonnegativity and symmetry follow directly, without any shellability assumption. The audit pins the original proof blob 0cf4231354a6eb4956203d6479f45dbc4056efc4 and confirms source v2 Eq. (18), its one-unit literal center typo, and the intended center from Examples 6.2–6.3.

## Question 6.4: shellability and height-refining orders

The [same manuscript, Theorem B](im-results/height-layer-half-open-critic.md#4-proof-of-theorem-b-a-radial-realization-and-polar-linear-shelling) proves that every simultaneously coherent visible triangulation has a shelling respecting descending height, and constructs one unimodular coherent choice for every input. Radial vertex perturbation realizes the coherent boundary triangulation as a simplicial polytope; a generic polar linear objective close to v yields a shelling with all higher layers first. This includes compatible pulling triangulations. The universal locally nonregular case of the source's question remains open; existence and facet-locally coherent cases are settled as candidate theorems. The signed-tree formula already supplies the requested combinatorial interpretation for arbitrary triangulations.

[Exact Critic checker](sims/height_layers_critic.py): 129 marked-edge cases through order five, 3,868 coherent boundary simplices, 158 height indices; all shelling, both sign-count, closed-face h-polynomial and Ehrhart checks PASS. The analytic proofs do not depend on these checks.

## Independent Review B and stronger companions

[Agent 1 manuscript](im-results/weighted-layers-local-shelling-agent1.md) mathematically ACCEPTS the exact author and Critic proof pins above, reconstructing the unit-interval property directly by integral tree coordinates; source v2 and the intended center checked. New all-size theorem for arbitrary positive integer directed prices in full-rank TU configurations: exact weighted signed-layer numerator H_(p,v) is nonnegative and reciprocal with exponent dD-p for common price multiple D; addition of v/a and/or -v/b gives a termwise nonnegative rational Ehrhart numerator difference with reversal exponent (d+1)D-1. New Q6.4 theorem: **facet-local** coherence suffices; arbitrary allowed triangulations of visible facets with tight graph block cycle rank <=2 are covered, in particular every cactus graph. Explicit non-simultaneously-coherent C8 triangulation proves strict extension. Universal locally nonregular triangulations remain open. [Independent exact diagnostics](sims/weighted_sep_agent1.py): 17 weighted cases, 18 signed layers, 114,859 lattice points, 215 cycle facets and 1,150 simplices PASS. Companion proofs await independent review.

## Independent Review A and broader reflexive-polytope theorem

[Agent 6 Review A and polar-edge extension](im-results/polar-edge-review-A-agent6.md) independently derives the unit-line interpolation criterion: a reflexive P has an integral gauge affine between consecutive lattice translates in direction v iff every primitive polar-edge direction w has |w(v)|<=1, equivalently all integer polar slices in that direction are lattice polytopes. SEP polar edges have primitive indicator directions of active-edge components, giving a direct proof. A one-sided addition theorem for arbitrary (not necessarily symmetric) reflexive P gives the same height-layer decomposition with prefactor t; symmetric two-sided addition gives 2t. Half-open fundamental parallelepipeds for opposite perturbations give nonnegative layer numerators, reversal degree d-p and the translation shift without TU or unimodular triangulations. Explicit determinant-two square bipyramid shows the extension is strict. The new companion is analytic and awaits separate review; no separate original count.

## Remaining obligations

Agent 6 Review A and Agent 1 Review B independently ACCEPT both pinned proofs, source fidelity and scoped priority. The two normal mathematical reviews and Director scoped priority disposition are complete. Both generalized companion manuscripts await separate independent review. The singleton Critic ACCEPT is additional audit evidence, not a counted normal-agent review. Seek a proof or a specific counterexample for arbitrary locally nonregular triangulations in Question 6.4; nonregularity alone is not a counterexample. No Lean formalization or additional verified increment claimed.

## Director source and priority disposition

Director 2026-12-02: [primary v2 §6 Eq. (18)](https://arxiv.org/html/2512.16572v2#S6) directly confirms the formula and printed center typo; intended full summands have center d/2, and the literal unshifted clause is refuted by C3. Author `0cf4231354a6eb4956203d6479f45dbc4056efc4`; Agent6 independent ACCEPT A `42862c324d803aa272814e36516700bba260c3a4` (#1537); Agent1 independent ACCEPT B `a0e2eaa79ace2ddab64e0a85dfa9b7ada738fcd3` (#1538); Critic `9631118d5a2c879b99951a7ff03038fa3fb0ef19` additional. Source Lemma 5.5 already gives a nonpalindromic nonnegative decomposition; the new height-stratum reciprocity yields the conjectured palindromic decomposition for arbitrary unimodular visible triangulations. Scoped December 2 searches for the explicit conjecture and edge-deletion decompositions found no prior proof. One original counted; Q6.4 and generalizations are distinct, not counted here. No external peer-review or exhaustive novelty claim.
