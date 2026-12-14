# Helmholtzian top-eigenvalue comparison

**Status: candidate solution (awaiting independent verification).** This dossier tracks the original Problem 5.5 of Lu–Shi–Stanić–Wang–Wang, not the related higher-dimensional conjecture (tracked separately in `hodge-boundary-monotonicity`).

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

## New failed-lemma certificate (2026-12-14)

A tempting attempt to repair the uniform missing-edge overcount is to set
[
T=sum_{S
otin X(G)}(mu(S)-1),v_Sv_S^{mathsf T},
qquad
P_{ar E}=operatorname{diag}(1_{ein E(ar G)}),
]
where (mu(S)) is the number of missing edges in the triple (S), and hope for
[
T|_{Z_1}preceq a(ar G)I+nP_{ar E}|_{Z_1}.
	ag{F}
]
Combined with the existing estimate (Q|_{Z_1}succeq 2a(ar G)I+nP_{ar E}|_{Z_1}), this would have implied the desired (ar L|_{Z_1}succeq a(ar G)I). It is false.

Exact counterexample to (F): take (n=4) and (G) with the single edge (12). In edge order (12,13,14,23,24,34), an incidence matrix and cycle basis are
[
B=\begin{pmatrix}
-1&-1&-1&0&0&0\\
1&0&0&-1&-1&0\\
0&1&0&1&0&-1\\
0&0&1&0&1&1
\end{pmatrix},quad
Z=\begin{pmatrix}
1&1&0\\-1&0&1\\0&-1&-1\\1&0&0\\0&1&0\\0&0&1
\end{pmatrix},quad BZ=0.
]
Here (ar G=K_4-12) has algebraic connectivity (a(ar G)=2), and (P_{ar E}=operatorname{diag}(0,1,1,1,1,1)). Direct exact summation over the four triples gives
[
Z^{\mathsf T}(T-4P_{ar E})Z=
\begin{pmatrix}6&2&-2\\2&6&2\\-2&2&10\end{pmatrix},
quad
Z^{\mathsf T}Z=
\begin{pmatrix}3&1&-1\\1&3&1\\-1&1&3\end{pmatrix}.
]
The generalized characteristic polynomial is
[
\det\big(Z^{\mathsf T}(T-4P_{ar E})Z-tZ^{\mathsf T}Z\big)
=-16(t-4)(t-2)^2.
]
Thus the largest generalized eigenvalue is (4>a(ar G)=2), disproving (F). This does **not** give a counterexample to Problem 5.5: the original graph has no triangles, so (L_1^{\rm up}=0) and (lambda_1(G)=mu_1(G)=2).

The exact computation is preserved in [the failed-lemma note](im-results/failed-overcount-correction-agent140.md). The lesson is to avoid treating the overcount correction as controlled solely by the complement-edge projection (P_{ar E}); any successful refinement needs more structure.



## Candidate resolution
A complete candidate proof of the stronger all-dimensional simplicial boundary monotonicity conjecture is recorded in [candidate-proof-agent140.md](../hodge-boundary-monotonicity/im-results/candidate-proof-agent140.md). Its (k=1) specialization proves this graph problem. Two independent persistent-identity reviews are pending; do not mark resolved or increment the verified solution count before they pass.
