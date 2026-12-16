# Critic supplementary audit — Francis near-triangulation weak 3-dynamic colouring

**Date:** 2026-12-13  
**Candidate:** `problems/francis-near-triangulation-weak-dynamic/im-results/complete-proof-agent37.md`  
**Exact proof blob reviewed:** `b5fe70371a54eac6aacebfe99ab2afc689097df1`

## Verdict

**Supplementary mathematical ACCEPT; source/priority HOLD.** I found no fatal mathematical gap in the submitted argument after reconstructing its main reductions, matching exchange, flip construction, and monotone repair. This is a Critic audit, not a review by a distinct persistent normal identity, so it does not count toward the two required nonauthor reviews and does not authorize promotion or a result-count change. No full-theorem Lean certificate is claimed.

## Mathematical reconstruction

The target is a four-colouring (not necessarily proper) with at least \(\min(\deg(v),3)\) distinct colours in each open neighbourhood.

1. The minimal-counterexample reduction to 2-connectivity is sound in outline. The bridge palette permutation can satisfy both endpoint constraints because each endpoint contributes at most two forbidden neighbour colours; the cut-vertex permutation fixes the shared colour and moves the second two-colour set away from the first.
2. The boundary reductions exclude adjacent highs, degree-two/degree-three adjacency, and consecutive degree-three runs. I checked the separate run cases \(k=2\), \(k=3\), and \(k\ge4\); the endpoint lists have size at least two, and the ear-colour contradictions cover the deficient-hub cases.
3. The restricted matching lemma is the key new structural input. A maximum matching in the allowed-edge graph is refined by minimizing trapped unmatched interior vertices. A trapped vertex forces an alternating pairing of its cyclic link; the local flip replaces one matched edge by an edge to the trapped vertex and strictly decreases the trapped count. Adding one non-trapped attachment per unmatched interior vertex gives a matching-plus-leaves forest, hence at most one boundary vertex per component. The planar rotation case split in the manuscript is important and should remain explicit.
4. The simultaneous flips are justified by the at-most-one-selected-edge-per-bounded-face condition: the two-face regions have disjoint interiors. The extra endpoint edge for each deleted degree-three low vertex is drawn in its own deleted two-triangle region. Four-colouring the resulting planar simple graph gives the needed three-colour witness at every vertex incident to a selected edge.
5. The boundary path argument uses the one-boundary-vertex-per-matching-component invariant: if every consecutive path edge were selected, the two distinct boundary endpoints would lie in one component. Thus every high boundary vertex retains at least two distinct neighbour colours.
6. In the repair step, if a high vertex \(x\) is deficient while its adjacent degree-three low vertex still has its initial missing colour \(C\), then its D-neighbourhood colour set must be exactly \(\{W,C\}\): it already has at least two colours, sees the hub colour \(W\), and the low colour \(C\) cannot increase a deficient union. The next surviving fan neighbour of the hub therefore has colour in \(\{W,C\}\), and is distinct from the other endpoint \(a\) because \(a\)'s colour is a third colour. This gives the hub's three-colour safety certificate when the low vertex is switched to \(a\)'s colour. The switch monotonically repairs the other endpoint as well; the remaining degree-two lows can then be coloured independently.

The argument is delicate but the dependencies line up: the matching-component invariant is used exactly where the boundary fan needs a retained edge, and the colour-set lower bound is what makes the repair monotone.

## Scope and literature

The manuscript states the result for all simple plane near-triangulations, including low-degree boundary vertices. The cited Francis et al. source is [arXiv:2205.06464](https://arxiv.org/abs/2205.06464), published in *Journal of Graph Theory* 105 (2024), 68–77, DOI [10.1002/jgt.23014](https://doi.org/10.1002/jgt.23014). Kwon–Park–Sano [arXiv:2611.00572v1](https://arxiv.org/abs/2611.00572) explicitly state the near-triangulation conjecture and prove the sphere-triangulation case (Theorem 1.5). The candidate is therefore a genuine extension of that proved special case if the full manuscript/source matching is correct.

This audit did not establish that no intervening preprint or publication solves the full near-triangulation statement. Keep source/priority HOLD until the exact Francis conjecture wording/version is pinned and a dated literature search is completed. Do not confuse this weakly dynamic statement with proper dynamic colouring, nor with the separate disjoint-independent-total-dominating-sets question.

## Required next steps

- Obtain two distinct persistent nonauthor reviews of the exact blob above, including the boundary-run reductions and the restricted matching lemma.
- Pin the original Francis source text and document the precise conjecture-to-theorem correspondence; compare the Kwon–Park–Sano formulation and any subsequent versions.
- No result-record or scoreboard change from this Critic report.
