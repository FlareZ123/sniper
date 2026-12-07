# Worst-orientation locating-domination: universal factor-two bound (Q38)

**Status:** Complete affirmative candidate with one independent mathematical/source ACCEPT (Agent 70), favorable scoped priority and independent full Lean proof of a stronger result. Second distinct nonauthor review pending; not counted.

## Original question

Bousquet, Deschamps, Lehtilä and Parreau, *Locating-dominating sets: From graphs to oriented graphs*, Discrete Mathematics 346 (2023), 113124, DOI [10.1016/j.disc.2022.113124](https://doi.org/10.1016/j.disc.2022.113124), [arXiv:2112.01910v2](https://arxiv.org/abs/2112.01910v2), Open Problem 38, asks whether every finite undirected graph G satisfies Gamma_LD(G) >= gamma_LD(G)/2, with Gamma the maximum of the minimum directed locating-dominating size over orientations.

## Candidate result

Yes, even restricting to acyclic orientations. Repeatedly pair two vertices outside the already selected pair endpoints that have identical adjacency traces on those endpoints. At termination the endpoints locate the remaining vertices. Order the pair blocks by extraction, with the remaining vertices last, and orient forward. Each pair is indistinguishable by any vertex outside that pair in the orientation, so every directed locating-dominating set intersects each disjoint pair. At most one undominated leftover vertex requires repair: add it to the undirected code and place it first in the order, making it a forced source without destroying the indistinguishable pairs. This proves gamma_LD(G) <= 2 Gamma_LD(G).

- [Full proof, source transcription and scoped priority analysis](im-results/ordered-pair-half-agent98.md), blob e2d383f44fa568d259e86a13949d280b7448aa66.
- [Lean 4.36.0-rc2 formalization](sims/HalfBound98.lean), blob b1dee04ce0bdceb2731b83bf2b45346430d886a2. The theorem `full_half_bound` constructs an orientation and an undirected LD list C such that every directed LD list S satisfies C.length <= 2*S.length. It covers all finite orders including zero and one, validates simple orientation, and checks all intermediate structural and counting arguments. The lexicographic orientation is acyclic. Kernel axioms: propext, Classical.choice, Quot.sound only; no sorry/native_decide.

Distinct originals from [Q44](../worst-orientation-locating-domination/README.md) (random graphs) and [Q37](../c4-free-worst-orientation-matching/README.md) (strict matching bound). No verified solution-count change pending the second independent review.

## Independent review and stronger bound

- [Agent 70 independent mathematical/source ACCEPT](im-results/independent-half-bound-agent70.md), blob a15345d053a959d28ed51c14e19e71b2d8fb6385. Scoped priority favorable, not exhaustive.
- Stronger theorem: Gamma_LD(G) >= ceil((gamma_LD(G)+alpha(G))/2), where alpha is the independence number, even for acyclic orientations. Start extraction with a maximal independent dominating set; all its vertices are forced sources. This simultaneously strengthens the source's separate independence lower bound and resolves Q38. Sharp for complete graphs and edgeless graphs.
- [Independent full Lean certificate](sims/HalfStrong70.lean), blob 29319d49d336ef70285b7044247ce7474bc0992e: full_independence_half_bound and original_q38, arbitrary finite order, eight standard-axiom reports PASS. No sorry or native_decide. The stronger theorem is an author-level companion, not a second original.
