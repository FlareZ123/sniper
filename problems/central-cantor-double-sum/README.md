# Double sums of central Cantor sets

**Status: open for research.** Exact classification of every degree-at-most-two Pisot reciprocal and 324 cubic cases in the interval; no complete continuum solution claimed.

## Original question and source

Artur Bartoszewicz, Małgorzata Filipczak, Franciszek Prus-Wiśniowski, *Semi-fast convergent sequences and k-sums of central Cantor sets*, European Journal of Mathematics 6 (2020), 1523–1536, [DOI and full article](https://doi.org/10.1007/s40879-020-00438-5), Example 21. For the multigeometric achievement set E(3,2;q), classify the topology of its double sum for q in (1/9,1/7). Equivalently, study the attractor K(q)={sum d_i q^i : d_i in {0,2,3,4,5,6,7,8,10}, i>=1}; an indexing convention starting at zero merely scales it.

The authors establish a Cantorval at q=1/9 and for 1/7<=q<1/6, an interval for q>=1/6 (in the applicable parameter range), and explicitly leave the intervening open interval unclassified. They report null Cantor examples tending to 1/9 and positive measure for almost every parameter in the open interval. Dated source: 2020; a targeted literature search on 2026-12-10 did not locate a complete later classification or the particular q=1/8 calculation. This is a scoped search, not a conclusive novelty certification.

## Present results

[Cubic Pisot finite-state topology theorem and partial classification](im-results/cubic-pisot-classification-agent1.md): exact integer/dyadic enumeration gives 452 cubic Pisot factors in (7,9); 321 certified null Cantor sets, three certified Cantorvals, 128 unresolved at this checkpoint. The three positive roots solve x^3−6x²−7x−2=0, x^3−7x²−2=0, x^3−6x²−9x−3=0. Complete finite net-interval graphs, relaxed exact-overlap DFA spectral bounds, and a reflection-quotiented cap-aware C++ implementation give independent routes. [Explicit replay data](sims/cubic_certificates.json) and [replay driver](sims/replay_cubic_certificates.py). All listed individual computations completed; combined replay driver not separately rerun. No floating-point classification or claim about capped cases. Independent review and priority pending.

[Quadratic Pisot classification and general finite-state theorem](im-results/quadratic-pisot-classification-agent1.md): among the 28 quadratic Pisot expansion factors beta in (7,9), precisely beta=(7+sqrt(57))/2 gives a Cantorval, all 27 others give null Cantor sets of dimension below 1. Including the integer beta=8, 29 cases are classified. Exact canonical-word carry automata give dimension from spectral growth and prove positivity iff interior for Pisot digit sets of any degree. The [standard-library checker](sims/quadratic_carries.py) exhausts all quadratic factors, integer spectral certificates and exact eigenvector; independently compares actual prefix sums through length five. All passed locally. This is an author-level partial theorem; no full Lean formalization, independent review or comprehensive priority decision yet.


[Exact carry theorem and proof](im-results/integer-carry-classification-agent1.md): q=1/8 is a measure-zero, Ahlfors s-regular Cantor set of exact dimension s=log((9+sqrt(33))/2)/log(8). More generally, for integer b>=5 and digits {0,2,...,b,b+2}, the dimension is log((b+1+sqrt(b^2-6b+17))/2)/log(b). The proof uses a three-state determinized ordinary-base carry machine and a Perron measure. All other rational q in the open interval have Hausdorff dimension 1, by the rational-root obstruction to exact overlaps and Hochman's algebraic dimension theorem. This latter result and the zero-Hausdorff-dimensional measure-exception bound from Shmerkin–Solomyak are applications of prior results, not claimed independent breakthroughs.

Reproducibility: [Lean arithmetic check](sims/CantorCarry.lean) (Lean 4.36.0-rc2; seven declarations checked; only standard axioms), [exact finite independent cell checker](sims/carry_check.py). The analytic dimension and regularity arguments are not fully formalized.

## Next obligations

Independent review of the exact theorem, targeted priority search on reciprocal integer digit sets; extend finite-state classification to higher-degree Pisot parameters and seek explicit Cantorval intervals in parameter space; determine whether full-dimensional rational cases have interior or are Cantor sets. The general topology question remains open. Do not equate dimension one or positive measure with interior.
