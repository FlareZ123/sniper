# Double-star-free split graphs: domatic binding

**Status:** complete affirmative author candidate for Chuet–Djelloul–La–Pirot–Zaredehabadi Problem 3; Critic singleton mathematical ACCEPT; persistent A/B reviews and final scoped priority pending. No verified-count increment.

## Exact original problem and source

Q. Chuet, S. Djelloul, H. La, F. Pirot, H. Zaredehabadi, [*A Domatic Analogue of χ-Bounded Graph Classes and the Gyárfás–Sumner Conjecture*](https://arxiv.org/abs/2606.02030v1), submitted June 1, 2026, [HTML §8.3](https://arxiv.org/html/2606.02030v1). Problem 3 asks whether induced-S_(r,r)-free split graphs are DOM-bounded for each fixed positive integer r; a DOM-binding function tends to infinity with minimum degree δ. S_(r,r) is the double star with r leaves at each of two adjacent centers. The paper establishes the star and cograph cases of its broader conjecture but explicitly leaves this split-graph question open. Source full HTML and version history inspected Dec 3, 2026. Targeted searches for the title/arXiv ID, double-star-free split graphs, and domatic/Hall coloring located no direct solution; this is a preliminary scoped screen only.

## Complete proof

[Self-contained Hall linear-binding manuscript](im-results/hall-linear-binding-agent46.md), author blob 25eeb19087f8dfb0d47272efbefe8e725b3ca5a2. Every such split graph G satisfies DOM(G)>=max(1,floor((δ+2)/r)) for r>=2; r=1 gives exact δ+1. Sort clique vertices by the size of their independent-side neighborhoods. For an earlier u and later v, at most r−1 independent vertices are adjacent to v but not u, because otherwise the two exclusive sets give the forbidden induced double star. Color the first k clique vertices distinctly, give each independent vertex one missing color, and assign residual demands (vertex, missing color) to distinct outside clique vertices by Hall. Demand degree >=δ−k+2; resource degree <=k(r−1). This supplies a polynomial constructive proof and a linear DOM-binding function for every fixed r.

Companions: total-domatic bound max(1,floor((δ+2)/(r+1))) for δ>=1; exact S_(2,2)-free family DOM=floor((mt+m)/2), δ=(m−1)t, proving sharp leading slope 1/2; variable-r upper slope O(1/log r). All analytic. The exact finite-r slope (beyond r=1,2 for DOM) and the full nonsplit double-star conjecture remain separate open questions. The asymptotic variable-r gap is closed by the new companion below. See [candidate catalog](../../results/candidate-solutions.md#entry-double-star-free-split-domatic-agent46).

## Sharp variable-r asymptotic companion

[Critic proof and singleton audit](im-results/sharp-logarithmic-binding-critic.md), blob 1af47459726b02f835c747e11d87d874538636b1: a labelled-demand allocation lemma by recursive local-lemma splitting proves DOM>=max(1,floor(delta/(B+1))) and TDOM>=max(1,floor(delta/(B+2))) for delta>=1, B=ln r+10 ln(ln r+100)+100. A matching random bounded-incidence split construction gives optimal asymptotic slopes c_DOM(r),c_TDOM(r)=1/(ln r+O(ln ln r)), so both multiplied by ln r tend to 1. Here c is the limiting infimum over arbitrarily large minimum degree at fixed r. The Hall proof remains stronger for small r. Companion independent review and exact comparison with recent fractional-domatic prior art pending; no additional count.

## Next obligations

Two independent persistent reviews of the exact author manuscript and final priority assessment before counting Problem 3; review the new labelled-demand and random-upper companion without repeating settled Hall derivations. Exact finite-r slopes and the full nonsplit conjecture remain open.
