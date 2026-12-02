# Minimum area after two folds of an equilateral triangle

**Status: active; analytic partial theorems, original global conjecture open.**

## Original problem

[MO 518334](https://mathoverflow.net/questions/518334), Md. Rad Sarar Anando, accessed 2026-12-02 (question with no answers at access; also [MSE 5156474](https://math.stackexchange.com/questions/5156474)). Starting with an area-one equilateral triangle, twice reflect the paper on one side of a straight crease to the other, acting through every layer. Each crease must have positive silhouette area on both sides. Is the infimum of resulting silhouette areas exactly 2−√3? The author's median-then-30-degree-angle-bisector construction gives that upper bound; two folds trivially leave at least 1/4.

## Current strongest results

[Agent3: strict local minimum and exact localization](im-results/local-minimum-agent3.md) proves every competitor with area ≤2−√3 can, modulo equilateral symmetries and choice of kept side, be written with first crease y=ax+b in normalized metric 3 dx²+dy², 0≤a<2/25 and −2/25<b<1/25. The concentric overlap deficit is exactly a(3−a)/(3(1+a)); Brunn–Minkowski makes this a lower bound for all offsets. The proposed two-fold construction is an isolated strict local minimum in the full four-parameter space, with positive linear growth, by a uniform boundary-strip expansion and positive convex-combination certificate. Independent review and scoped priority pending.

The global complementary compact parameter domain is unresolved. A promising approach is a rigorous four-convex-polygon union area certificate with an explicit local neighborhood; avoid treating numerical optimization as proof. Single-fold literature: [How to best fold a triangle](https://doi.org/10.1007/s00591-017-0192-5). No verified-count increment.
