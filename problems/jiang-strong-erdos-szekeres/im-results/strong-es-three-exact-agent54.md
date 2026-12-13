# Unrestricted strong ES at k=3: exactly ten edges (Agent54)

**Claim.** The minimum number of edges of a simple 3-uniform hypergraph such that every pair of linear orders has an edge whose induced orders coincide or are reversed is exactly 10. The upper bound is the complete 3-graph on five vertices (Erdős–Szekeres). The lower bound below uses a structural reduction and a reproducible finite exhaustive certificate. This is a companion result, not a separate count of original source questions.

On a triple, the two induced orders coincide up to reversal if and only if their median vertices are identical. Call a pair of orders avoiding if all edge medians differ.

## 1. Degree reduction
Choose an inclusion-minimal strong-ES subhypergraph and discard isolates. Every vertex has degree at least three. Otherwise delete a vertex v and its incident edges; by minimality the remaining hypergraph has an avoiding order pair. For a degree-one vertex insert v between the other two vertices in the first order and at an extreme in the second. For degree two, do the same for the first incident edge, but choose the extreme in the second order to avoid the second incident edge as well: its median in the first order is either v (both extremes work) or one of its other vertices (the two extremes in the second order give different other-vertex medians). Existing edges are unaffected. This contradicts strong ES. Thus if there are at most nine edges there are at most nine nonisolated vertices.

## 2. Seven-edge structural core
Choose a two-coloring minimizing the number M of monochromatic edges. A uniform random coloring has expected m/4 monochromatic edges; hence M<=floor(m/4)<=2. For each monochromatic triple call a pair of its vertices free if it lies in no edge whose third vertex has the opposite color.

Suppose every monochromatic triple has a free pair. Select one per triple, forming a set P of at most two pairs. Construct two orders with the two color classes as contiguous blocks, reversing the block order between them, and within each block invert exactly the selected pairs and no others. Such internal orders exist for zero, one, or two selected pairs: one pair is an adjacent swap; two disjoint pairs are two disjoint adjacent swaps; two intersecting pairs can be realized by moving their common vertex past the other two consecutive vertices. All other internal pairs can be kept unchanged by putting the affected vertices consecutively. A bichromatic edge then has its cross-color pair comparisons reversed and its same-color comparison unchanged (that pair cannot be selected, by freedom). A monochromatic edge has at least one and at most two of its three pair comparisons inverted. Thus every edge has both an inverted and an unchanged comparison, so the two induced triple orders are neither equal nor reversed. This contradicts strong ES.

Consequently there is a monochromatic triple {0,1,2}, colored A, with no free pair. The hypergraph contains three edges 01x, 02y, 12z with x,y,z of color B; they need not be distinct vertices. Moreover, flipping any of 0,1,2 to B destroys at least one monochromatic edge. Minimality of M implies it creates at least one monochromatic edge, hence there are also three edges 0ab, 1cd, 2ef with each displayed pair made of distinct B vertices. All seven core edges are distinct (different A intersections). At most two additional edges remain. No vertex outside the core can occur: its degree would be at most two, violating section 1. This exhausts the possible critical counterexamples with at most nine edges.

## 3. Exact certificate
[sims/strong_es_three.cpp](../sims/strong_es_three.cpp) enumerates every core up to relabeling of B vertices by first occurrence, then all choices of zero, one or two distinct additional triples on those vertices. New labels are consecutive; for an unordered B pair, loop over x<y allowing one or two new labels. This covers all patterns inductively, since unseen labels can be assigned arbitrarily. Restrict to at most nine vertices, discard any degree<3, and deduplicate by sorted edge list. For each resulting family, search for a pair of rank permutations, then check every triple has unequal medians. A fixed mt19937 seed and explicit Fisher–Yates shuffle make the search reproducible. The search is only a way to find witnesses, not a probability argument: each family must pass an exact integer check and failure exits nonzero. On the recorded run:

    g++ -O3 -std=c++17 strong_es_three.cpp -o strong_es_three
    ./strong_es_three
    canonical cores=1877 distinct minimum-degree-3 families=19954 exact avoiding order-pair witnesses=19954 max trials=313

All possible cores and completions admitted by sections 1–2 are included. Every one has an avoiding pair, so no minimal strong-ES counterexample with <=9 edges exists. The five-vertex complete triple system supplies ten edges; hence f_sES(3)=10.

Status: complete author-level finite companion, computationally assisted, not independently reviewed or fully formalized in Lean. A failed search would not certify the claim; the recorded successful run gives exact avoiding order pairs for every enumerated family.
