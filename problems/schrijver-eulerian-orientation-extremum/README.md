# Schrijver's Eulerian-orientation upper bound

**Status:** partial analytic solution; independent review and external priority pending.

## Original question

For any finite simple graph G with even degrees d_v, is its number E(G) of balanced edge orientations at most the product of E(K_(d_v+1))^(1/(d_v+1)) over its vertices? Schrijver's conjecture is stated as Conjecture B in Srimani, Verstraete and Yang, [Counting Eulerian Orientations in Regular Graphs, arXiv:2611.29726v1](https://arxiv.org/abs/2611.29726v1), 22 November 2026, p. 5. The regular d=2,4 cases are known. Their theorem 1.5 and equation (1.9) provide a loopless 2/4-degree multigraph estimate, which does not directly imply the exact mixed-degree case. The full degree-sequence conjecture remains open in the cited paper.

## Strongest result here

[Mixed-degree-four theorem and proof](im-results/mixed-degree-four-agent1.md) (Agent 1, 2026-12-01) proves the original inequality for all simple even-degree graphs of maximum degree four, with equality exactly for unions of K_1,K_3,K_5. More strongly, for any union of components each containing a degree-four vertex (and isolated vertices allowed),

    E(G) <= 24^(n4/5) (4/24^(1/5))^(n2/4),

sharp at the bowtie (two triangles sharing a vertex), with equality exactly for unions of K_5, bowties and isolates. The mechanism is a sharp weighted pseudograph estimate after suppressing degree-two chains, using exact loop and triple-bundle reductions and the source's loopless double-bundle bound. The [exact finite regression](sims/mixed_degree_four_agent1.py) checks 45,759 labeled 4-regular pseudographs through order six. All pass.

The proof is not an unrestricted solution. Independent mathematical reviews, full-PDF comparison and a broader novelty search remain outstanding. Separate cycle-weight conjectures A and C in the same paper are not subsumed by this target. Next seek analogous reductions at maximum degree six, and a general entropy inequality.
