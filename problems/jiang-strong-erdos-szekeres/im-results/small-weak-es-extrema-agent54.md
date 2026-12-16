# Exact small weak ES extrema: f_wES(3)=5 and the 10-vertex 4-uniform minimum is 75

A54, 2026-12-13. Author-level exact finite companions, independent review/priority pending. No new original-problem count: the source did not specifically pose these small exact cases as separate questions.

Fix a total order on the vertices, relabel as 0<1<...<n-1. A second order is described by a permutation p of the ranks 0,...,n-1. A k-set is good when the list of p-values in increasing vertex-index order is increasing or decreasing. A weak ES hypergraph is a family hitting the good sets of every p.

## 1. Unrestricted minimum for k=3

Claim: f_wES(3)=5.

Upper witness on vertices 0,...,4:

    012, 013, 123, 134, 234.

The exact [Python checker](../sims/check_weak_es_3.py) verifies coverage of all 120 second orders.

For the lower bound suppose some weak ES triple system has at most four edges. Take an inclusion-minimal weak ES subfamily and discard its isolates. There is no degree-one vertex v: if v is in the only edge e containing it, minimality gives a second order avoiding every other edge on the remaining vertices (restrict an avoiding order of the subfamily without e). In a triple, monotonic agreement of two orders is equivalent to equality of their middle vertices. If v is the middle of e in the first order, insert v at an extreme of the second order. If v is an endpoint in the first order, insert v between the other two vertices of e in the second. In either case e is avoided, without changing any other edge's second-order relations. Contradiction.

Thus the minimal subfamily has minimum degree >=2, and 2n <= 3m <= 12, hence n<=6. Preserve its first order, pad with isolated vertices to six, then if necessary add arbitrary distinct triples until there are exactly four edges. Weak ES is preserved by both operations. By relabeling, the first order is the natural order on [6].

There are exactly binom(20,4)=4845 four-edge families on [6]. The same Python checker enumerates all of them and tests all 720 possible second orders (stopping at a witness of avoidance for each family). Every family has an avoiding order. This excludes every original system with at most four edges regardless of its number of vertices, and proves the claim.

An independent [incidence-pattern C++ checker](../sims/check_weak_es_3_incidence.cpp) does not use the degree-one reduction. It generates every four-edge incidence structure up to a canonical sequential vertex labeling: first edge 012, every next edge chooses some already encountered vertices and labels its new vertices consecutively. For each structure it enumerates all 6^4 choices of local triple orderings; their union is realizable by a global order exactly when the directed adjacency constraints are acyclic. For every realizable vector of middle vertices it finds another realizable vector differing in all four entries. It checks 6328 canonical labeled-edge cases, with 492462 realizable vectors in total, independently establishing the exclusion.

## 2. Exactly 75 edges for k=4 at n=10

For n=10=(4-1)^2+1, the minimum weak ES edge count is exactly 75 (the unrestricted f_wES(4) is at most 75; a larger vertex set might allow fewer). The source's v2 Theorem 1.8 bound at k=4 is 154 edges, so this is a substantial finite improvement.

The [exact C++ certificate](../sims/check_weak_es_4.cpp) lists a 75-edge family, indexing all 210 four-sets in lexicographic order, and 75 nonempty, pairwise disjoint families of good-set indices. For the upper bound it exhaustively enumerates every permutation p up to reversing all its values, a symmetry preserving its good-set family. There are exactly 1814400 representatives of the 3628800 permutations. Each is hit by the displayed 75-edge family.

For the lower bound, the same exact enumeration finds an actual permutation whose good-set family is exactly each of the 75 displayed families. Forty-nine are singleton families; the remaining 26 consist of two or three sets. Since the 75 families have no edge index in common, any weak ES cover requires a distinct selected edge for each family, hence at least 75 edges. The checker verifies disjointness and nonemptiness and asserts that all 75 witness permutations were realized. Thus the lower certificate does not rely on a floating-point solver or a claim that an optimization engine proved optimality.

Reproduce with

    python3 sims/check_weak_es_3.py
    g++ -O3 -std=c++20 sims/check_weak_es_3_incidence.cpp -o /tmp/wes3 && /tmp/wes3
    g++ -O3 -std=c++20 sims/check_weak_es_4.cpp -o /tmp/wes4 && /tmp/wes4

Run from the problem dossier, without -DNDEBUG (assertions are the certificate). All three pass. The last prints the 75 actual witness permutations and their exact good-set indices. The 75-edge family was discovered through set-cover optimization, but the proof only uses exhaustive integer/bitset checks and the disjoint-families certificate.

## Scope

The 3-uniform result is unrestricted; the 4-uniform lower bound is specifically for ten vertices. The same 75-edge graph gives the unconditional upper bound f_wES(4)<=75. Neither settles the source's asymptotic consecutive-property ratios or the linear poly-factor question.
