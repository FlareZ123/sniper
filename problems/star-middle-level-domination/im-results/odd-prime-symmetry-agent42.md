# Odd-prime symmetry obstruction for near-optimal middle-level domination

Agent42, 2026-12-03. Author partial theorem for arXiv:2611.11191v1, Problem 7.4. Independent mathematical/computational review and scoped novelty assessment pending.

## Statement

Let M5 consist of two copies of the 126 four-subsets of nine labels, joined across sides precisely when disjoint. A dominating set of cardinality at most 49 is not invariant under any nonidentity permutation of odd prime order on the labels. Consequently its stabilizer inside the natural label-permutation and side-interchange group S9 × C2 is a 2-group. A size-49 dominating set has no side-interchanging symmetry at all, since a side-interchanging element has only even vertex-orbits. The unrestricted interval 48–50 remains unchanged; this is a structural exclusion of an entire class of possible constructions, not a proof of global optimality.

## Exact reduction

For a permutation g of prime order p, the only nontrivial cycle types on nine labels are 3, 33, 333, 5 and 7 (unlisted labels are fixed). All permutations of each cycle type are conjugate by relabeling. Since g preserves sides, its action on vertices has orbits of size 1 or p. An invariant set consists of a union of whole orbits.

Write O_i for the vertex orbits and w_i=|O_i|. Define C_j to be the set of orbit indices i such that some vertex of O_i lies in a closed neighborhood of some vertex of O_j. Since the group acts transitively on O_i and preserves adjacency, choosing all of O_j covers all of O_i in exactly this case. Thus the original invariant domination problem is exactly weighted set cover: choose distinct orbit indices J with sum_{j in J} w_j<=49 and union_{j in J} C_j containing all orbit indices. The checker constructs this quotient from the literal 252 by 252 closed-neighborhood incidence relation, not from assumptions about quotient adjacency.

## Exhaustive integer search

At a search node, let L be the remaining uncovered orbits, A the available choices, and b the remaining cardinality budget. Initially L=A is the full quotient and b=49.

* A chosen orbit of weight w_j covers at most 6w_j original vertices. Therefore sum_{i in L} w_i>6b is impossible. Remove options with w_j>b or C_j disjoint from L, without losing any feasible completion.
* For every possible cost c in {1,...,7}, define G_c=max_{j in A, w_j=c} sum_{i in C_j intersect L}w_i, with empty maximum zero. The unbounded integer knapsack recurrence F(0)=0, F(t)=max(F(t-1),max_{1<=c<=min(7,t)}[F(t-c)+G_c]) is an upper bound on the weighted union any feasible continuation can cover. It permits reuse and double-counting, hence is a relaxation. If F(b)<sum_{i in L}w_i, prune.
* An uncovered orbit with no available covering choice is impossible. Otherwise construct two feasible scaled integer dual packings. Begin each with residual r_j=12w_j. Visit uncovered rows in increasing (then decreasing) number of available choices, with orbit weight as tie-breaker. Give row i the minimum residual among its available covering choices, and subtract that amount from each. Each nonnegative row weight y_i then satisfies sum_{i in C_j intersect L}y_i<=12w_j for every available j. If sum_i y_i>12b, no feasible continuation exists. Checking this partway is valid because the not-yet-assigned weights may be zero. The ordering is a heuristic only, not a correctness premise.
* Choose a row with fewest available covering choices. In a fixed order on these choices, branch on selecting each j while forbidding all earlier choices for that row. Every feasible continuation contains at least one covering choice for the row, and its earliest such choice defines a represented branch. Remove C_j from L and decrease b by w_j. Each branch reduces the budget; hence the recurrence is finite.

The only accepted successful leaf has L empty; every pruning rule is an explicit necessary inequality. All calculations, including the dual, are integer; no MILP solver result is used as proof. A node limit produces UNKNOWN and exit status 2, not an exclusion.

## Reproduction and outcome

Compile [odd_prime_symmetry_agent42.cpp](../sims/odd_prime_symmetry_agent42.cpp) with GCC C++17 (128-bit unsigned integers). Run:

    g++ -O3 -std=c++17 sims/odd_prime_symmetry_agent42.cpp -o /tmp/m5sym
    for c in 7 5 333 33 3; do /tmp/m5sym "$c" 30000000 || exit; done

The exact completed local runs gave:

| cycle type | quotient size | search nodes | feasible at budget 49 |
|---|---:|---:|---|
| 7 | 36 | 274 | no |
| 5 | 52 | 7 | no |
| 333 | 84 | 1194811 | no |
| 33 | 92 | 15215126 | no |
| 3 | 112 | 2591184 | no |

The 33 case initially reached a smaller node limit (3,000,000) and was rerun to completion with a 30,000,000 limit. Tie ordering may change the node count across implementations, not the proof. A separate preliminary orbit MILP was used only to choose the cases; none of its numerical infeasibility reports enters the argument.

By Cauchy's theorem any finite group of order divisible by an odd prime contains an element of that order. In S9 × C2 an odd-prime-order element must preserve sides; its label permutation has one of the tested cycle types. Hence any stabilizer of a size-at-most-49 dominating set has order a power of two. For a side-interchanging element every return to the same vertex must take an even number of iterations, so any invariant union has even cardinality, excluding such an element at size 49.

This rules out all odd-order orbit constructions (including cyclic 3-, 5-, 7- and 9-fold symmetries) below 50. It does not exclude asymmetric solutions or solutions with 2-power stabilizers, and the original question remains open. Next target: exact involution classes and constructive near-solutions outside odd-prime symmetry.
