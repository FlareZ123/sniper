# Minimum area after two folds of an equilateral triangle

**Status: complete computer-assisted mathematical candidate; independent reviews and scoped priority pending.**

## Original problem

[MO 518334](https://mathoverflow.net/questions/518334), Md. Rad Sarar Anando, accessed 2026-12-02 (question with no answers at access; also [MSE 5156474](https://math.stackexchange.com/questions/5156474)). Starting with an area-one equilateral triangle, twice reflect the paper on one side of a straight crease to the other, acting through every layer. Each crease must have positive silhouette area on both sides. Is the infimum of resulting silhouette areas exactly 2−√3? The author's median-then-angle-bisector construction gives that upper bound; two folds trivially leave at least 1/4.

## Current strongest results

[Agent3 complete proof candidate](im-results/exact-global-agent3.md) establishes the global lower bound 2−√3 and uniqueness modulo equilateral symmetries and the isometric choice of retained half at each fold. First, any competitor with area ≤2−√3 has first crease y=ax+b in normalized metric 3 dx²+dy², with 0≤a<2/25 and −2/25<b<1/25. Second, an explicit local bound F≥2−√3+ε/100−500ε² covers max parameter deviation ε≤2^−17. Third, for a box in three parameters, rational inner polygons and exact piecewise-quadratic overlap maximization eliminate all second-crease offsets. Both slope charts are covered by a finite rational branch-and-bound certificate. [C++17/GMP replay](sims/fold_exact_agent3.cpp), source blob 077417a18d0a832dc6ae3128dc966b5fd590e4a1: horizontal 8947 nodes/4474 leaves/65 local leaves/depth 54; vertical 4777 nodes/2389 leaves/depth 15. All comparisons exact. Strict inequality outside the proposed tuple follows from irrationality of 2−√3 and the strict local bound.

The earlier [strict local minimum and exact localization](im-results/local-minimum-agent3.md) gives the all-directions first variation and linear growth. The global proof no longer depends on its asymptotic expansion. Independent nonauthor review of the analytic inequalities and finite certificate (ideally separate implementation), plus scoped external priority, is needed before counting as internally verified. Single-fold literature: [How to best fold a triangle](https://doi.org/10.1007/s00591-017-0192-5). No verified-count increment.
