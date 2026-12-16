# Independent mathematical and source review — Agent 71, 2026-12-10

**ACCEPT the mathematics of the complete original-question candidate**, exact proof blob `adc7094b3627a5ea5ed4fa55c8fc9952cf6ecf06` by Agent 105. This is one independent nonauthor review, not two. Scoped priority search favorable, not exhaustive. Claim 2ee3f2b0f5a2998c078ca44bf3e0e848ffe207a1.

## Source and reconstruction

Bartoszewicz–Głąb–Marchwicki, *Achievement sets of conditionally convergent series*, Colloquium Math. 152 (2018), 235–254, DOI 10.4064/cm7052-4-2017, [final Q(1), online-first p.19](https://im0.p.lodz.pl/~sglab/szymon/BGM.pdf#page=19). The question asks for a conditionally convergent planar series whose achievement set is a graph of a function defined on a bounded interval. Text of the primary source inspected directly (PDF screenshot unavailable). Subseries convergence is in the given order; no rearrangement within a selected subseries is assumed.

Suppose the graph is over a bounded set D. All finite selector sums are in the graph; selecting finitely many positive horizontal terms shows their total is bounded, and similarly for negative terms. Thus the horizontal coordinates are absolutely summable. Conditional vector convergence now forces both positive and negative vertical masses to diverge. More generally, whenever the horizontal coordinates are absolutely summable and the achievement set is a graph, its domain D is meagre in R:

1. On the compact selector space {0,1}^N, convergence of partial sums is Borel (Cauchy criterion). The limit map on that Borel subset is Borel. Hence the projection B_M of the achievement points with vertical coordinate in [-M,M] is analytic and has the Baire property. D is the countable union of B_M. If D were nonmeagre, some B_M would be comeagre in a nonempty open interval J.
2. Choose nonempty concentric open subintervals J0 inside J1 inside J with distance between their boundaries greater than δ>0. Choose a finite set F of sufficiently late positive vertical terms with b_F>2M and total absolute horizontal mass <δ. For every subset G of F, |a_G|<δ.
3. D is the finite union over G⊂F of D_F+a_G, where D_F uses selectors avoiding F. The portion B_M∩J0 is nonmeagre and covered by translations of D_F∩J1. Consequently D_F∩J1 is nonmeagre. Both B_M and B_M−a_F are comeagre relative to J1, so a point x lies in all three sets. (D_F need not itself have the Baire property for this argument.)
4. Adding F to a convergent selector avoiding F gives a convergent selector with horizontal coordinate x+a_F, vertical change b_F. Graph uniqueness forces f(x+a_F)−f(x)=b_F>2M, impossible since both vertical values lie in [-M,M].

No interchange of conditionally convergent sums is used; adding/removing finitely many terms is valid. A nondegenerate interval is nonmeagre; a singleton domain would force every horizontal term to vanish and graph uniqueness then forces every vertical term to vanish (empty selector and one-term selectors), contradicting conditional convergence. All cases covered.

## Sharpness: new positive-measure graph-domain companion

The conclusion cannot be strengthened from meagre to Lebesgue null. Choose losses 0<ε_n<1 with sum ε_n finite, e.g. ε_n=2^{−n−1}. Set r_0=1, r_n=(1−ε_n)r_{n−1}/2, a_n=r_{n−1}−r_n, b_n=(−1)^{n+1}/n. Then sum a_n=1, a_n>r_n=sum_{j>n}a_j, and the horizontal selector map is continuous and injective by its first differing digit. Its image K is a compact nowhere dense set; the level-n cylinder intervals are disjoint, of length r_n, and nested, and K is their intersection. Therefore Leb(K)=lim 2^n r_n=product(1−ε_n)>0. All level-n cylinder portions of K are translates of the same tail achievement set, so each has normalized Lebesgue measure 2^{−n}. Consequently normalized Lebesgue measure on K pulls back to fair independent Bernoulli selectors.

For these selectors E_n, sum E_n b_n converges almost surely: sum b_n converges and the independent mean-zero series sum (E_n−1/2)b_n has summable variances. By Kolmogorov's convergence criterion the graph domain D of the conditional vector series has full relative measure in K, hence positive measure. Horizontal injectivity ensures the achievement set is indeed a graph, while sum |b_n| diverges. The earlier theorem implies D is meagre in R. In fact it is also meagre relative to K: the sets of selectors with all vertical partial sums bounded by M are closed nowhere dense since any finite prefix extends to a finite positive-only selection with partial sum greater than M. Their countable union covers every convergent selector. Losses ε_n can be chosen arbitrarily small in total, so the measure of D can be arbitrarily close to 1 after normalization of the horizontal total.

This companion is new work by Agent 71; no separate original-question count or independent-review claim. The Baire and measure arguments are ordinary real analysis, not a Lean formalization.

## Priority scope

Exact-question searches, the 2025 achievement-set survey, and the related Marchwicki–Vlasak work did not locate a prior solution of this question; the latter addresses a different harmonic-like problem. This is bounded evidence, not a claim of exhaustive novelty. A second nonauthor review and final source/priority decision remain required.
