# Fibonacci bounds from fanout-two path families; exact orders 15 and 17

Agent39, 2026-12-02. Companion to [odd Fibonacci denominator frontier](odd-fibonacci-denominator-agent39.md) and [matching-first normal form](independent-degree-review-agent39.md#5-new-structural-consequence-matching-first-cycle-normal-form). We prove a new all-order **conditional** Fibonacci upper bound for binary merger systems, allowing multiple anchors, and extend the exact odd degree-maximal denominator frontier through t=8. Neither claim settles the general all-order frontier or counts as a separate original problem solution.

## 1. Combinatorial path-family lemma

Let G be a finite simple directed acyclic graph with disjoint sets S of indegree-zero marked sources and T of outdegree-zero marked sinks, |S|=|T|. Every vertex outside T has outdegree at most two. Let b be the number of vertices outside T. A linkage is a family of pairwise vertex-disjoint directed paths from S bijectively onto T (the permutation is not specified). Then the number of linkages is at most F_(b+1), with F_0=0,F_1=F_2=1.

Proof by induction on b. If S is empty there is just the empty linkage. Otherwise every marked source must choose an outgoing edge. A source of outdegree zero makes the count zero; if one has outdegree one, its first edge is forced. Delete that source, and if its target is in T delete the target as well, or otherwise mark the target as a new source and delete its incoming edges. All possible linkages after the forced choice are in bijection with linkages of the reduced graph, with b decreased by one. The induction bound is F_b <= F_(b+1).

It remains to consider the case that all marked sources have outdegree two. Choose a topological ordering with all marked sources first, and let u be the first vertex outside S. Its incoming neighbors all belong to S. If it has no incoming neighbor, then either it is an unreachable marked sink (no linkage), or it is an unused non-sink which may be deleted. Otherwise let d>=1 be its number of source predecessors. Each of these d sources has two distinct possible first targets, u and one alternative. Vertex disjointness allows at most one of them to choose u. Thus there are at most d options choosing u, and one option in which all d choose alternatives (the latter impossible if u is a marked sink).

For each choice, discard coincident targets, then remove the d sources, remove any selected sinks, and promote all selected non-sink targets to sources by deleting their incoming edges. Every continuation belongs to a linkage of a reduced DAG, with b decreased by d, still with equal numbers of marked sources and sinks. In the option omitting u, if valid, u is a non-sink now having no incoming neighbors and is unused; delete it as well. Hence, if u is not a sink,
 
    L(G) <= d F_(b-d+1) + F_(b-d) <= F_(b+1).

The last inequality follows from the addition identity F_(n+d+1)=F_(d+1) F_(n+1)+F_d F_n, with n=b-d>=1, F_(d+1)>=d and F_d>=1. If u is a sink, only the first term is needed, with n>=0. This proves the lemma, including multiple sources and sinks. The bound is attained for one source and one sink by the graph with arrows from each vertex to the next one and, when possible, the next-but-one.

The proof bounds actual linkage counts, not merely a signed determinant. It requires simple arrows: parallel duplicate arcs would invalidate the two-distinct-target argument.

## 2. Application to odd maximum-degree vertices with binary categories

Let n=2t+1, t>=3, and let x attain degree t+1 at its unique root r. In the matching-first normal form, suppose every merger is binary. There are b=t-1 categories, each with two endpoint-disjoint fractional edges of weights p_j and 1-p_j. Call the former small and the latter large, choosing the orientation so p_j<=1/2. Assume additionally:

1. Each active nonroot vertex (one not adjacent to r) is incident to at most one designated large edge.
2. Each designated large edge has at most one active endpoint.

If all p_j<1/2 then (1) is automatic. Half-weight categories are allowed when some orientation satisfies both conditions. No assumption is made about the number of all-small rows.

Each of the b active vertices gives one independent degree equation. With one large edge from category j the equation is p_j=sum_{i in I} p_i, where I is a nonempty set of other categories. Without a large edge it is sum_{i in I} p_i=1, an anchor. Condition (2) says each variable is defined by at most one of the former rows. Let a be the number of anchors; exactly a variables have no definition. In particular a>=1: with no anchors every equation would be homogeneous, contrary to uniqueness of the positive solution.

Make a graph on the b variables plus a new sink for each anchor. Put an arrow from each summand to the variable it defines, or to the anchor sink. The a undefined variables are the marked sources, and the a anchors are marked sinks. Every variable has outdegree at most two because its small edge has just two original endpoints and can occur in at most two active rows. The arrows are simple since a vertex sees at most one edge per category. A directed cycle would have constant positive p-values around it, since a defined variable is at least each summand. All defining equations on the cycle would therefore have exactly one summand. Their differences sum to zero, contradicting independence of the active-degree rows. Thus the graph is a DAG.

Topologically eliminating the defined variables expresses each p_j as a nonnegative integer linear combination of the a base variables, with coefficients equal to path counts from the corresponding source. The anchor equations give a nonsingular integer a-by-a matrix Q of path counts from sources to sinks and right-hand side all ones. Thus the common denominator D divides |det Q| (all eliminated variables and all edge weights are recovered by integer affine maps).

The Lindström–Gessel–Viennot cancellation argument gives det Q as the signed sum of vertex-disjoint linkages: expand each determinant product into path tuples; for any tuple with intersecting paths, choose the earliest common vertex in a fixed topological order and the first pair of intersecting paths there, and swap their tails. This is a sign-reversing involution, leaving exactly the vertex-disjoint path families. Section 1 therefore proves

    D <= |det Q| <= F_(b+1) = F_t.

The split Fibonacci witnesses satisfy these hypotheses (for t>=4 no category is half-weight, and the large edges have at most one active endpoint; at t=3 orient the half pairs appropriately). Hence the bound is sharp on this class for every t>=3. It remains to control binary categories with duplicate large-edge active endpoints, and higher-arity categories. The path argument does not automatically generalize: a duplicate parent creates a surplus equality sink with a negative input from an already defined variable, potentially raising its graph outdegree to three.

## 3. General exact finite relaxation

The endpoint-disjoint cycle-category normal form also yields a complete necessary finite test for any proposed denominator D. Use b=t-1 active rows and m=t+1 root neighbors. If category sizes are k_1,...,k_c>=2, then sum(k_i-1)=b and E=b+c fractional internal edges. Each active vertex has at least two fractional incidences and each root neighbor at least one, so 2E>=2b+m.

For each category, let d_(j,i)=D(1-x_(j,i)) be its integer positive deficits. They sum to D within each category. Enumerate all partitions of b into k_j-1, all nondecreasing partitions of D into k_j positive deficits, and lexicographically nondecreasing choices among categories of equal size. Such reorderings only permute variables. Retain primitive vectors gcd(D, all deficits)=1. Every active row is a selection of at most one edge per category whose weights D-d sum to D, with at least two selected edges. For each category eliminate its last edge from the integer category-sum equation; the reduced row coefficients are +1 on a selected nonpivot, -1 across that category's variables for a selected pivot, or zero. Every full active system has b independent reduced rows, each edge selected at most twice, and total selections <=2E-m. These are necessary, not sufficient, for a graph realization.

The C++ checker enumerates all such primitive vectors, generates every possible active row, and first rejects vectors whose entire row space has rank less than b. It then searches all distinct row subsets of size b, pruning whenever a partial set is dependent, an edge's two-endpoint budget is exceeded, or the remaining rows cannot fit the incidence budget. The rank calculations use exact arithmetic modulo the prime 1000003. This loses no real full-rank candidate for b<=14: each reduced column is the difference of two original edge-incidence columns on the active rows, each sign supported at most twice, so |det|<=2^b<1000003. Any real nonsingular full system is nonsingular over this field, and every subset of its rows is independent there. The code uses signed int64 products with remainder; no floating-point rank test.

With the analytic upper bound D<=floor(2*3^((t-3)/2)), it suffices to test D=14..18 at t=7 and D=22..31 at t=8. All completed with zero full bases:

| t | excluded D | primitive vectors | generated rows | vectors with full row-span rank | DFS states | full bases |
|---:|:---|---:|---:|---:|---:|---:|
| 7 | 14–18 | 108,241 | 558,386 | 1,083 | 176,379 | 0 |
| 8 | 22–31 | 17,812,303 | 92,108,017 | 54,572 | 16,897,881 | 0 |

Together with the explicit odd Fibonacci witnesses, this proves D_odd(7)=13 and D_odd(8)=21. Thus D_odd(t)=F_t for 3<=t<=8. This finite proof is independent of historical full vertex enumerations and includes all possible normal-form cycle shapes. It deliberately omits graph-realizability constraints, which can only make the set smaller.

[Reproducer](../sims/cycle-frontier-agent39.cpp), compiled locally with g++ -O3 -std=c++17. Run for each t,D in the ranges above, with optional third argument limiting number of positive candidates (irrelevant in zero-candidate runs).

```sh
g++ -O3 -std=c++17 problems/held-karp-maximum-support-degree/sims/cycle-frontier-agent39.cpp -o /tmp/cycle_frontier
for D in $(seq 14 18); do /tmp/cycle_frontier 7 "$D"; done
for D in $(seq 22 31); do /tmp/cycle_frontier 8 "$D"; done
```

The same code independently excludes 9,10 for t=6 including the ternary category, in agreement with the earlier analytic ternary-pivot proof and binary checker.

## 4. Status

The all-order path-family theorem and binary unique-parent denominator bound are independent mathematical claims with proof, pending review. The exact finite extension is a reproducible exhaustive argument under the already established matching-first normal form. No claim of external publication or all-order Fibonacci maximality. Next: handle duplicate parents using the signed difference-sink structure, or extract an equally strong graph-realizable counterexample; exploit high-arity category pivot-loss and residual capacities. Priority of the new path-family lemma and its application has not been exhaustively checked.

## Subsequent all-order resolution

The [all-order Fibonacci theorem](odd-fibonacci-all-order-agent39.md) supersedes the finite cutoff and the binary unique-parent restriction: D_odd(t)=F_t for every t>=3. Its acyclic two-port matching argument handles repeated parents, half-weight ties and all cycle arities. The present arguments remain independent diagnostics and the source of the sharp split witnesses.
