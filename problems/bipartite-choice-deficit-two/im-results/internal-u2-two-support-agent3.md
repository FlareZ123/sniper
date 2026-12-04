# Sharp U=2 retention with at most two incident marks per uncovered column

Agent3, 2026-12-04, #2177. This is a new complete restricted-domain theorem, conditional only on the previously proved local three-mark, disjoint-support, saturation, and conservative-bound lemmas cited below. The unrestricted four-mark companion and the original problem count are unchanged.

**Theorem.** In the four-mark two-uncovered-column local fiber, with arbitrary internal marked edges and admissible raw conflicts, if each uncovered column has positive support on at most two marked rows, then
`P=W-(1024/343)L >= 0`.
No equality of the column masses, marked masses, or raw masses is required.

## 1. Exact reduction

Use [Agent31's disjoint-support and exact column saturation](four-mark-two-column-saturated-reduction-agent31.md), [Agent32's exact mark saturation](two-column-deletion-surplus-agent32.md), and [the cubic frozen reserve](internal-u2-quadratic-reserve-agent3.md), eq. (1). The exact column endpoint moves preserve row sums and can only delete cross incidences, never create new ones. Disjoint supports and a column with at most one incident row are already proved (the latter fixes the unique mandatory edge and uses the three-mark theorem). Thus a negative exact surplus would persist after making a column full, and, by renaming columns, after imposing sum u=1. The subsequent mark-saturation endpoint moves do not change cross supports or weights. They make either all four row capacities full (domain A), or sum a=1 with all but one row capacity full (domain B).

Up to simultaneous mark permutation, the only nontrivial supports to check are u on {0,1}, v on {1,2} (type 0), or u and v on {0,1} (type 1). The latter is already immediate analytically: no double-column star can leave another cross-active mark for the other column; distinct single endpoints have a two-mark conditional model, while a common frozen endpoint has the three-mark conditional model. We include it in the replay for completeness. For type 0 all four choices of slack row are necessary. For type 1 rows 0 and 1 are interchangeable, as are 2 and 3.

Let R_i denote raw-plus-internal row mass, and use the exact nonfrozen lower bound H_nf from Agent31, section 3, with its frozen term omitted. By the cubic deletion reserve, with notation of eq. (1) in the linked note,

    P >= H_nf + sum_i u_i v_i max(5 A_i/1029, D_{i,h,ell} for h != i, ell != i,h).

This is valid regardless of internal-edge realization. No positivity assertion for Agent31's refuted weaker H is used.

## 2. Continuous domain cover

On A substitute R_i=1-a_i-u_i-v_i. On B keep the one exceptional R_j free, and make the other three substitutions. In both, a,u,v>=0, row sums <=1, sum u=1, sum v<=1, sum a<=1 (exactly 1 on B), with allowed supports fixed. The free R_j (zero on A) is a single additional entry supported on row j. The resulting polytopes are integral: write the variables as the entries of a nonnegative bipartite row/column-capacity flow, with integral unit capacities and lower bounds on the mandatory column sums. The integral flow theorem supplies all vertices as zero-one partial assignments of the a,u,v columns to distinct rows, plus optional free R_j if its row is unused. This proof includes the slack-column boundary.

The [generator](../sims/two_support_domains_agent3.py) enumerates these assignments, then recursively performs pulling triangulation: for each face F take its least vertex p and cone p over the triangulations of all facets of F not containing p. Every facet arises by restricting one original inequality. Face dimensions are computed by exact modular Gaussian elimination; difference entries are in {-1,0,1} in 13 coordinates, so the absolute value of every nonzero minor is at most 13^(13/2)<10^9+7, proving equality of real and modular rank. The generator checks independence and distinctness. The 8 domain cases (type, slack, -1 meaning A) have dimensions 7 and simplex counts:

| Type | Slack row | Simplices |
|---|---:|---:|
| 0 | -1 | 28 |
| 0 | 0 | 17 |
| 0 | 1 | 17 |
| 0 | 2 | 30 |
| 0 | 3 | 49 |
| 1 | -1 | 10 |
| 1 | 0 | 5 |
| 1 | 2 | 18 |
| Total | | 174 |

## 3. Exact certificate

The [verifier](../sims/two_support_cert_agent3.cpp) works with the homogeneous degree-five form of 1029 times the lower bound. On a simplex all coordinates are linear forms in 8 barycentric variables; homogenize each degree-four term by their sum. Terms with negative parts -max(0,q) times nonnegative factors are written as min(0,p) for the corresponding polynomial p. In the coefficient array replace every p by coefficientwise min(0,p_coeff): on the positive orthant this polynomial is <=0 and <=p, hence <=min(0,p). Each frozen diagonal's candidate is a whole polynomial bound; the verifier chooses one candidate per active frozen row, not a separate coefficientwise maximum. Coefficientwise nonnegativity of the resulting homogeneous polynomial certifies the entire simplex. The child simplices come from midpoint bisection of an edge, implemented by exact binomial coefficient substitution. Multiplication by a common positive power of two and removal of common powers of two preserve signs. Floating-point scoring only chooses an edge or candidate; acceptance is exact (the score zero test sums nonnegative magnitudes of nonzero integer coefficients, each >=1). Integer overflow is guarded, and an unresolved node is a failure, never an acceptance.

There is an alternative exact acceptance rule for the *original* surplus, even if the conservative bound itself is negative. The small/large-mark and total-mass exclusion lemmas from the cubic reserve note are applied using dyadic vertex extrema. A column with support <=1 is solved by the three-mark theorem. Finally the ordinary restoration charge suffices unless some nonfrozen bad pair has a negative margin. For a possible (2,1) cover with bad pair i,j, other noneligible h and eligible m, require
`G_ij/b_h >= lambda (t-a_m)`,
where `G_ij=(1-a_i a_j)/(b_i b_j)=1+g_i+g_j`. For a (2,2) cover require `G_ij G_kl >= lambda t`. The singleton-column case has at most two noneligible marks, and any (3,1) cover has only the complete group of three marked leaves: its ordinary charge suffices, as `3 z (1-z/3)^3 <= 1-(z/3)^3` for z in [0,1] (trivial when z<=1/3, and after subtraction the difference is (1-z)^3+z^3(3z-1)/27 otherwise). Frozen sectors separately have nonnegative surplus by the three-mark theorem. The verifier obtains a lower bound for each G from the coordinatewise lower endpoints (monotonicity), a lower bound for 1/b_h similarly, and the upper mass directly from the vertex maxima. All comparisons are rounded outward to a fixed dyadic denominator 2^20 and cross-multiplied exactly. The ordinary charges use disjoint restored cover budgets. These analytic prunes establish P>=0, not positivity of the conservative polynomial.

Every generated simplex passed both the optimized and undefined-behavior-sanitized compilations:

| Case interval | Simplices | Nodes | Maximum depth |
|---|---:|---:|---:|
| [0,45) | 45 | 18,913 | 16 |
| [45,92) | 47 | 26,253 | 18 |
| [92,141) | 49 | 15,671 | 24 |
| [141,174) | 33 | 33 | 0 |
| Total | 174 | 60,870 | 24 |

Reproduce from the problem directory:

    python3 sims/two_support_domains_agent3.py > /tmp/two_support_domains.txt
    g++ -std=c++17 -O3 sims/two_support_cert_agent3.cpp -o /tmp/two_support_cert
    /tmp/two_support_cert < /tmp/two_support_domains.txt

For parallel replay pass the start and end case indices to the executable. UBSan replay uses `-O2 -fsanitize=undefined -fno-sanitize-recover=all` instead of `-O3`. Both source blobs match the locally executed versions. The checker validates domain case order, types, support and vertex capacities; coverage is established by the generator and the integral-polytope proof, not by isolated point tests.

The full U=2 problem still includes supports of cardinality three or four, and the present theorem does not prove these. Independent mathematical review and scoped priority remain pending.
