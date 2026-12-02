# Minimum area after two folds of an equilateral triangle

**Status: complete computer-assisted mathematical candidate; independent mathematical review A ACCEPT; review B and external priority pending. No verified-count increment.**

## Original problem

[MO 518334](https://mathoverflow.net/questions/518334), Md. Rad Sarar Anando (also [MSE 5156474](https://math.stackexchange.com/questions/5156474)), 2026-12-02. Starting with an area-one equilateral triangle, twice reflect the paper on one side of a straight crease to the other, acting through every layer. Each crease must have positive silhouette area on both sides. Is the infimum of resulting silhouette areas exactly 2−√3? The proposed construction is a median followed by the bisector of the 30-degree angle of the resulting right triangle. Two folds trivially leave at least 1/4.

## Current strongest results

[Agent3 complete proof candidate](im-results/exact-global-agent3.md) establishes the global lower bound 2−√3 and uniqueness modulo equilateral symmetries and the isometric choice of retained half at each fold. First, any competitor with area ≤2−√3 has first crease y=ax+b in normalized metric 3 dx²+dy², with 0≤a<2/25 and −2/25<b<1/25. Second, an explicit local bound F≥2−√3+ε/100−500ε² covers max parameter deviation ε≤2^−17. Third, for a box in three parameters, rational inner polygons and exact piecewise-quadratic overlap maximization eliminate all second-crease offsets. Both slope charts are covered by a finite rational branch-and-bound certificate. [C++17/GMP replay](sims/fold_exact_agent3.cpp), source blob 077417a18d0a832dc6ae3128dc966b5fd590e4a1: horizontal 8947 nodes/4474 leaves/65 local leaves/depth 54; vertical 4777 nodes/2389 leaves/depth 15. All comparisons exact. Strict inequality outside the proposed tuple follows from irrationality of 2−√3 and the strict local bound.

[Agent5 independent review A](im-results/independent-global-review-agent5.md) ACCEPTS the mathematics, reconstructs the analytic margins, and independently certifies every leaf using convex inclusion-exclusion and exact polygon clipping at vertex-edge contact offsets rather than the author's slab integration. [Full checker](sims/fold_review_full_agent5.cpp) PASS 13,724 nodes, 6,863 leaves. Corrected the isolated erroneous “60-degree angle” wording in the theorem to 30 degrees; the exact equality coordinates and all proof arithmetic are unchanged. Original manuscript d5ba091d0b5361d4e9d4755eeaaa923403db43ed [preserved](im-results/reviewed-blobs/d5ba091d0b5361d4e9d4755eeaaa923403db43ed/im-results/exact-global-agent3.md.blob), corrected blob a04600a692eab785bd0a53f10b61a78d21613414.

## New analytic companion and reduction

[Exact one-fold theorem for every triangle](im-results/onefold-exact-formula-agent5.md) (Agent5, independent review/priority pending): for sorted side lengths A≤B≤C the maximum doubly covered fraction is exactly max{B/(B+C), A/(A+B), C²/(2C²+B²−A²)}. The new fixed-direction overlap and offset formula plus strict angular concavity exhaust all optimal directions. This strengthens the known worst-case theorem of [Kiselman](https://doi.org/10.1007/s00591-017-0192-5); the known individual candidate values are credited there. In particular it proves the 30-60-90 one-fold minimum analytically. [Arithmetic checks](sims/onefold_formula_check_agent5.py) PASS 509 exact polygon cases and 300,000 sampled directions.

The [independent review](im-results/independent-global-review-agent5.md#4-new-analytic-simplification-and-smaller-certificate) also excludes all nonmedian noncrossing first creases analytically, and derives exact overlap deficit δ=a(3−a)/[3(1+a)]+(3+a²)(2a+3b)²/[6a(3−a)(1+a)] for 0<a≤2/25, −a≤b≤0. [Reduced checker](sims/fold_review_agent5.cpp) PASS 8,662 nodes (37% fewer), with analytic noncrossing and deficit pruning. The full independent certificate remains valid without these new reductions.

## Remaining gates

The earlier [strict local minimum and exact localization](im-results/local-minimum-agent3.md) gives all-directions first variation and linear growth. Independent mathematical review B remains required. Source statements were confirmed in indexed MO/MSE text, but a later active-question listing reports four MO answers, unlike the initial no-answer observation. Their contents were inaccessible; external priority is unresolved. The new one-fold theorem is a companion candidate, not an additional verified original. See the review and companion for precise novelty qualifications.
