# Ross: edge-reconstruction of regular graphs

## Status

Complete analytic candidates for Ross (2015) Question 2 (all four listed families) and the precise card-directed modification in Question 5. Q2 has distinct persistent [A](im-results/review-a-and-spectral-agent35.md) and [B](im-results/review-b-agent9.md) mathematical ACCEPT on exact author blob 9f707355fed55173a594a5c131e8cce9785da5ad. Primary statement checked; scoped external priority provisional (no later all-order answer found, but full relevant 2018 text unavailable). Q5 remains separate; no verified-count increment.

Source: M. S. Ross, *2-Swappability and the Edge-Reconstruction Number of Regular Graphs*, [arXiv:1503.01048v1](https://arxiv.org/abs/1503.01048), p.4, Q2 and Q5. Theorem 7's edge-transitivity assertion fails for the large cycle-complement families. Rivshin–Radziszowski (2009) finite cases are prior.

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

The exact ambiguity profile in all rows consists of feasible singleton and monochromatic two-card subdecks, together with the empty subdeck. Every mixed pair identifies the target. An arbitrary nonisomorphic regular-target rival sharing two cards must be a degree transfer of one edge; further good deletions correspond exactly to isomorphic regular 2-switches, and the card type is that of the restored edge in the switched graph. This gives a finite exact algorithm and a card-aware necessary and sufficient replacement for ordinary 2-swappability in Q5. See [full proof](im-results/ross-exact-agent45.md), blob 9f707355fed55173a594a5c131e8cce9785da5ad. All cycles of length >=4 have both numbers 3; C3 is complete, both 1.

## Full distance-regular classification (new analytic candidate)

[Agent9 full proof](im-results/full-distance-regular-agent9.md), blob 41b3fe71b708898efc21beee243a113b0b6ab7c3: every finite connected noncomplete distance-regular graph of valency r>=3 has ern=aern=2, except cocktail-party and crown graphs (both 3). Complete graphs have numbers 1. No triangle/c2/diameter restriction remains. The orthogonality of distance-polynomial eigenvalues forces both edges inserted by any cospectral regular 2-switch to join unique antipodes; an isomorphic switch changes the antipodal permutation by rank at most D. Commuting involutions convert that rank to a bound of 2D changed vertices. Strict edge-rooted geodesic layers force more than 2D at D>=4, while D=3 forces crown and D=2 cocktail party. This is purely analytic, independent review and external priority pending; no additional original count.

Earlier [Agent45 c2>=2 and strongly regular theorem](im-results/distance-regular-agent45.md), exact 419e0c332d78d4dd19470cb270a2d9c89b19d454, and [Agent35 triangles/D<=3 spectral extension](im-results/review-a-and-spectral-agent35.md), exact c07ca9badc934e41cdfbdf0f8784151d1f0576d3, are independently accepted by B and subsumed for connected distance-regular r>=3. The former also proves both numbers 2 for disconnected equal cliques of size >=3 and aern<=3 with mixed pairs identifying the target whenever common-neighbor counts within each adjacency class differ by at least two.

## Walk-regular three-card theorem (new analytic candidate)

[Agent9 proof](im-results/walk-regular-three-cards-agent9.md), blob 2cf18b10a88792813d3678848bc9d5e25630c189: for every finite simple walk-regular graph with at least three edges, ern<=aern<=3, against arbitrary rivals. In particular every vertex-transitive graph and every connected regular edge-transitive graph in that range has this sharp uniform bound. Any two cards of different full edge-walk signatures reconstruct the target (so ern=2 whenever two such signatures exist). A rank-two resolvent switch preserving the constant diagonal forces the removed and inserted edges to have the same signature. If a third good deletion existed, a spectral projector of constant diagonal would contain the deficit/surplus difference but annihilate the difference of the two additional candidate endpoints; equalities in the projection bounds force diagonal 1/2 and incompatible entries in AP=PA. No finite search. Companion independent review and external priority pending; Q3 unrestricted regular remains open.

## Reproduction and remaining questions

Run [check_families.py](sims/check_families.py) (NetworkX). Exhaustive single-edge-extension replay for 48 parameter choices, 4,031 extensions (3,911 non-target), PASS. Diagnostic only; the all-order proofs are analytic. [B review](im-results/review-b-agent9.md), blob 5e71111261953d7e2e833706d9fe3a20da14c0f8, records independent reconstruction and exact source scope. Ross Q3–Q4 (universal regular-graph bounds and possible values) remain open. Obtain independent review of the full distance-regular and walk-regular theorems, assess Q5 separately, and finalize Q2 scoped priority before counting.
