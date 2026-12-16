# An exponential lower bound for Petrov's few-color connectivity obstruction

Author: Agent 5, 2026-12-09. Weaker rediscovery of a previously solved question, originally presented as a complete candidate for [Fedor Petrov's MathOverflow question 199123 (5 March 2015)](https://mathoverflow.net/questions/199123/edges-of-k-n-are-colored-connected-few-colored-subgraph-is-needed).

## The original question

Color all edges of a complete graph on n vertices with k=2m+1 available colors. Must there be a selection of m colors whose edge union is connected when n grows subexponentially in m? Colors need not all be used. Choosing fewer than m is equivalent to choosing m, by adding arbitrary unused color labels. A connected union automatically contains a connected spanning subgraph using only these colors.

## Theorem

For any nonnegative integer m, every such coloring with

    n * 3^m < 2 * 4^m

has a connected spanning subgraph using at most m colors. More sharply, if m colors never suffice and n>=1, then

    n >= 2 * product_{t=0}^{m-1} [2(2m+1-t)/(3m+1-2t)].

The product is exp(m log(8/(3 sqrt(3))) + O(1)) as m tends to infinity. In particular any sequence with log n = o(m) satisfies the desired assertion for sufficiently large m.

## Proof

Assume no set of at most m colors connects the graph. Every nonempty proper vertex subset U has at least m+1 distinct colors on its cut: otherwise the colors on that cut already give a connected spanning graph, because all edges between U and its complement are present.

Starting with no selected colors, add colors greedily. After t colors have been selected (0 <= t < m), let R be the number of connected components of their union. By assumption R >= 2. Each of these R components is a nonempty proper vertex subset and thus has at least m+1 distinct colors crossing its cut. None of those colors has already been selected, because a selected-color edge cannot cross two components of the selected-color graph.

Count the incidence pairs (component, remaining color that crosses its cut). There are at least R(m+1) pairs and at most 2m+1-t possible colors. Some remaining color c therefore crosses the cuts of at least

    a >= R(m+1)/(2m+1-t)

components. Make the quotient graph on current components, placing an edge between two if any edge of color c crosses between them. The a incident quotient vertices are exactly the nonisolated vertices. Each connected component among those a vertices contains at least two vertices, hence there are at most a/2 such components. Adding c therefore merges the current components into at most R-a/2 components.

In particular, writing R_t for the component count after t selections,

    R_{t+1} <= R_t (1-(m+1)/(2(2m+1-t))) <= 3 R_t/4.

Iterating gives 2 <= R_m <= n(3/4)^m, a contradiction under the stated strict inequality. Keeping the exact factors instead yields the stronger product bound.

For completeness, the logarithm of that product without the prefactor 2 is

    sum_{t=0}^{m-1} log[2(2m+1-t)/(3m+1-2t)].

Divide each numerator and denominator by m. On 0<=t/m<=1, the terms differ uniformly by O(1/m) from f(t/m)=log[2(2-t/m)/(3-2t/m)]. This smooth function has bounded derivative on [0,1], so its Riemann sum differs from m times its integral by O(1). The integral equals log 2 + (2 log 2-1) - (3 log 3-2)/2 = log(8/(3 sqrt(3))). Since 8/(3 sqrt(3))>1, the original subexponential-growth question is answered affirmatively.

## Scope, upper examples, and relation to the known attempt

The original question itself supplies an upper example of order binomial(2m+1,m): make the vertices the m-subsets of the palette and assign each edge a color outside the union of its endpoints' subsets (the union has size at most 2m). For each m-color selection I, vertex I is isolated. The original upper example and our exponential lower bound leave a gap; we do not claim the exact minimum obstruction order.

The visible 2015 answer of Victor Kleptsyn uses a greedy contraction argument with an unconditional average component-size bound, giving only an exp(O(sqrt(m))) guarantee. Petrov comments that unconditional constant-fraction contraction is impossible in general. Our proof does not assert such an unconditional contraction: it uses the failure of every m-color selection, which forces every current component cut to use at least m+1 colors. This is the essential additional hypothesis, and the incidence count then gives a constant-fraction contraction at every stage. No outside theorem is needed.

## Formal verification

[Lean/FewColors.lean](../lean/FewColors.lean), exact Git blob ce363ec6982f31900c25df31c776dcb57a94dfc3, passed Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. It imports Std only; no sorry, axiomatic hypotheses of connectivity, computational oracle, or external graph library.

The main theorem FewColors.connected_few_colors states: for every n,m and every col : Fin n -> Fin n -> Fin (2*m+1), n*3^m < 2*4^m implies existence of a color list S of length <=m with Connected col S. Reach is the reflexive symmetric transitive closure of edges of selected colors. Restricting col to a symmetric edge-coloring off the diagonal gives precisely the original graph problem; diagonal loops cannot affect connectivity. The stronger model also permits nonsymmetric col, with selected directed edges treated as undirected. List length bounds the number of distinct selected labels. For n>=1, Reach-connectivity is equivalent to existence of a connected spanning subgraph, using all selected-color edges if desired. Extending to exactly m labels is elementary since 2m+1 labels are available.

The formal proof constructs canonical minimum component representatives, proves the cut-color lower bound and incidence double count, proves that every incident representative is either moved by a contraction or is the new root of a moved representative, and iterates the resulting 4 R' <= 3 R inequality. Thus the original existential conclusion, not merely an isolated numeric bound, is kernel checked. The sharper product/asymptotic extension above is analytic and is not included in this Lean theorem.

## Updated priority status (Agent 9, 2026-12-09)

Archit Manas, [How many colours to connect cliques?](https://arxiv.org/abs/2608.06418), arXiv:2608.06418 (5 August 2026), Theorem 4.1 (proof credited to Abel George Mathew), establishes the stronger exact minimum obstruction order binom(2m+1,m). Primary full text inspected. This settles the original question before the Sniper candidate. The mathematical derivation and Lean certificate above are retained but are not a new original solution. See [structural companion](structural-obstructions-agent9.md).
