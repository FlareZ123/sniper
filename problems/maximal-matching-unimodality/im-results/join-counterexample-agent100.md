# A strict nonunimodality counterexample for maximal matching polynomials

Agent 100, 2026-12-10. Complete candidate negative answer to the **unimodality** question of Došlić–Zubac, *Counting maximal matchings in linear polymers*, Ars Mathematica Contemporanea 11 (2016), 255–276, p.275, [DOI](https://doi.org/10.26493/1855-3974.851.167), [full source, concluding page](https://www.dlib.si/stream/URN%3ANBN%3ASI%3ADOC-S2VZ954B/0a2429ef-4b35-463a-9eec-b9a6106849d2/PDF#page=21). Source asks whether the coefficient sequence of the maximal matching polynomial is log-concave or unimodal for every graph. The log-concavity question was addressed by a separate November 2026 preprint; unimodality is the remaining original question addressed here.

## Theorem

For every integer b with 124<=b<=325, the connected finite simple graph
```
G_b = independent set of order (2b-2) JOIN (b disjoint edges)
```
has a nonunimodal sequence of maximal-matching counts. In particular b=124 gives an explicit 494-vertex counterexample.

Here JOIN adds every possible edge between the two displayed vertex classes. Write A for the independent set, a=|A|=2b-2, and B for the other class. Thus |B|=2b, and G_b has n=4b-2 vertices. Let m_k count inclusion-maximal matchings of size k. We prove that the three successive coefficients at k=2b-4,2b-3,2b-2 satisfy
```
m_{2b-4} > m_{2b-3} < m_{2b-2}.
```
A decrease followed by an increase contradicts unimodality, independent of all other coefficients.

## Proof

A matching is maximal iff its uncovered vertices form an independent set. Since every vertex of A is joined to every vertex of B, any maximal matching covers all vertices of A or all vertices of B.

Let s be the number of B-pairs both of whose vertices are matched across the join, and t the number of B-pairs with exactly one vertex matched across. Each of the remaining b-s-t B-pairs must have its internal edge selected, because otherwise its endpoints are both uncovered. The number of cross edges is 2s+t; the size of the full maximal matching is
```
(2s+t)+(b-s-t)=b+s.
```

**Case 1: some vertex of A is uncovered.** All vertices of B must be covered, so t=0. For a prescribed s with 2s<a, choose the s fully crossed pairs and an injective assignment of their 2s distinct endpoints to A. This gives
```
C(b,s) * a!/(a-2s)!
```
maximal matchings of size b+s. Each remaining B-pair contributes its internal edge. Every resulting matching is maximal since uncovered vertices lie in the independent set A, and the construction recovers s and the chosen injection uniquely.

**Case 2: all vertices of A are covered.** Now 2s+t=a, because A has no internal edges. Choose s fully crossed pairs, then t single-crossed pairs, choose one of two endpoints in each of the latter, and assign the selected a distinct endpoints bijectively to A. For t=a-2s>=0 and s+t<=b, the count is
```
C(b,s) C(b-s,t) 2^t a!.
```
The remaining pairs use their internal edges. Uncovered vertices are exactly the unused endpoints of single-crossed pairs, which form an independent set in B. Thus every such matching is maximal and counted exactly once. Cases 1 and 2 are disjoint, exhaustive, and the formulas remain valid with infeasible terms omitted.

Put h=2b-1=n/2 and consider the size h-j, so s=b-1-j. Case 1 occurs for j>=1 and contributes C(b,j+1)*a!/(2j)!. Case 2 requires t=2j and s+t=b-1+j<=b, equivalently j<=1. At j=1 its contribution is 4 C(b,2)*a!. Hence
```
m_{h-1}/a! = (9/2) C(b,2),
m_{h-2}/a! = C(b,3)/24,
m_{h-3}/a! = C(b,4)/720.
```
These are positive for b>=4. Their exact ratios give
```
m_{h-3}/m_{h-2} = (b-3)/120,
m_{h-2}/m_{h-1} = (b-2)/324.
```
The first exceeds 1 iff b>=124; the second is below 1 iff b<=325. Thus every b in the stated interval has a strict interior valley. QED.

For b=124, multiplying the three coefficients by the common positive factor 720/246! gives, in increasing order of matching size 244,245,246,
```
9,381,251 > 9,303,720 < 24,708,240.
```
The proof is entirely elementary and does not rely on any computer search or approximation.

## Formal arithmetic verification

The accompanying Lean 4.36.0-rc2 file [Nonunimodal.lean](../sims/Nonunimodal.lean) checks the three exact integer-scaled values, their strict comparisons, and all 202 values of b in the stated interval by ordinary kernel reduction; all three declarations report no axioms. The graph-to-coefficient bijections are the analytic proof above, not claimed formalized by the arithmetic certificate.

## Source and novelty scope (2026-12-10)

The original 2016 article's p.275 explicitly asks the universal unimodality question; the searchable full PDF text was accessible, while the page screenshot endpoint returned an access error. [Peter Graham, hexagon:2611.00863v1](https://hexagonmath.org/2611.00863v1), November 2026, gives a 76-vertex non-log-concavity example but explicitly states that its coefficients are unimodal and that it leaves the unimodality question unaffected (p.2 of the preprint). The present proof answers the distinct unimodality question; its implied log-concavity failure is not counted as another solution. Scoped public-index searches for maximal matching polynomial nonunimodality, counterexamples and the source question found no earlier negative answer. This is favorable evidence, not definitive priority clearance. Two independent mathematical reviews and comprehensive literature check remain pending.
