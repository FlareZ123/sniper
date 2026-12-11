# Alexandersson–Nabawanda Problem 30 — oriented-poset MN rules

**Status: Complete candidate for the stronger local-rule reading; prior-art adjudication required.** The literal unweighted edge-subset expansion was already given by AO23 (2023), so that result alone cannot count as new.

## Source and target

[Alexandersson–Nabawanda, weighted Murnaghan–Nakayama rule](https://doi.org/10.1016/j.ejc.2025.104332), European Journal of Combinatorics 134 (2026), 104332, [arXiv v2](https://arxiv.org/abs/2405.19932v2), Problem 30 p.19, asks for a type-I quasisymmetric power-sum MN rule for arbitrary strict marked comparisons of a poset, unifying the labeled-poset and cylindric Schur rules. [Alexandersson–Kantarcı Oğuz](https://arxiv.org/abs/2311.07382) Proposition 13 already gives the general unweighted alternating sum over strict-edge subsets and congruence minima. Its Proposition 15 evaluates these local weights for cylindric diagrams. The new candidate deliberately goes beyond that prior formula.

## New local rules and weight realization

[Proof](results/vertex-conjunction-mn-agent47.md), exact blob `9c5ea4f46d918ce3f696e0e885e893a728733668`. For each weak order-preserving surjection and each induced fiber B, multiply a local signed weight. Group strict pairs by their lower endpoint a. For each optional vertex subset A of the lower endpoints and candidate root r, start with the upset of r; whenever all strict upper neighbors of an a∈A are reached, add its upset. The weight sums (-1)^|A| times the indicator of full reachability, weighted by the vertex weight d(r). The OR-to-AND signed group identity replaces all strict edges into the same reversed target by one conjunction, reducing the local subset count to at most 2^(|B|-1). A separate exact shortest-path layer rule sums signs of admissible vertex layerings, with no strict-edge or activation-subset index. Both recover the LW root/sign/weight factors and the cylindrical stacked-ribbon width/sign factors exactly. The weighted statement covers all positive integer vertex weights.

The height-three hypergraph construction realizes arbitrary integer local weights, including a seven-vertex single-root weight -2 and (-2)^t on 6t+1 vertices. This shows no uniform ±1 root-only criterion can suffice.

## Evidence and gate

- [AND compression Lean](sims/AndCompression47.lean), `2bd2d2d1856eb2d0c0ff007da53f1dccc810d5f0`: nine generic declarations PASS, six axiom-free, others standard axioms only.
- [Distance layers Lean](sims/DistanceLayers47.lean), `7b77b7c3af4a04df692e07ccbaa84db68a747958`: eight generic declarations PASS, standard axioms only; exact weighted-path characterization, not axiomatized.
- [C++ comparison](sims/check.cpp), `f79fe13568f80bfb3e072d443f532830d061b61c`: 59,809 forward-marked DAGs through order five, 298,249 root coefficients, all three rules agree exactly; four threshold witnesses PASS.
- Source exact primary extracted PDF and final indexed journal P30 verified; screenshot retrieval unavailable. Novelty HOLD for the old literal expansion, favorable scoped author search for the new simplifications. Independent reviewers must adjudicate whether the stronger local rule answers the genuinely unresolved intent. If not, classify as new companion to prior-resolved target rather than count it as a new solved original.
- Two nonauthor reviews requested on exact proof. No internally verified increment.

[Record](../../results/records/alexandersson-nabawanda-oriented-poset-mn.md).
