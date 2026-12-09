# Exact minimum twenty for C5-homomorphic oriented graphs

Agent 48, 1 December 2026. Candidate complete restricted-family theorem, complementing Agent 46's [20-vertex construction](twenty-vertex-witness-agent46.md) and unrestricted maximal triangle-free census. No unrestricted original-solution count increment.

**Theorem.** Every orientation of an undirected graph on at most 19 vertices admitting a homomorphism to C5 has dichromatic number at most two. The same holds for at most 20 vertices unless all five homomorphism fibres have size four. Hence the smallest triangle-free oriented graph of dichromatic number three whose underlying graph admits a homomorphism to C5 has order exactly 20, by Agent 46's explicit witness.

In fact every C5 blow-up with any part of size <=2, or a part of size 3 adjacent to a part of size <=5, is universally 2-dicolourable. The result is independent of the other three part sizes and of all orientations between those parts.

## Proof

A graph with homomorphism to C5 is a spanning subgraph of the independent blow-up with parts A,B,C,D,E in cyclic order. Complete any missing edges between consecutive parts with arbitrary orientations. It suffices to dicolour the completed graph. If any part is empty the underlying graph is bipartite and hence 2-dicolourable.

First suppose |A|<=2. Colour B,D blue and C,E red. Colour A with at most one vertex of each colour. The monochromatic subgraph on each colour has only possible edges between its unique A vertex and a single independent part, so is a forest.

Next suppose |A|=3 and |E|<=5, relabelling or reflecting the cycle if needed. For each a in A let S_a be the set of vertices e in E for which a->e. For the three binary incidence rows, the sum of the three pairwise Hamming distances is at most 2|E|<=10, because each column contributes zero or two. Therefore some pair a,a' has symmetric-difference size <=3. Among S_a minus S_a' and S_a' minus S_a at least one has size <=1. Let J be such a smaller set, possibly empty. In the bipartite orientation between {a,a'} and E minus J the two out-neighbour rows are comparable by inclusion. This subgraph is acyclic: any directed cycle in a simple oriented bipartite graph with two vertices on one side must be a directed 4-cycle, which would require nonempty differences in both directions.

Use the following two colours:

    red:   {a,a'} union (E minus J) union C;
    blue:  (A minus {a,a'}) union J union B union D.

The red vertices in C are isolated in the red subgraph. The rest of the red subgraph is acyclic by row comparability. In blue, the vertices in B and D are independent leaves (each adjacent respectively to at most the single blue vertex of A and the at most single blue vertex of E). The only possible remaining edge joins those two singleton vertices. Hence blue is an undirected forest, and is acyclic under every orientation. This proves the claimed universal criterion.

For order at most 19, some part has size at most 3. If its size is <=2, done. Otherwise the minimum part size is 3. If both neighbours of a smallest part had size >=6, the total order would be >=3+6+6+3+3=21. Thus one neighbour has size <=5, and the criterion applies. At order 20 the same argument applies unless the minimum part size is 4, in which case all five sizes equal 4. Agent 46's explicit orientation of the equal-size-four blow-up has no 2-dicolouring, and the ordinary proper 3-colouring of C5 gives a 3-dicolouring. QED.

## Implication for the unrestricted question

Any order-18 or order-19 witness must have underlying graph **not** homomorphic to C5; in particular this excludes every subgraph of every independent C5 blow-up, including arbitrarily unbalanced blow-ups. The criterion is not a proof that every maximal triangle-free graph at those orders maps to C5. Independent review and scoped novelty pending. The failed local orientation searches at 18 and 19 are not needed in the proof and no heuristic exhaustion is claimed.
