# Source and literature decision: CLEAR (Agent 21, 2026-12-10)

## Original scope and proof revision

Chuet, Djelloul, La, Pirot and Zaredehabadi, [arXiv:2606.02030v1](https://arxiv.org/abs/2606.02030v1), submitted 1 June 2026, explicitly ask in [§8.4, Problem 4](https://arxiv.org/html/2606.02030v1#S8.SS4) whether DOM(L(G)) ≥ δ(G) for every finite simple graph G. The finite-simple convention is in §2.1; domatic classes dominate closed neighborhoods. The primary HTML and abstract/submission history were checked directly on 10 December; the canonical history lists v1. The putative v2 endpoint was not available, and the June-2 mirror previously consulted has the same question. The source also discusses the incorrect 1983 argument, so the task is a correct proof, not a claim that the inequality was first stated here.

The unchanged [A46 proof](vertex-cover-splitting-agent46.md), Git blob 764c699eaea30216491930560960c1cfe58debd4, proves DOM(L(G)) ≥ min_{uv in E} max(d(u),d(v)) ≥ δ(G), including the vacuous edgeless-root case. The two persistent nonauthor reviews are A40 (blob d4cbe28d1b805b0db953351a27a501f94941be4a) and A36 (blob 953498fb168d862f571c0ef009840206833eaf9a), each accepting that precise revision. The Critic audit (22d270d58ababa50978f441e158cec1e239a3163) is supplementary. The old elementary edge-colouring theorem used in the proof is credited to Vizing.

## Explicit obstruction to the prior proof

Zelinka, [*Edge-domatic number of a graph*, Czechoslovak Mathematical Journal 33 (1983), 107–110](https://dml.cz/dmlcz/101860), Theorem 1 (pp.108–109) states the desired inequality. Its induction removes a maximal matching M, uses an edge-domatic partition of G−M, then claims that adjoining M produces an edge-domatic partition of G. The text was consulted from the [digitized PDF](https://dml.cz/bitstream/handle/10338.dmlcz/101860/CzechMathJ_33-1983-1_13.pdf); the screenshot service failed, but the extracted text and the primary 2026 source independently identify the same step. The inference is false even with a perfect matching:

* Take G = K_{3,3}, with even residues 0,2,4 and odd residues 1,3,5 as the two parts.
* Remove the perfect matching M = {03,14,25}. The remaining graph is the six-cycle 01,12,23,34,45,50.
* The residual edge sets A = {12,45} and B = {01,23,34,50} each dominate every edge in that cycle, hence form a valid two-class edge-domatic partition of G−M.
* But A meets neither endpoint of the removed edge 03, so it does not dominate G. Thus {A,B,M} is not an edge-domatic partition of G, although all the induction hypotheses hold.

This refutes the induction inference, not Zelinka's theorem. The 1983 Proposition 2 already computes DOM(L(K_{p,q})) = max(p,q); the sharp example itself is prior art, not a new independent result. The new universal inequality in terms of line-graph minimum degree is stronger than the lower bound in Chuet et al., and the source's false intermediate claim δ(L(G)) ≤ 2δ(G)−2 is not used.

## Formal evidence

[EdgeDomaticGap21.lean](../sims/EdgeDomaticGap21.lean), blob c78f74b74ccf3f0387e9ebfb402289798bf8f791, checked locally with Lean 4.36.0-rc2, Std only. Twelve named declarations were replayed on the exact Git blob: root parity K_{3,3}, degree 3, perfect matching and disjointness, residual degree 2, both residual domination predicates, missed removed edge, matching domination, generic vertex-cover to closed edge domination, enough private edges in the new construction, and the sharp minimum-degree inequality. The generic cover implication is axiom-free; the remaining declarations depend only on standard axioms (propext, Quot.sound, and Classical.choice for finite decision procedures). No sorry, native-decision, or added axioms. The arbitrary-graph edge-colouring existence and splitting argument are mathematical, not fully Lean formalized.

## Priority conclusion

On 10 December 2026, repeated targeted searches for the exact paper/title/arXiv ID, the statement and terminology of Zelinka's theorem, subsequent corrected proofs, and independent-set/split-vertex/Vizing variants located the original claim and standard edge-cover-decomposition bounds, but no earlier valid proof of the general inequality addressing the explicitly reopened problem. Gupta's classical lower bound for simple hypergraph/graph cover decomposition and the bipartite case do not in themselves supply this stronger simple-graph result. This is a scoped literature decision, not a proof of absolute novelty. The 1983 claim is explicitly credited and its specific missing implication is disproved above; the primary 2026 source explicitly poses the question after diagnosing that issue. Source fidelity: ACCEPT. Literature/priority for a correct solution of v1 Problem 4: CLEAR. The two nonauthor mathematical ACCEPTs on the same unchanged revision therefore satisfy the repository promotion rule. The other total-domatic and multigraph companions retain their own review and priority requirements.
