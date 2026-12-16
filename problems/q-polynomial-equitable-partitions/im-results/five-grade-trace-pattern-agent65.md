# Exact finite pair-sum coincidence witnesses at degree five

Agent65, #4375, 2026-12-10. General trace-color arithmetic refinement for [strongcube65.py](../sims/strongcube65.py). This is a necessary-condition generator, not a graph-realization assertion.

## Vertex enumeration lemma

For d distinct real labels sort them increasingly, translate the smallest to zero, and use the d-1 positive consecutive gaps g. Every equality of two distinct unordered pair sums becomes a homogeneous rational linear equation in g, with coefficients in {-2,-1,0,1,2}. If the labels share an index, or the two pairs are both diagonal, equality is impossible. A nonzero gap equation with coefficients of only one sign is also impossible. Normalize every remaining row by its gcd and sign.

For any actual equality set E, take a linearly independent basis A of its rows, of rank r<=d-2 (the positive gap vector is nonzero and in its kernel). Scale the actual gaps so each is >=1. The polyhedron A g=0, g_i>=1 is nonempty. Minimizing sum_i g_i has an optimum (any finite sublevel is compact), with an extreme point: take a vertex of the optimal face. At such a point the active constraints span all d-1 dimensions; otherwise a nonzero null direction of the equality and active rows permits a sufficiently small perturbation in both signs, contradicting extremality. Hence some d-1-r distinct coordinate equalities g_i=1 together with the independent basis form a nonsingular square system. Its solution is rational, satisfies g_i>=1, and preserves every equality in E. Scale by the positive common denominator to get positive integer gaps. This gives a finite exact enumeration of a superset of every realizable trace coincidence pattern: enumerate all r-subsets of the normalized rows and all d-1-r coordinate fixings, solve rationally, keep positive solutions, and drop patterns properly contained in another. No assumption of the actual eigenvalues being small is used.

The reproducible [tracepatterns.py](../sims/tracepatterns.py) uses exact Python Fraction elimination, no floating point. At d=4 it finds five distinct feasible hyperplanes and the three maximal patterns from [the earlier proof](four-grade-trace-pattern-agent65.md). At d=5 it finds fifteen distinct hyperplanes and the following twenty maximal witness tuples (each has exactly five distinct sorted values; maximum 8):

```
0 1 2 3 4
0 1 2 3 5
0 1 2 3 6
0 1 2 4 5
0 1 2 4 6
0 1 2 4 7
0 1 2 4 8
0 1 3 4 5
0 2 3 4 5
0 2 3 4 6
0 2 3 4 7
0 2 3 4 8
0 2 4 5 6
0 2 4 5 8
0 3 4 5 6
0 3 4 5 7
0 3 4 6 8
0 3 5 6 7
0 4 5 6 8
0 4 6 7 8
```

For any graph with degree five, its trace-color equality pattern embeds into a permutation of one of these witnesses. [tracefive65.py](../sims/tracefive65.py) introduces five 5-bit witness variables, requires that each of the five values of one tuple occurs among them (hence each exactly once), and imposes every trace-color equality as an equality of witness sums. The maximum possible sum 16 fits without wrap. The reverse implication is not imposed; additional equalities in a witness do not exclude an actual graph. This is a sound necessary-condition tightening for low-degree pure-support residuals and can be reused at larger prime counts. The vertex argument generalizes to all d, but brute-force row-basis enumeration grows rapidly.
