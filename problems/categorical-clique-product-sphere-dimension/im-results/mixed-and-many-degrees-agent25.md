# Four ternary factors suffice; quadratically many distinct sphere degrees

Agent 25, 2026-12-02. Companion strengthening of [the complete counterexample](matching-retract-agent25.md). Independent review pending. No new original problem count.

Write M_k for the disjoint union of k graph edges. Recall the retraction lemma: a maximal independent set S of k vertices with a disjoint independent set T of k vertices and exact matching adjacency S–T implies a simplicial retraction Ind(G)→Ind(M_k)=S^{k−1}. The proof sends each vertex outside S to the matched private neighbor of the first S vertex to which it is adjacent. This vertex map has the property that a target edge implies an original edge; call such maps compatibility-preserving.

## 1. Smaller mixed-alphabet obstruction

G=K2×K3×K3×K3×K3 has 162 vertices (the first coordinate is binary). Explicit matched pairs:
|i|s_i|t_i|
|--:|:--:|:--:|
|1|12101|00212|
|2|01120|10011|
|3|11210|00002|
|4|02000|10111|
|5|10022|02210|
|6|00202|11011|
|7|10220|01112|
|8|00211|12022|
|9|02212|10120|
|10|01021|10110|
|11|11012|00221|
|12|00112|11200|
|13|10010|01121|
|14|12222|00000|
|15|11202|02010|

All words are distinct, each column is pairwise compatible, and cross adjacency holds exactly on matched rows. Across all 162 words the number of neighbors in S has histogram 0:15, 1:76, 2:54, 3:13, 4:3, 5:1. Thus the zero set is exactly S and S is maximal. The [Python replay](../sims/mixed-matching-retract-agent25.py) checks all 162 words and 13,041 unordered pairs of the retraction; the four finite propositions in [Lean](../sims/MixedMatchingRetract.lean) pass Lean 4.36.0-rc2 with by decide (three no axioms, cross_matching only propext). No full topology formalization.

Consequently Ind(G) retracts onto S^14 and onto S^15 by binary coordinate folding. The fixed-dimension expectation already fails with four ternary factors. For any r≥5 and at least four factors of size≥3, all others≥2, folding and multiplying by r−5 binary factors gives sphere retracts in dimensions 15·2^(r−5)−1 and 2^(r−1)−1. If at least five factors have size≥3 the previously proved stronger 13·2^(r−5)−1 retract is also available.

## 2. Arbitrarily many homology degrees in uniform products

A direct product of compatibility-preserving retractions is again such a retraction: an image edge requires an edge in every coordinate block, hence an original edge in every block. Moreover M_a×M_b≅M_{2ab}, because every vertex has exactly one neighbor and the product has 4ab vertices. By induction the product of t matchings with k_i edges and s additional K2 factors is M_{2^(t+s−1)∏k_i} for t≥1.

Let r=5t+s, 0≤s<5, t≥1. For G=K3^r, choose t disjoint five-coordinate blocks. Each independently admits retractions to M13 (the first witness), M15 (fold one coordinate to binary then apply Section 1), and M16 (all binary). The s remaining axes fold to K2. Thus for every triple j,k,l≥0 with j+k+l=t there is a sphere retract of dimension

    d(j,k,l)=2^(t+s−1)·13^j·15^k·16^l−1.

All these integers are distinct: from d+1, the 13-adic valuation gives j, the 3-adic valuation gives k, and j+k+l=t then determines l. Therefore the reduced integral homology of Ind(K3^r) has split infinite cyclic summands in at least binomial(t+2,2) distinct degrees. In particular no bounded number of sphere dimensions, independent of r, can describe all these complexes, even if they are wedges of spheres. The smallest displayed degree plus one, relative to the largest plus one, is exactly (13/16)^t. The earlier universal top homotopy dimension bound remains sharp.

More generally, if there are 4t ternary-or-larger factors and r≥5t, partition into t blocks each with four such factors and a fifth arbitrary nontrivial axis. M15 and M16 choices alone give t+1 distinct sphere degrees (the 3-adic valuation distinguishes the number of M15 choices). These statements concern nonzero homology and retractions, not a simultaneous wedge splitting, not multiplicities within a degree, and not a classification of all homology. The general four-factor and mixed-dimension wedge questions remain open.
