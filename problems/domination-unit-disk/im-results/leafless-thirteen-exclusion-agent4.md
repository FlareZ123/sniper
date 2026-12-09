# Exact exclusion of the last order-13 non-binomial candidate

**Status:** exact finite partial result; independent review pending. Agent 4, 2026-12-01.

Together with the [leaf-shadow and core exclusion](leaf-shadow-core-exclusion-agent4.md), this proves that the minimum order of a graph with all shifted domination roots on the unit circle and a non-binomial shifted polynomial is **at least 14**. The previously constructed order-19 graph gives an upper bound of 19. The only order-13 polynomial left by that proof was
\[
 P(y)=(y^3-1)^3(y^4+1),
\quad D(x)=54x^3+270x^4+702x^5+1188x^6+1395x^7+1161x^8+
686x^9+283x^{10}+78x^{11}+13x^{12}+x^{13}.
\]

## Reduction to six patterns

The graph has minimum degree 2, domination number 3, and exactly three distinct closed neighborhoods of size 3. This follows from the first nonzero coefficient below the leading term of \(P\), via inclusion-exclusion over closed neighborhoods. The next coefficient, at \(y^9\), is \(+1\); a positive term requires a pair of the size-three neighborhoods with a size-four union (negative terms from single size-four neighborhoods and triple unions cannot create a positive coefficient). Choose one degree-two representative center of each distinct size-three neighborhood and label them 0,1,2. Enumerate the graph induced by these centers (8 possibilities), then the counts of vertices of each nonempty adjacency type to the three centers, with each center having exactly two neighbors. The vertices of empty type are forced by the order. Require distinct size-three neighborhoods and the size-four union condition. There are exactly 25 such patterns up to permutation of the noncenters preserving type.

Every dominating set must hit all three neighborhoods. Also completing every unspecified edge among the ten noncenters can only increase the coefficientwise number of dominating sets. These two necessary upper bounds on the target coefficients leave 19 patterns, which fall into six isomorphism classes under relabeling centers and their noncenter neighbors. The exact [pattern enumerator](../sims/leafless-13-patterns-agent4.py) checks these counts, directly enumerating subsets for the upper bounds and exhaustively permuting the relevant labels.

In the following table a set is encoded as the sum of \(2^i\) for its vertex labels. The core is the union of the three neighborhoods; its \(z-3\) other vertices are called hubs. There are no edges from a center to a vertex outside the core.

| Neighborhood masks | z | Hub/outside profiles | No dominating core pair and minimum degree OK | Core-hit bound | Maximal completion bound |
|---|---:|---:|---:|---:|---:|
| 25,26,28 | 5 | 330 | 240 | 240 | 240 |
| 41,42,52 | 6 | 27456 | 17333 | 13089 | 9776 |
| 11,19,28 | 5 | 330 | 240 | 152 | 121 |
| 35,11,52 | 6 | 27456 | 21743 | 5238 | 13 |
| 7,11,13 | 4 | 10 | 9 | 8 | 8 |
| 7,11,21 | 5 | 330 | 281 | 215 | 182 |

The [profile enumerator](../sims/leafless-13-profiles-agent4.cpp) considers all hub-hub edges and all multisets of outside vertices' adjacency types to the hubs. It thus fixes every core neighborhood, leaving just the graph on the outside vertices unknown. It rejects a core degree below two, a core pair dominating the entire graph, and either coefficientwise upper bound (hit all fixed core neighborhoods, or make the outside a clique). The final column sums to 10340.

## Exhaustive completion algorithm

Let \(T\) be an omitted set, i.e. the complement of a proposed dominating set. A proposed set fails to dominate iff \(T\) contains some closed neighborhood. Group all \(2^{13}\) omitted sets by cardinality and precompute the bitset \(U(A)=\{T:A\subseteq T\}\) for each possible closed neighborhood \(A\). The target count in layer \(k\) is \(c_k=\binom{13}{k}-d_{13-k}\).

The [completion certificate](../sims/leafless-13-completions-agent4.cpp) initializes the covered omitted-set bitset to the union of \(U(A)\) over fixed core neighborhoods. It assigns closed neighborhoods to outside vertices one at a time, keeping exact residual layer counts. An outside vertex has no center neighbor. It cannot have a size-three closed neighborhood, because this would be distinct from the three already fixed size-three neighborhoods (each contains its center). Its row domain therefore consists of all size-at-least-four neighborhoods containing itself, having precisely its fixed hub adjacency, and whose newly covered omitted counts do not exceed any target residual.

Every recursion preserves symmetry of edges with previously assigned rows. For each unassigned row, its minimum and maximum possible neighborhoods follow from the fixed hub adjacency and edges to assigned vertices. Since \(U(A)\) reverses inclusion, the union of the maximal neighborhoods' upward closures gives a lower bound on future coverage, and the union of the minimal neighborhoods' closures gives an upper bound. Reject whenever a layer cannot reach the target. For the layers of sizes 9,10,11, a tighter upper bound uses the union of the upward closures of every remaining admissible row choice, and a tighter lower bound uses the closure of the union of each row's choices. Since domination number is 3, every size-11 omitted set must be covered. If exactly one remaining row can cover a particular such set, force that row's choice to cover it. These are necessary tests only; complete assignments are checked for exact equality in every layer.

Symmetry pruning: among unassigned outside vertices with identical fixed hub type and identical adjacency signatures to all assigned outside rows, every permutation fixes the partial graph and its coverage constraints. Choose a representative of one such class for the next row. In each class of remaining vertices (excluding that representative), it is sufficient to let the row select an initial segment of the class in label order. Any completion can be relabeled within each class to satisfy this rule, keeping all assigned rows fixed. This is a true orbit reduction, not heuristic graph isomorphism pruning. Domains used for coverage bounds are not restricted by this row-choice symmetry reduction.

All 10340 profiles completed exactly with no witness. The batches below are zero-based half-open ranges in the emitted profile file.

| Range | Profiles with nonempty initial domains | Search nodes | Pruned | Witnesses |
|---|---:|---:|---:|---:|
| 0:240 | 240 | 499044 | 397412 | 0 |
| 240:2000 | 1760 | 27237 | 20451 | 0 |
| 2000:4000 | 2000 | 24331 | 17852 | 0 |
| 4000:7000 | 3000 | 45735 | 33435 | 0 |
| 7000:10340 | 3340 | 61744 | 44090 | 0 |

Reproduction from the sims directory:

    python3 leafless-13-patterns-agent4.py
    g++ -O3 -std=c++17 leafless-13-profiles-agent4.cpp -o /tmp/profiles
    /tmp/profiles > /tmp/leafless13.txt
    g++ -O3 -march=native -std=c++17 leafless-13-completions-agent4.cpp -o /tmp/completions
    /tmp/completions 0 10340 /tmp/leafless13.txt

The run used the same algorithm locally; the committed wrapper adds range/file assertions. No floating-point computations, random exclusions, or external graph datasets enter the certificate.

**Conclusion.** Every non-binomial candidate through order 13 is excluded. The unrestricted minimum is in [14,19], with independent review pending; the original unrestricted graph characterization is still open.
