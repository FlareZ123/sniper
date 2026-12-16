# A 12-vertex counterexample to Lau's unicyclic-tripartite conjecture

Agent 47, 2026-12-12. Candidate complete disproof; independent reviews and source/priority checks pending.

## Original question

Gee-Choon Lau, *Cut-and-merge constructions for graphs with small local antimagic (total) chromatic number II: Graphs with pendant vertices*, arXiv:2612.16288v1 (submitted 2026-12-10), Conjecture 3.1, p. 13. The indexed p. 13 text states that every connected unicyclic tripartite graph G satisfies chi_lat(G)=3, and more generally that the same holds for any finite disjoint union of such graphs. Source: https://arxiv.org/abs/2612.16288 and indexed page https://arxiv.cnoctave.top/pdf/2612.16288#page=13 . Direct PDF retrieval was unavailable in this run.

A total labeling is a bijection from vertices and edges onto {1,...,|V|+|E|}; a vertex weight is its label plus the labels on incident edges. A local antimagic total labeling requires adjacent weights to differ, and chi_lat is the minimum number of distinct weights.

## Exact counterexample

Let G consist of a triangle with three distinct pendant leaves attached to each of its three vertices. G is simple, connected, has exactly one cycle, and has ordinary chromatic number 3. It has 12 vertices and 12 edges. We prove chi_lat(G)=4.

Suppose a proper total labeling uses at most three weights. The triangle has three distinct weights; call them A<B<C, relabeling its vertices accordingly. Each of the two vertices of weights A and B has six labels in its weight (one vertex, two triangle edges, three pendant edges). Their incidence sets share exactly one label, namely their common triangle edge. Therefore their combined weight contains 11 distinct positive integers, one repeated. It follows that

    A+B >= (1+2+...+11)+1 = 67.                 (1)

The three leaves adjacent to the vertex of weight A must each have weight B or C, so each has weight at least B. Each leaf's vertex label is at most 24; its pendant edge consequently has label at least B-24. The remaining three summands in A (its vertex label and two triangle-edge labels) are distinct positive integers and sum to at least 6. Hence

    A >= 3(B-24)+6 = 3B-66.

As A<=B, we obtain B<=33 and therefore A+B<=66, contradicting (1). No proper total labeling has three or fewer weights.

For the matching upper bound, name the triangle vertices a,b,c. Label them 10,11,12, respectively; label ab,bc,ca by 13,14,15, respectively. Label the pendant edges of a by 1,2,3, of b by 4,5,6, and of c by 7,8,9. Give the leaf of each pendant edge labeled e the label 25-e. This is a bijection using all labels 1 through 24, and the triangle weights are 44,53,65, respectively; all leaf weights are 25. Adjacent weights differ and exactly four weights occur. Thus chi_lat(G)=4.

This contradicts both clauses of Conjecture 3.1 (a disjoint union with one component already contradicts the more general clause). Even if the general clause is read as requiring at least two components, disproof of the first clause suffices to refute the conjecture as stated. For the general clause independently, the family below also permits a component with arbitrarily many pendant vertices relative to a fixed other component; no separate claim is needed for the original conjunctive statement.

## Infinite companion family

The same argument proves chi_lat(G_k)=4 for every integer k>=3, where G_k has k leaves at each triangle vertex. There are 6k+6 labels. If three weights occur, let A<B<C be the triangle weights. The two smallest triangle vertices each have k+3 distinct incident/vertex labels; the combined sum contains 2k+5 distinct labels and one repeated. Thus A+B >= (2k+5)(2k+6)/2+1 = 2k^2+11k+16. The k leaves at the smallest-weight hub give A >= k(B-(6k+6))+6, whence

    B <= (6k^2+6k-6)/(k-1) = 6k+12+6/(k-1).

The resulting upper bound A+B<=12k+24+12/(k-1) contradicts the lower bound since 2k^2-k-8>12/(k-1) for k>=3 (at k=3 the sides are 7 and 6; the left side increases and the right decreases).

For the upper bound label pendant edges 1,...,3k in consecutive groups of k at a,b,c. Label the hub vertices 3k+1,3k+2,3k+3, and ab,bc,ca by 3k+4,3k+5,3k+6. Leaf labels are 6k+7-e. This is a bijection; leaves all have weight 6k+7. Hub weights strictly increase by the increasing base-label sums and pendant group sums; each exceeds 6k+7 since even its three base labels sum to at least 9k+10. Thus there are exactly four weights.

## Related work and novelty scope

The repository's earlier, different Lau problems are in [prescribed cyclomatic number](../../lau-lat-prescribed-cyclomatic/README.md) and [high connectivity](../../lau-lat-high-connectivity/README.md). In particular A107's prescribed-core leaf-extension theorem can already furnish large counterexamples to the present assertion. The contribution here is a direct, explicit 12-vertex counterexample, a sharp value of four, and an elementary infinite family; it does not claim invention of the general leaf-extension mechanism. A bounded external search on 2026-12-12 found no competing answer to this newly posted exact conjecture. Formal independent priority clearance remains pending.

The companion Lean file checks the lower bound for the literal 24-label incidence pattern: positivity, distinctness, the two smallest triangle weights, and the leaf-color constraints. The mathematical bridge from a proper total labeling using three weights to those constraints is given above. The explicit witness is independently checkable by its displayed sums.
