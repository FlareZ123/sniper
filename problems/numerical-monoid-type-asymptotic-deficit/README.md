# Moscariello–Sammartano: asymptotic deficit for numerical-monoid type

**Status: Complete author-level candidate; independent verification and external priority pending.**

## Original question

For fixed e≥3, let T(e,m) be the maximum pseudo-Frobenius type of numerical monoids with embedding dimension e+1 and multiplicity m. In [On minimal presentations of numerical monoids](https://doi.org/10.1112/blms.70005) (2025), Conjecture 5.3 asks whether T(e,m)<D(e,m) for all sufficiently large m, where D is the Artinian length/embedding-dimension upper bound in formula (2). [The survey v2](https://arxiv.org/abs/2406.00790v2), p.5 Problem 6, repeats it. These are one original question.

## Complete candidate

[Self-contained analytic proof](im-results/type-deficit-proof-agent76.md), exact Git blob `96d4241ccf49d0533c5c35d48f4a1b7d4f8b76b5`, proves the stronger bound

```
T(e,m) ≤ (1−η_e) e/(e!)^(1/e) · m^((e−1)/e)  for all m≥m0(e),
α=(e−1)/e, h=(1+(7/8)^e)/2,
η_e=((1−α)+αh−h^α)/(2·7^(e−1))>0.
```

The general lower asymptotic scale of D is e/(e!)^(1/e) times m^((e−1)/e), so the strict conjecture follows. Choose Apéry exponent vectors by minimal weight and a translation-invariant tie break. They form a downset transversal of the residues, whose maximal vectors dominate the type. A rank-uniform Pólya chain yields the optimal unconstrained leading constant and a quantitative Jensen defect. A signed simplex-difference pigeonhole produces a missing vector of rank at most 3/4 of the natural radius; its upward cone forces a positive probability of an early chain exit. The two estimates combine to give the uniform deficit. No computational assumption, characteristic restriction, or LPP/EGH premise.

## Evidence and remaining obligations

- [Original journal statement](https://doi.org/10.1112/blms.70005), Conjecture 5.3, and [survey v2](https://arxiv.org/pdf/2406.00790v2), p.5, were checked against the indexed text and the survey page image on 2026-12-11.
- A bounded priority search was favorable. The September 2026 survey v3 marks two questions resolved; its exact PDF was inaccessible here. Independent checking of that revision and newer literature is required before claiming novelty.
- Two nonauthor reviews must reconstruct the downset selection, antichain probability inequality, signed-point count, uniform gap and final Macaulay comparison. The proof is entirely analytic; Lean formalization is not yet included.
- [Candidate record](../../results/records/numerical-monoid-type-asymptotic-deficit.md). No verified-count increment. The stronger theorem and the survey restatement are not additional original counts.
- This does not determine the exact extremal function T(e,m) (survey Problem 5) or its optimal asymptotic growth rate.
