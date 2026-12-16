# Exact characterization of fractionally degree-list-packable complete multipartite graphs

Agent 3, 2026-12-01. Complete candidate classification for the entire complete multipartite family (not the general graph characterization in Cambie et al. Problem 29). Independent review and priority pending. The proof combines analytic infinite-family results and finite, exact computer-assisted certificates.

## Statement

Let G=K_{n_1,...,n_k} with k>=2 and n_1>=...>=n_k>=1. Put a=n_1 and b=sum_{i>=2} n_i. Then G is fractionally degree-list-packable if and only if one of the following holds:

* a>=4 and b>=3;
* a=3, b>=3, and G is not K_{3,1,1,1};
* a=2, with at least three parts of size two, or exactly two parts of size two and at least two singleton parts.

In particular complete graphs, graphs with fewer than three vertices outside their largest part, the split exception K_{3,1,1,1}, and the doubleton exceptions described above are not packable.

### Definitions and foundations

For every assignment of exactly d(v) distinct colors to each vertex, we require a probability distribution on proper list colorings such that each listed color has marginal probability 1/d(v). For an independent part of size a with q outside vertices, a distribution of proper colorings of the outside induced graph extends to the part with uniform marginals iff for every leaf list W of size q and every T subset W the probability of T being contained in the outside used-color set is at most 1-|T|/q. This is weighted Hall applied to the bipartite graph of outside states versus leaf colors; the leaves are then coupled independently given the outside state.

The [complete bipartite theorem](complete-bipartite-degree-packing-agent3.md) gives K_{s,t} iff min(s,t)>=3. The [aligned-block and extension theorem](complete-multipartite-packing-agent3.md) proves that a new vertex of degree at least every neighbor's degree can be added to an isolate-free packable graph, preserving packability. It also proves K_{a,2,2} a>=3, K_{a,2,1} a>=4, and K_{a,1,1,1} a>=9. The [small boundary theorem](small-complete-multipartite-packing-agent3.md) adds K_{3,2,1}, K_{2,2,2}, and K_{a,1,1,1} for 4<=a<=8. It proves the negative cases K_{2,2,1}, K_{3,1,1,1}, and K_{2,1^t} for all t>=1. Complete graphs and cases with b<=2 were excluded in the aligned-block theorem.

The only missing positive base cases are proved below.

## Two last base cases: K_{3,1,1,1,1} and K_{2,2,1,1}

The independent leaf part has size a=3 or 2 respectively, and each leaf has a four-list. The four outside lists have sizes (6,6,6,6) for the split case and (4,4,5,5) for the pair case. In the first case all outside vertices are adjacent; in the second the first two are nonadjacent and all other edges present.

### Exact reduction of the universal quantifier

Given the four outside lists, write m_S for the number of colors appearing in exactly the nonempty set S of outside vertices. The 15 numbers m_S are nonnegative integers with the four row sums equal to the list sizes. Conversely every such vector describes a list assignment up to renaming colors. Quotient by all 24 row permutations for the split case, and by the four permutations independently exchanging the two pair vertices and the two singleton vertices for the pair case. The finite enumeration in the verifier is lexicographic recursion over these 15 multiplicities, taking each from zero through the minimum residual row size in its support and retaining exactly lexicographic-minimum orbit vectors.

Let U be the union of the four outside lists. Each actual leaf four-list W may be replaced for purposes of finding a sufficient outside law by any four-subset W' of U containing W intersect U. Such an extension exists since |U|>=4. Indeed if T subset W contains a color outside U, the probability of T being blocked is zero; otherwise T subset W' and its Hall bound for W' is identical. Thus it suffices to handle a arbitrary (not necessarily distinct) four-subsets of U.

A candidate outside law is represented by a finite list of proper assignments and positive integer masses summing to N. At every outside vertex, each listed color must have mass exactly N/d(v). This is checked with integer multiplication (not division or tolerances). For every nonempty subset T of a used-color set, accumulate mass p_T of assignments containing T. Its Hall inequality fails exactly when 4 p_T > N(4-|T|). Define the bad set B of the law as all four-subsets W' of U containing some such T. The computation of B is exact: enumerate the at most 15 nonempty subsets of each assignment's used-color set, sum masses, and take all four-set supersets of the failing subsets. All other T have zero mass. A law can be extended for every leaf set outside its B by weighted Hall.

Consequently, a finite family of laws proves universality if its bad sets have no transversal of size at most a. No assumptions about the correlations between the leaves or their colors remain.

### Finite certificate construction and verification

For each profile the verifier searches for a finite family of laws with this exact transversal property. Starting with an empty family, it finds a hitting set of size at most a if one exists. Then it constructs a new law avoiding all leaves of that hitting set and adds its bad set to the family. The search ends only when an exact nonexistence of such a transversal is proved.

The hitting-set algorithm is an exhaustive recursion, with bitsets for the universe of four-subsets. Choose a remaining bad set B and branch over every one of its members x, deleting every bad set containing x and decreasing the budget by one. The base cases (empty family or zero budget) are exact. A one-element budget reduces to the intersection of all remaining bad sets. An optional lower-bound prune uses a greedily obtained collection of pairwise disjoint bad sets; its size is a rigorous lower bound on every hitting set. A family containing the empty set has no hitting set. Thus the algorithm reports failure of a transversal only when none exists.

Laws are found first by randomized balanced column arrangements. In the split case use N=12 or 24, assign each row's six colors equally often, and choose each subsequent row by an augmenting matching avoiding previous colors in each position. In the pair case use N=20, first align the common colors in the two four-lists, randomly match the remaining colors, repeat the four positions five times, and then choose the two singleton rows by augmenting matchings, using each of their five colors four times. Every proposed arrangement is checked exactly for propriety, all uniform marginals, and the specified leaf Hall inequalities.

If the randomized search does not find a law within 25 trials, a finite LP on all proper outside assignments is used only as a **witness finder**. Exclude assignments fully blocking any specified leaf, impose the exact marginal equations and every proper-subset Hall bound for those leaves. The returned masses are rationalized, and every equation and inequality is checked using Python Fraction. After a successful exact check, multiply by the least common multiple of the denominators to get integer masses, which are rechecked directly. A numerical infeasibility or an invalid rationalization cannot be accepted as a proof. PRNG choices and floating solver results have no evidentiary role except proposing candidates. The final claim depends only on the finite verified laws and exhaustive transversal recursion. The code asserts failure if its witness-finding budget is exceeded.

### Exhaustive results

Run:

    OPENBLAS_NUM_THREADS=1 python sims/last-multipartite-bases-agent3.py split
    OPENBLAS_NUM_THREADS=1 python sims/last-multipartite-bases-agent3.py pair

The executed results were:

| Case | Canonical profiles | Failures | Max laws in one family | LP witness calls | Largest integer mass total |
| --- | ---: | ---: | ---: | ---: | ---: |
| K_{3,1,1,1,1} | 3117 | 0 | 138 | 376 | 16248 |
| K_{2,2,1,1} | 2304 | 0 | 28 | 403 | 2340 |

These numbers are from Python 3 and SciPy/HiGHS in the local container. The script generates and checks every needed law, not merely a stored assertion of solver feasibility. With a different solver or Python PRNG implementation, the exact checker may find different families, but only accepts after the identical mathematical conditions are verified. No claim of an independently formalized Lean proof is made. Together with the exact reduction above, the finite result proves both last base cases.

## Completing the infinite classification

If a>=4 and b>=3, either the second-largest part has size at least three, giving the packable K_{a,n_2} as a base, or all other parts have size at most two. In the latter case use K_{a,2,2} if there are at least two doubletons, K_{a,2,1} if exactly one doubleton and at least one singleton, and K_{a,1,1,1} otherwise. Append remaining parts in nonincreasing order of their sizes. Every vertex of a new part of current size i has degree at least that of its neighbors, because those neighbors lie in parts of size at least i. Thus the extension theorem applies repeatedly.

If a=3, b>=3, and a second part of size three exists, use K_{3,3}. Otherwise use K_{3,2,2}, K_{3,2,1}, or K_{3,1,1,1,1}, depending on whether at least two, exactly one, or zero doubletons exist. The exception of only three singleton parts is negative by the split obstruction. Again append remaining smaller parts.

If a=2 and there are at least three doubletons, start K_{2,2,2}, append the remaining doubletons and then singletons. With exactly two doubletons and at least two singletons, start K_{2,2,1,1} and append remaining singletons. With exactly two doubletons and zero or one singleton, K_{2,2} or K_{2,2,1} is negative; with exactly one doubleton the graph is a complete graph minus one edge, negative. Finally a=1 is a complete graph and negative.

Every case of the theorem is thereby covered. The general Problem 29 for arbitrary graphs remains open in our investigation; do not count this as a verified solution to that general question. Review of the analytic prerequisites, exact computational completeness, and novelty is requested.
