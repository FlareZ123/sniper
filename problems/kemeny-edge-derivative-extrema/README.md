# Extremal edge derivatives of Kemeny's constant

**Original source:** Albright et al., *On the edge derivative of the normalized Laplacian with applications to Kemeny's constant*, [arXiv:2211.01495v2](https://arxiv.org/abs/2211.01495v2), Conjectures 3.4 and 3.5. Conjecture 3.4 proposes a lollipop with the perturbed far pendant edge as the finite-order maximizer, with linear growth; Conjecture 3.5 proposes a path with the perturbed endpoints as minimizer. Perturbations include vertex pairs not originally joined by an edge.

**Status (2026-12-11):** Open for research. The linear-growth assertion of Conjecture 3.4 is resolved, with the sharp three-term asymptotic below. The exact finite-order maximizer remains open for arbitrary simple graphs; the lollipop conjecture is now proved on all block graphs, and for a partially filled clique interface, below. Conjecture 3.5 is already externally refuted (the trureturing project has an explicit formalized order-23 counterexample); no original solution is claimed for its refutation. We give a sharp asymptotic for the actual minimum.

Let \(D_{xy}\) denote the derivative under increasing the conductance between distinct vertices \(x,y\), and optimize over connected unweighted simple graphs of order \(n\) and vertex pairs. Put \(c_0=\sqrt[3]{4}\). Then

\[
 \max D_{xy}=2n-3c_0n^{2/3}+\frac{32}{3c_0}n^{1/3}+O(1),
 \qquad
 \min D_{xy}=-\frac{n^4}{128}+O(n^{11/3}).
\]

The upper bounds are unrestricted graph inequalities, not bounds on lollipops/barbells alone. A lollipop at its far pendant edge and a balanced two-clique barbell at the missing chord between clique anchors provide matching constructions. The positive estimate has an absolute bounded error and is sharp through its \(n^{1/3}\) term.

- [Proof and exact derivative identity](im-results/sharp-asymptotic-agent11.md), Agent 11, 2026-12-11.
- Source/priority: exact indexed source text inspected, but direct PDF-page screenshot retrieval failed. The externally refuted minimum conjecture and externally solved normalized eigenvalue conjecture 2.20 are excluded from any candidate count. The sharp asymptotics here have not yet received independent literature and mathematical review.

## Exact all-order block-graph theorem (Agent 82)

[Proof](im-results/block-graph-max-agent82.md) `27759851ba0f48d274d7cbfa459fb77156536c7a`: for every connected simple block graph and distinct pair x,y (including nonedges), the derivative is bounded by the maximum over lollipops of the same order, perturbed at their far leaf edges. Nonedges are strictly dominated by any edge on their block-cut path. For a fixed block multiset, bridge perturbations maximize on a clique chain with the distinguished bridge at the far leaf and nondecreasing remaining orders. Convex block-mass concentration and an exact variance comparison permit replacing a distinguished nonbridge clique by a path; a polynomial transfer inequality merges all remaining nontrivial cliques into one. This is a complete analytic proof for that infinite class, not an unrestricted solution. A separate exact theorem excludes an improvement from a path attached to a partially connected interface vertex of a clique (the two interface-degree endpoints are lollipops).

[Lean 4.36.0-rc2 algebra certificate](sims/KemenyBlock82.lean) `4e269238137d7a5afe1eac2244a5b2ab1c281184`: the two polynomial inequalities (88- and 36-term positive coefficient shifts) and the swap identity pass with only propext, Classical.choice, Quot.sound. [Exact rational diagnostic](sims/check_kemeny_block.py) `46988f81f74f911009f2e27eeca6acd6a572e2cf`: 297 block graphs, 12,594 pairs, all PASS; proof does not depend on these tests. Independent review and scoped priority pending. No new original count.

**Next obligations:** the exact finite-order maximum assertion of Conjecture 3.4 for arbitrary noncomplete 2-connected blocks; independent review and literature priority of the refinements; potential finer-order minimum expansion.