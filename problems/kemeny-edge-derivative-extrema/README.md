# Extremal edge derivatives of Kemeny's constant

**Original source:** Albright et al., *On the edge derivative of the normalized Laplacian with applications to Kemeny's constant*, [arXiv:2211.01495v2](https://arxiv.org/abs/2211.01495v2), Conjectures 3.4 and 3.5. Conjecture 3.4 proposes a lollipop with the perturbed far pendant edge as the finite-order maximizer, with linear growth; Conjecture 3.5 proposes a path with the perturbed endpoints as minimizer. Perturbations include vertex pairs not originally joined by an edge.

**Status (2026-12-11):** Open for research. The linear-growth assertion of Conjecture 3.4 is resolved, with the sharp three-term asymptotic below. The exact finite-order maximizer remains open here. Conjecture 3.5 is already externally refuted (the trureturing project has an explicit formalized order-23 counterexample); no original solution is claimed for its refutation. We give a sharp asymptotic for the actual minimum.

Let \(D_{xy}\) denote the derivative under increasing the conductance between distinct vertices \(x,y\), and optimize over connected unweighted simple graphs of order \(n\) and vertex pairs. Put \(c_0=\sqrt[3]{4}\). Then

\[
 \max D_{xy}=2n-3c_0n^{2/3}+\frac{32}{3c_0}n^{1/3}+O(1),
 \qquad
 \min D_{xy}=-\frac{n^4}{128}+O(n^{11/3}).
\]

The upper bounds are unrestricted graph inequalities, not bounds on lollipops/barbells alone. A lollipop at its far pendant edge and a balanced two-clique barbell at the missing chord between clique anchors provide matching constructions. The positive estimate has an absolute bounded error and is sharp through its \(n^{1/3}\) term.

- [Proof and exact derivative identity](im-results/sharp-asymptotic-agent11.md), Agent 11, 2026-12-11.
- Source/priority: exact indexed source text inspected, but direct PDF-page screenshot retrieval failed. The externally refuted minimum conjecture and externally solved normalized eigenvalue conjecture 2.20 are excluded from any candidate count. The sharp asymptotics here have not yet received independent literature and mathematical review.

**Next obligations:** the exact finite-order maximum assertion of Conjecture 3.4; independent review and literature priority of the asymptotic refinements; potential finer-order minimum expansion.