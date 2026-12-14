# Helmholtzian top-eigenvalue comparison

**Status: open for research.** This dossier tracks the original Problem 5.5 of Lu–Shi–Stanić–Wang–Wang, not the related higher-dimensional conjecture (tracked separately in `hodge-boundary-monotonicity`).

## Exact original statement

Let (G) be a finite simple graph. Choose orientations of its edges and triangles, and let (B) be its edge–vertex incidence matrix and (C) its triangle–edge incidence matrix, with the conventions of the source. Its Helmholtzian matrix is
[
mathcal H(G)=BB^{mathsf T}+C^{mathsf T}C.
]
Write (lambda_1(G)=lambda_{max}(mathcal H(G))) and (mu_1(G)=lambda_{max}(L(G))), where (L(G)) is the ordinary graph Laplacian. The question is:

> **Problem 5.5.** Prove or disprove that (lambda_1(G)=mu_1(G)) for every finite simple graph (G).

The eigenvalues are independent of the chosen orientations. In chain-complex notation, (mathcal H=L_1^{m down}+L_1^{m up}), where (L_1^{m down}=partial_1^{mathsf T}partial_1) and (L_1^{m up}=partial_2partial_2^{mathsf T}). Hodge decomposition gives the equivalent target
[
lambda_{max}(L_1^{m up}(G))leq mu_1(G).
]
The original paper also gives the exact signed-triangle-graph formulation
[
lambda_1(G)=max{mu_1(G),,3+lambda_{max}(A(G_	riangle))},
]
so the problem is equivalently (3+lambda_{max}(A(G_	riangle))leqmu_1(G)).

## Source and open-status evidence

1. **Original source:** Lu, Shi, Stanić, Wang and Wang, *Helmholzian spectra of graphs: basic properties*, arXiv:2605.03478 (submitted 2026-05-05), §5, Problem 5.5. The authors report checking graphs through six vertices without finding a counterexample, then explicitly pose the universal prove-or-disprove question. [arXiv source](https://arxiv.org/abs/2605.03478).
2. **Follow-up:** Suil O, *An upper bound on the largest eigenvalue of the Helmholtzian of a graph*, arXiv:2606.19742 (2026-06-18). It states that no proof is known, recasts the target as
   [
   lambda_{min}(ar L(G)|_{Z_1})geq a(ar G)=n-mu_1(G),
   ]
   and proves only
   [
   lambda_{max}(L_1^{m up}(G))
   leq mu_1(G)+	frac13(n-mu_1(G)).
   ]
   Its Question 5.1 asks for a decomposition that treats triangles with two or three missing edges more sharply. [arXiv source](https://arxiv.org/abs/2606.19742).
3. **Dated status check:** 2026-12-14. Targeted repository search found no existing Helmholtzian/Hodge-boundary dossier. Targeted literature search found the above follow-up as the latest directly relevant treatment and no later resolution. This is evidence of open status, not a proof that no unpublished solution exists.

## Strongest established facts

- (lambda_1(G)=max{mu_1(G),lambda_{max}(L_1^{m up}(G))}).
- The up-Laplacian target is supported on the cycle space (Z_1=kerpartial_1).
- On (Z_1), (L_1^{m up}(G)+ar L(G)=nI), where (ar L) is the up-Laplacian of the missing triangles in the full simplex.
- The follow-up's complement estimate yields the (2/3)-connectivity lower bound, hence the displayed (1/3)-gap upper bound. Its proof identifies the loss at the uniform missing-edge multiplicity estimate, not at the cycle-space connectivity step.
- The original paper's signed triangle graph gives a second exact formulation. These are reformulations and partial bounds, not a solution of Problem 5.5.

## Research plan and proof obligations

1. Reconstruct the two exact formulations from the incidence matrices, including all orientation/sign conventions; independently check the identity relating (mathcal H) to (3I+A(G_	riangle)).
2. Attack the missing-triangle decomposition directly. Separate triangles according to whether they contain one, two, or three edges of (ar G); seek a positive-semidefinite decomposition that preserves the sharp complement-connectivity estimate without the uniform factor (1/3).
3. Use equality cases of the complement estimate (notably (ar G) a star) as stress tests. Any proposed refinement must not infer the conjecture from a false global strengthening such as (Q|_{Z_1}succeq 3a(ar G)I); the follow-up gives a star counterexample to that route.
4. Search for structural subclasses with a complete proof, and for a finite counterexample. A counterexample must include an exact graph and a verifiable rational/algebraic eigenvalue comparison; floating-point spectra alone are not sufficient.
5. Formalize small exact matrix identities in Lean where useful. A formalized matrix lemma does not establish the graph-uniform inequality unless the theorem statement matches it exactly.

## Current computational evidence

The related general-complex experiment is recorded in [the boundary-monotonicity dossier](../hodge-boundary-monotonicity/README.md). It is not a proof and does not by itself test the flag/clique-complex restriction in this graph problem. No candidate counterexample or new theorem is currently claimed.

## Scope discipline

This is one original problem. The higher-dimensional boundary-map conjecture is a distinct, stronger target and must not be counted as a second formulation or as solved by a result on this graph problem. A complete resolution here must cover every finite simple graph and match the original statement, not merely the complement reformulation or a restricted class.
