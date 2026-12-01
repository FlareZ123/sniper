# Triangle-free cubic (1,2)-domination

**Status: active; unrestricted question open.** Fakharan et al., Discrete Mathematics 344 (2021), 112546, [DOI](https://doi.org/10.1016/j.disc.2021.112546), ask if every triangle-free cubic graph of order n has gamma_(1,2)<=2n/3. Radić–Tepeh [arXiv:2610.01796v1](https://arxiv.org/abs/2610.01796), conclusion (October 2026), restate the question as open. Their Goldberg family satisfies it; the known unrestricted upper bound is 3n/4. The different induced-cycle comparison conjectures were disproved in [arXiv:2608.17851v2](https://arxiv.org/abs/2608.17851); these are not the target here.

A (1,2)-dominating set D has at least two neighbors in D at each vertex of D and at least one at every vertex outside. Equivalently its complement T satisfies A t - t <= 1 coordinatewise for the binary indicator t.

## Current analytic progress

[Square-factor theorem and proof](im-results/square-factor-agent27.md): every triangle-free cubic graph with a spanning square factor has gamma_(1,2)<=floor(3n/5), via split opposite-port cycles, a one-port upgrade and a weighted Tutte–Berge estimate. Given the factor, construction is polynomial. The same proof gives the original two-thirds bound for bipartite cubic graphs with a spanning mixture of 4- and 6-cycles (more generally when the corresponding split group multigraph is 3-edge-colorable). [Replay](sims/square_factor_agent27.py) passed 2,900 seeded instances of the square-factor construction. Independent proof review and comprehensive novelty adjudication remain pending; no verified original solution count.

[High-girth proof](im-results/high-girth-agent27.md) and [boundary-association refinement](im-results/girth28-association-agent27.md): every finite simple cubic graph of girth >=28 satisfies gamma_(1,2)<=(2/3−1/40000)n, including graphs without perfect matchings. The proof uses a maximum-degree-four matching-conflict graph, strict local independence via greedy private-pair augmentation, conditional positive association at the overlapping boundary, and Tutte–Berge deficiency correction. Shearer's triangle-free independence theorem strengthens the margin to 1/800 at girth >=28 and 1/150 at >=37. [First exact rational replay](sims/high_girth_agent27.py) and [refinement replay](sims/girth28_association_agent27.py) passed. Independent reviews and priority pending.


[Efficient-code improvement](../cubic-domination-equality/im-results/efficient-code-augmentation-agent27.md): every triangle-free cubic graph with an efficient dominating set satisfies gamma<=3n/4-ceil(n/1740), with at most four new noncode vertices per local augmentation. Clean four-slot tilings of the code complement improve the margin to ceil(n/216). [Diagnostic](../cubic-domination-equality/sims/efficient-code-augmentation-agent27.py) passed 2,370 seeded systems. These do not reach the two-thirds conjecture; independent reviews/priority pending.

## Next obligations

Extend the port construction to arbitrary even cycles and odd cycles of length >=5; reduce the high-girth thresholds and account for graphs with short cycles and no 2-factor. In particular seek a packing or augmentation argument that applies to all triangle-free cubic graphs. Determine sharpness of the three-fifths restricted bound. Check the newer structural aspects preprint arXiv:2610.26259 when its full text becomes available.
