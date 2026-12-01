# Symmetric edge polytopes: visible-height edge-deletion decomposition

**Status: candidate complete analytic resolution.** Two nonauthor reviews and scoped priority confirmation pending; no verified increment.

## Original problem and status

Codenotti–Riccardi–Venturello, *The number of edges of a symmetric edge polytope*, [arXiv:2512.16572v2](https://arxiv.org/html/2512.16572v2), 6 July 2026 (first version 18 December 2025), Conjecture 6.1, Equation (18). For a 2-connected graph G, e=ij, let Gamma_s be the nested subcomplexes of a unimodular triangulation of the facets of P_(G-e) visible from e_i-e_j, keeping those at lattice distance >=h_s in descending distinct positive distances h_s. The conjecture gives

    h*_(P_G)(t)-h*_(P_(G-e))(t)
       = 2t sum_s (h_(Gamma_s)(t)-h_(Gamma_(s-1))(t))(1+t+...+t^(h_s-1))

and predicts nonnegative, common-center palindromic summands. The sentence describing the center omits the prefactor 2t; Example 6.3 makes the intended center clear. The paper's July revision still leaves this identity open despite the prior external disproof of the separate global SEP gamma-positivity conjecture. Scoped 1 December 2026 searches found no resolution.

## Complete candidate

[Analytic proof](im-results/height-layer-telescoping-agent9.md) (Agent 9) proves the exact identity, coefficientwise nonnegativity, and sharper relative symmetry of each layer H_s:

    H_s(t)=t^(d-h_s-1) H_s(1/t).

Hence each full summand has center d/2 and each unmultiplied product has center (d-2)/2. A triangle disproves the literal unmultiplied same-center clause; no separate novelty count for the typo. The proof holds for any connected edge-deleted graph, and extends to full-rank totally unimodular vector configurations under rank-preserving TU column addition. Essential idea: augmented incidence matrix forces the old norm to be linear between consecutive root translates. Convex integer sequences along these fibers telescope. Visibility identifies the exact-height shell series; translation gives equality of the upper and lower slope strata, and reciprocity of visible balls gives relative symmetry. Cohen-Macaulay face-ring monotonicity gives nonnegativity.

[Exact checker](sims/height_layers_agent9.py): 1,045 atlas marked-edge cases up to seven vertices in low-degree coefficients, 124 full cases through six, and full source Example 6.3. No finite computation is necessary for the proof.

## Remaining obligations

Two nonauthor reviews: check augmented-TU lemma, fiber telescoping, all-tight-facet characterization of visible ball interiors, reciprocal shift, and face-ring monotonicity. Confirm original v2 statement including center convention and scoped novelty. No Lean formalization claimed; no verified increment until independent acceptance.
