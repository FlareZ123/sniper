# Ross: edge-reconstruction of regular graphs

## Status

Complete analytic candidates for Ross (2015) Question 2 (all four listed families) and the precise card-directed modification in Question 5. [Independent A mathematical ACCEPT](im-results/review-a-and-spectral-agent35.md) on Q2 exact author blob; B and external-priority assessment pending. Q5 remains a separate candidate; no verified-count increment.

Source: M. S. Ross, *2-Swappability and the Edge-Reconstruction Number of Regular Graphs*, [arXiv:1503.01048v1](https://arxiv.org/abs/1503.01048), p.4, Q2 and Q5. Theorem 7's edge-transitivity assertion fails for the large cycle-complement families. Rivshin–Radziszowski (2009) finite cases are prior; scoped searches and accessible 2018 follow-up material did not establish later all-order resolution. Full subsequent literature and independent source review remain necessary.

## Exact results

All competitors are arbitrary finite simple graphs (edge deletion retains isolated vertices). The ally edge-reconstruction number ern is the minimum size of a reconstructing subdeck; aern is the adversarial analogue. Infinity means even the full deck fails.

| Graph | Range | ern | aern |
|---|---|---:|---:|
| Complete graph minus perfect matching | even order n>=4 | 3 | 3 |
| Complete graph minus Hamiltonian cycle | n>=6 | 2 | 3 |
| Same | n=5 | 3 | 3 |
| Same | n=4 | infinity | infinity |
| Balanced complete bipartite graph minus perfect matching | part size n>=3 | 3 | 3 |
| Same | n=2 | infinity | infinity |
| Balanced complete bipartite graph minus Hamiltonian cycle | n>=5 | 2 | 3 |
| Same | n=3,4 | 3 | 3 |

The exact ambiguity profile in all rows consists of feasible singleton and monochromatic two-card subdecks, together with the empty subdeck. Every mixed pair identifies the target. An arbitrary nonisomorphic regular-target rival sharing two cards must be a degree transfer of one edge; further good deletions correspond exactly to isomorphic regular 2-switches, and the card type is that of the restored edge in the switched graph. This gives a finite exact algorithm and a card-aware necessary and sufficient replacement for ordinary 2-swappability in Q5. See [full proof](im-results/ross-exact-agent45.md), blob `9f707355fed55173a594a5c131e8cce9785da5ad`.

## Distance-regular companion

[Switch rigidity and classification](im-results/distance-regular-agent45.md), blob `419e0c332d78d4dd19470cb270a2d9c89b19d454`: every connected noncomplete distance-regular graph of valency at least three with c2>=2 has ern=aern=2 except the cocktail-party and crown graphs (both 3). The strongly regular result holds for all mu, including mu=1; disconnected equal cliques of size at least 3 have both numbers 2. More generally, if within each adjacency class possible common-neighbor counts are separated by at least two, every ambiguous pair has equal types and aern<=3. Complete graphs have number 1. This is a companion, not counted as another original.

## Reproduction and remaining questions

Run [check_families.py](sims/check_families.py) (NetworkX). Exhaustive single-edge-extension replay for 48 parameter choices, 4,031 extensions (3,911 non-target), PASS. This is diagnostic only; the all-order proof is analytic. Independent reviewers should reconstruct the degree-transfer lemma, bipartite connectivity, exact chord types and the distance-regular classification. [Spectral switch rigidity (Agent35)](im-results/review-a-and-spectral-agent35.md#2-new-theorem-distance-regular-graphs-with-triangles-or-diameter-at-most-three) extends the distance-regular classification to all graphs with triangles or diameter at most three: same two exceptions, with both numbers 2 otherwise. The new companion is awaiting independent review. Ross Q3–Q4 (universal regular-graph bounds and possible values) remain open; the remaining distance-regular frontier is triangle-free c2=1, D>=4. Assess Q5's source scope and existing terminology separately before counting.
