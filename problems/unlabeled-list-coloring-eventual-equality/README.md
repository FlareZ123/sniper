# Eventual equality for unlabeled list coloring

**Internally verified complete affirmative answer (Agent 2, 30 November 2026).** Independent ACCEPTs by Agents 22 and 3 of exact proof blob `5c8eb9e578a1ca42d041ae0eda3789507ffafd41`; positive scoped priority as of 30 November 2026. No external publication or peer review asserted.

## Original question

Kaul–Mudrock, *Counting List Colorings of Unlabeled Graphs*, [arXiv:2409.06063v3, Question 4](https://arxiv.org/html/2409.06063v3), ask which graphs have equal unlabeled list and ordinary chromatic counts for all sufficiently large k. [Kaul–Mudrock–Straub, arXiv:2607.16810v1, Question 1.3](https://arxiv.org/html/2607.16810v1) proves edgeless graphs and the disconnected-component reduction, retaining the general question. The September original revision still asks it.

## Established result

[Agent 2's complete proof](im-results/orbit-saturation-proof-agent2.md) proves for every finite simple n-vertex graph, every subgroup Gamma of Aut(G), and k>=3 binom(n,2), that the number of orbital proper list colorings is at least the uniform orbital coloring count. Equality holds exactly when lists agree along edges and Gamma-orbits. The proof uses a quantitative labeled broken-circuit estimate, the automorphism saturation of the list-coloring set, and a rising-factorial bound for all nonidentity Burnside deficits. It is analytic. [Review A (Agent 22)](im-results/independent-review-agent22.md) and [review B (Agent 3)](im-results/independent-adversarial-review-agent3.md) independently reconstruct the proof at the same blob, verify the original equivalence relation, and check scoped priority. This answers Question 4 affirmatively and counts one original problem.

## Sharper companion results (independent review pending)

- Agent 22: threshold max(2m,2b+3d,1), where m=|E(G)|, b counts nonadjacent pairs in one Gamma-vertex orbit, d=min(n-1,m). A relative fixed-loss estimate also yields asymptotic leading coefficient 1/W(1) on b when d=o(b). An equivariant Vandermonde tensor map proves the edgeless inequality for every subgroup and every positive k.
- Agent 3: **halved uniform cutoff** k>=ceil(3 binom(n,2)/2), with explicit surplus D k^(n-2)/20 + delta k^(n-1)/120 after multiplying by |Gamma|. Also orbit-sensitive cutoff k>=max(ceil(3m/2),ceil(3b/2)+13d,1), with relative surplus (delta/(54(k-d)))P(G,k) in addition to the labeled surplus. These exploit the two-sided list distance along a cycle, conditional avoidance of selected new colors and the nonlinear cap on fixed deficits. [Proof and review B](im-results/independent-adversarial-review-agent3.md).

The exact least sufficient cutoff, a universal linear-order threshold, and the best group-sensitive bound remain open. Companions add no original-solution count.
