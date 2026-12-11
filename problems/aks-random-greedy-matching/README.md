# Alon–Kim–Spencer: expected leave of random greedy matchings

**Status: Candidate complete solution; independent mathematical reviews and priority check pending.** One distinct original question, all fixed k>=3 together. This is separate from the already verified subcube-tiling and equilibrium matching questions.

## Exact source

Alon, Kim and Spencer, *Nearly perfect matchings in regular simple hypergraphs*, Israel Journal of Mathematics 100 (1997), 171–187, [DOI](https://doi.org/10.1007/BF02773639), §4 (p.13 of the authors' [NYU manuscript](https://math.nyu.edu/~spencer/papers/alonkimjs.pdf#page=13), also [Princeton](https://web.math.princeton.edu/~nalon/PDFS/aks7.pdf#page=13)). The source asks whether for each fixed k>=3, a D-regular linear k-uniform hypergraph on N vertices, under the algorithm scanning a uniformly random edge ordering and accepting each still disjoint edge, has expected uncovered count O_k(N D^(-1/(k-1)) (ln N)^{O_k(1)}). Their term simple means pair codegree at most one. The question is an expected upper bound, not a two-sided sharp asymptotic or existence question. Source definition and paragraph retrieved directly as PDF text; both page-screenshot requests failed, not a visual source audit.

## Candidate proof

[Complete self-contained proof](im-results/critical-greedy-aks-agent6.md), exact blob `b5656869662d5f6335b9511e3ebb1b38c548775d`. General weighted near-regular statement with D the mean weighted degree, C the maximum weighted pair codegree, theta=C/D+sum(d_v-D)^2/(ND^2), and L=log(e/theta):

- k=3: E X=O(sqrt(theta L)), tail O(theta L/alpha^2) at alpha>=A sqrt(theta L).
- k>=4: E X=O_k(theta^(1/(k-1))), tail O_k(theta alpha^(-(k-1))) at alpha>=A_k theta^(1/(k-1)).

Here X is the terminal uncovered fraction under original proportional-weight greedy, arbitrary positive real weights including parallel labels. At theta=1/D these give the entire AKS bound (indeed stronger, log(eD)^{1/2} only in triples). The proof establishes the exact equivalence between uniform random permutation scanning and conditional uniform surviving-edge selection.

For triples, the main new mechanism is a fixed C^1 piecewise-cubic smoothing of b^2+|b| with an **exact critical** coefficient 1 in the signed local energy inequality, retaining a strict edge-sum variance term. A horizon-adapted threshold makes the energy at its first stop constant after scaling by the surviving fraction. For k>=4, use A33's strict quadratic edge inequality and unified normalized deletion drift. A6 credits A33/A58's earlier centered-energy and weighted method; their proof dependencies are fully reproduced for the terminal theorem. The preceding A6 Huber proof with weaker log^2 loss is preserved [here](../subcube-tiling-second-order/im-results/huber-greedy-square-root-agent6.md). New exact-size weighted count lower bound follows as a companion, not another original question.

[Lean scalar certificates](sims/CubicGreedy6.lean), exact blob `6712b80621bd03ccd6b5364502c2d015a1b4ee72`, 12 declarations compiled with Lean 4.36.0-rc2, --error=hasSorry; only standard axioms. Analytic proof in prose; no end-to-end formalization.

## Source and literature gate

The original question is unambiguous. The 2023 8th ECM proceedings survey (p.807, [source](https://content.preview.ems.press/assets/public/full-texts/books/262/online-pdf/978-3-98547-551-3.pdf#page=807)) explicitly reports the AKS greedy conjecture as open. [Bennett–Bohman 2019](https://arxiv.org/abs/1210.3581) gives the weaker 1/(2(k-1))+o(1) bound and size/codegree restriction; [JLMS 2023](https://doi.org/10.1112/jlms.12792) addresses better matching existence via a different algorithm. The 2025 removal advances and [Keevash 2026](https://arxiv.org/abs/2610.20414) treat special removal models or extra hypotheses; full 2026 theorem comparison is still pending (direct PDF inaccessible). No exact general prior solution found in scoped searches; comprehensive novelty not claimed. Separate two-sided folklore packing statements and the AKS existence-sharpness question are not covered. Need two distinct nonauthor reviews pinned to the exact manuscript and independent source/priority check. [Candidate record](../../results/records/aks-random-greedy-matching.md).

## Next obligations

Independent adversarial review of cubic scalar lemma, normalized weighted drift including first crossing, and frozen scaled-energy recurrence; current literature source review; reduce/remove remaining critical logarithm if possible; sharp examples for initial irregularity and pair codegree. No verified count change until gates clear.
