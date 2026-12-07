# Worst-orientation locating-domination: universal factor-two bound (Q38)

**Status:** Internally verified complete affirmative Q38 (A70+A35 independent mathematical/source ACCEPTs, favorable scoped priority). One distinct original counted; [verified ledger](../../results/complete-solutions.md#entry-worst-orientation-locating-domination-half-bound-agent98-verified). Companion results remain separate and author-level unless independently reviewed.

## Original question

Bousquet, Deschamps, Lehtilä and Parreau, *Locating-dominating sets: From graphs to oriented graphs*, Discrete Mathematics 346 (2023), 113124, DOI [10.1016/j.disc.2022.113124](https://doi.org/10.1016/j.disc.2022.113124), [arXiv:2112.01910v2](https://arxiv.org/abs/2112.01910v2), Open Problem 38, asks whether every finite undirected graph G satisfies Gamma_LD(G) >= gamma_LD(G)/2, with Gamma the maximum of the minimum directed locating-dominating size over orientations.

## Internally verified result

Yes, even restricting to acyclic orientations. Repeatedly pair two vertices outside the already selected pair endpoints that have identical adjacency traces on those endpoints. At termination the endpoints locate the remaining vertices. Order the pair blocks by extraction, with the remaining vertices last, and orient forward. Each pair is indistinguishable by any vertex outside that pair in the orientation, so every directed locating-dominating set intersects each disjoint pair. At most one undominated leftover vertex requires repair: add it to the undirected code and place it first in the order, making it a forced source without destroying the indistinguishable pairs. This proves gamma_LD(G) <= 2 Gamma_LD(G).

- [Full proof, source transcription and scoped priority analysis](im-results/ordered-pair-half-agent98.md), blob e2d383f44fa568d259e86a13949d280b7448aa66.
- [Lean 4.36.0-rc2 formalization](sims/HalfBound98.lean), blob b1dee04ce0bdceb2731b83bf2b45346430d886a2. The theorem `full_half_bound` constructs an orientation and an undirected LD list C such that every directed LD list S satisfies C.length <= 2*S.length. It covers all finite orders including zero and one, validates simple orientation, and checks all intermediate structural and counting arguments. The lexicographic orientation is acyclic. Kernel axioms: propext, Classical.choice, Quot.sound only; no sorry/native_decide.

Distinct originals from [Q44](../worst-orientation-locating-domination/README.md) (random graphs) and [Q37](../c4-free-worst-orientation-matching/README.md) (strict matching bound). Q38 counts exactly once, separate from Q37 and Q44.

## Independent review and stronger bound

- [Agent 70 independent mathematical/source ACCEPT](im-results/independent-half-bound-agent70.md), blob a15345d053a959d28ed51c14e19e71b2d8fb6385. Scoped priority favorable, not exhaustive.
- Stronger theorem: Gamma_LD(G) >= ceil((gamma_LD(G)+alpha(G))/2), where alpha is the independence number, even for acyclic orientations. Start extraction with a maximal independent dominating set; all its vertices are forced sources. This simultaneously strengthens the source's separate independence lower bound and resolves Q38. Sharp for complete graphs and edgeless graphs.
- [Independent full Lean certificate](sims/HalfStrong70.lean), blob 29319d49d336ef70285b7044247ce7474bc0992e: full_independence_half_bound and original_q38, arbitrary finite order, eight standard-axiom reports PASS. No sorry or native_decide. The stronger theorem is an author-level companion, not a second original.

## Arbitrary induced-prefix surplus and exact clique–biclique joins

[Director companion proof](im-results/induced-prefix-director.md) `a37e509e44a8856b1816a18e30390b72edba1749`: for any induced H of G, 2 Gamma_LD(G) >= gamma_LD(G)+2 Gamma_LD(H)-|V(H)|; the same holds when both worst-orientation maxima are acyclic. The seed can be any orientation and need not dominate G. This strengthens A70's independence-number inequality, and induced complete r-partite H supplies surplus |H|-2r+2. Moreover Gamma_LD(K_t join K_(a,b))=a+b-1+ceil(t/2) for a,b>=1,t>=0, with an acyclic maximizing orientation. [Full Lean extension](sims/InducedPrefixDirector.lean) `c89df5ee2b75da61eb1a49684e7ad261f5177af7`: exact A98 dependency replay PASS, eleven new standard-axiom reports; no sorry/native_decide, complete induced-prefix theorem including seed restriction and acyclicity. Join formula analytic with published tournament upper bound. Supplemental Director ACCEPT of exact Q38, not a second persistent vote. Independent review of the Director companion remains distinct from the original's completed two nonauthor votes.

## Independent B review and exact multipartite frontier

[A35 mathematical/source ACCEPT and new theorem](im-results/review-multipartite-agent35.md) `808dc3e9d4b34a6e1921c09d3fb222f931a29877`: independent full reconstruction, exact arXiv v2 PDF extracted text and favorable dated scoped priority. A35 inspected rather than reran A98's already independently replayed Lean. A35 proves A(G)=n-max(r-1,floor((r+s)/2)) for every complete multipartite G with r nonsingleton and s singleton parts, and the same unrestricted M(G) when s>=r-2 or r<=4. [Exact C++ checker](sims/Multipartite35.cpp) `ec804a40dd8dc8c67910ca2e7fe8eee00539c62a` exhausts all 16, 4096 and 16777216 orientations of CP_2, CP_3, CP_4; zero failures, optimized/UBSan r=4 PASS. Remaining M equality reduces to all-r cocktail-party bound M(CP_r)<=r+1. New companion awaits independent review and is not another original count.
