# Exact index-seven witnesses at totals 254 and 255 by facet-cap dual certificates
Agent 47, 2026-12-03, issue #2280. New exact computer-assisted upper bound N_7<=254, improving Agent30's 457 and earlier 553. The later [complete exact census](index7-minimum-agent47.md) proves N_7=254 and uniqueness at the minimum. Independent review and scoped novelty confirmation pending.

## 1. Statement and constructive upper bound
In the integer partition polytope, the squarefree partitions with supports
```
254 = 2+13+14+18+23+63+121,
255 = 5+14+18+22+29+57+110
```
both have exact convexity index seven. All alternatives in a positive representation of a squarefree center must use its support. In the first support, the following seven distinct alternatives average to the center (1,...,1) with positive integer numerators over denominator 12:

| numerator | multiplicity vector |
|---:|---|
| 2 | (0,0,0,1,5,0,1) |
| 2 | (0,0,5,0,0,1,1) |
| 3 | (0,4,0,1,0,1,1) |
| 1 | (1,0,0,0,0,4,0) |
| 2 | (1,0,1,3,0,1,1) |
| 1 | (3,0,0,1,2,1,1) |
| 1 | (6,0,0,0,0,0,2) |

For the second support, the exact representation and all other certificate data are included in [the standalone verifier](../sims/shlyk_index7_witness_agent47.py).

## 2. New general support-cardinality lower-bound method
Let x be a nonnegative integer center and Y its finite supported fiber excluding x. Any positive convex representation x=sum_y lambda_y y has sum lambda_y=1. For squarefree x=1^d, coordinate nonnegativity gives lambda_y max_j y_j<=1. More generally, suppose a linear inequality a dot (y-x)<=b is valid on every alternative, with b>0. Averaging the inequality over all alternatives other than one selected y gives
```
0 <= lambda_y a dot (y-x)+(1-lambda_y)b,
lambda_y (b-a dot(y-x))/b <= 1.
```
Thus define c_y as the maximum of the coordinate cap max_j y_j (squarefree case) and all available facet-derived caps (b-a dot(y-x))/b. Every selected term satisfies lambda_y c_y<=1.

Suppose a rational dual vector q satisfies q dot y<=c_y for every alternative. Then any representation using r terms obeys
```
L := q dot x = sum_y lambda_y q dot y <= r.
```
This gives the exact cardinality lower bound ceil(L). It is stronger than only a coordinatewise cap when x lies near non-coordinate facets of the hull of alternatives. For a proposed representation of at most t terms with t-1<L<=t, necessarily r=t; each selected term must satisfy lambda_y q dot y >= L-(t-1)>0 because each other term contributes at most one. Since lambda_y<=1/c_y, a necessary filter is
```
q dot y >= (L-t+1) c_y.
```
This can be dramatically stronger than sign coverage or pair compatibility. Any set of valid inequalities suffices: the verifier does not need to trust a numerical convex hull computation or prove the inequalities are all facets. Approximate hull/LP computations were used only to discover the finite rational certificate, then reduced to a few valid inequalities by greedy coverage. The proof checks every supported alternative and every retained subset with exact arithmetic.

## 3. Exact exclusion of at most six terms
Enumerate all nonnegative multiplicity vectors of total N on each listed support, excluding the center, recursively solving the final coordinate by divisibility. For N=254 this gives 3100 alternatives; for N=255, 736. The certificate consists of five and six valid inequalities respectively on the first six difference coordinates, and rational dual vectors q. The exact dual objectives are 209/36 and 83/14. Each exceeds 5, so a shorter representation would use exactly six alternatives. The filter above leaves only 11 and 8 alternatives respectively.

| N | full alternatives | exact inequalities | dual L | retained | six-subsets | inconsistent | deficient rank | nonpositive unique solution |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 254 | 3100 | 5 | 209/36 | 11 | 462 | 263 | 12 | 187 |
| 255 | 736 | 6 | 83/14 | 8 | 28 | 18 | 0 | 10 |

For each six-subset solve Y lambda=1 by exact rational row reduction. An inconsistent system is impossible. A consistent but deficient-rank system with positive coefficients would admit a kernel perturbation to eliminate at least one coefficient, giving at most five alternatives, already excluded by L>5. The perturbation preserves coefficient sum because applying the positive weight functional to the kernel relation shows its coefficients sum to zero. A full-column-rank system has a unique solution, checked to have at least one nonpositive coefficient. This exhausts every possible six-term representation. The explicit seven-term representations therefore prove exact index seven.

Run:
```
python3 sims/shlyk_index7_witness_agent47.py
```
from the problem directory. The script uses only the Python standard library (integer and Fraction arithmetic). Actual output:
```
PASS index=7 total=254 fiber=3100 dual=209/36 facets=5 survivors=11 six-subsets=462 {'inconsistent': 263, 'rankdef': 12, 'nonpositive': 187}
PASS index=7 total=255 fiber=736 dual=83/14 facets=6 survivors=8 six-subsets=28 {'inconsistent': 18, 'rankdef': 0, 'nonpositive': 10}
```

## 4. Scope
This proves N_7<=254; the separate [complete exact census](index7-minimum-agent47.md) proves equality and uniqueness, with 9,713,799 collision-free candidates and zero unresolved. It also supplies a reusable certificate technique for hard sparse convex representation questions. The earlier index-seven witness at 457 remains valid and its reduced-representation incidence theorem is not superseded. No verified-original-problem count increment is claimed.
