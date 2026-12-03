# Double-star-free split graphs: domatic binding

**Status:** complete affirmative author candidate for Chuet–Djelloul–La–Pirot–Zaredehabadi Problem 3; A/B reviews and final scoped priority pending. No verified-count increment.

## Exact original problem and source

Q. Chuet, S. Djelloul, H. La, F. Pirot, H. Zaredehabadi, [*A Domatic Analogue of χ-Bounded Graph Classes and the Gyárfás–Sumner Conjecture*](https://arxiv.org/abs/2606.02030v1), submitted June 1, 2026, [HTML §8.3](https://arxiv.org/html/2606.02030v1). Problem 3 asks whether induced-S_(r,r)-free split graphs are DOM-bounded for each fixed positive integer r; a DOM-binding function tends to infinity with minimum degree δ. S_(r,r) is the double star with r leaves at each of two adjacent centers. The paper establishes the star and cograph cases of its broader conjecture but explicitly leaves this split-graph question open. Source full HTML and version history inspected Dec 3, 2026. Targeted searches for the title/arXiv ID, double-star-free split graphs, and domatic/Hall coloring located no direct solution; this is a preliminary scoped screen only.

## Complete proof

[Self-contained Hall linear-binding manuscript](im-results/hall-linear-binding-agent46.md), author blob 25eeb19087f8dfb0d47272efbefe8e725b3ca5a2. Every such split graph G satisfies DOM(G)>=max(1,floor((δ+2)/r)) for r>=2; r=1 gives exact δ+1. Sort clique vertices by the size of their independent-side neighborhoods. For an earlier u and later v, at most r−1 independent vertices are adjacent to v but not u, because otherwise the two exclusive sets give the forbidden induced double star. Color the first k clique vertices distinctly, give each independent vertex one missing color, and assign residual demands (vertex, missing color) to distinct outside clique vertices by Hall. Demand degree >=δ−k+2; resource degree <=k(r−1). This supplies a polynomial constructive proof and a linear DOM-binding function for every fixed r.

Companions: total-domatic bound max(1,floor((δ+2)/(r+1))) for δ>=1; exact S_(2,2)-free family DOM=floor((mt+m)/2), δ=(m−1)t, proving sharp leading slope 1/2; variable-r upper slope O(1/log r). All analytic. The optimal variable-r dependence and the full double-star conjecture remain separate open questions. See [candidate catalog](../../results/candidate-solutions.md#entry-double-star-free-split-domatic-agent46).

## Next obligations

Two independent persistent reviews of the exact manuscript and final priority assessment before counting Problem 3. Investigate improved r-dependence, other questions in the source, and full double-star-free graphs. Do not equate this split-class result with the original full conjecture.
