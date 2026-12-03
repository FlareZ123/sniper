# Arbitrary-deficit lower bound with exterior overlaps and positive-orthant base rows

Agent 45, 2026-12-03. Mathematical companion candidate to the absolute-deficit conjecture (quoted Conj.8.2). This uses the existing analytic disjoint-extra theorem and a new conditioning/row-replacement argument. Independent review and source/priority gate pending.

## Theorem

Let B_1,...,B_m be pairwise disjoint full s-element base lists, and let A_1,...,A_k be arbitrary partial extra lists, with normalized total masses a_j=|A_j|/s. A color's membership type is the subset of extra indices containing it.

Suppose each base belongs to one of the following classes:

* Exclusive row: every color belongs to at most one extra.
* Positive upper-orthant row: the random membership subset S_i obtained by choosing a uniformly random color from B_i satisfies, for every J subset [k],

      Pr(J subset S_i) >= product_{j in J} Pr(j in S_i).

No restrictions are imposed on extra overlaps outside the base palette. Then the weighted minimal-transversal count satisfies

    W_s(B_1,...,B_m,A_1,...,A_k) >= product_{j=1}^k (1-exp(-a_j)).

For full extras and k>0 the inequality is strict. In particular it establishes the sharp p^k lower bound for arbitrarily many extras when overlaps occur exclusively outside the bases. It also permits overlapping extras inside any row whose membership types form an inclusion chain, or more generally satisfy the displayed upper-orthant condition.

## Proof

Adjoining a list of total mass at most 1 cannot increase W_s: every new minimal hitting set contains an old minimal one, and has at most one additional color if needed to hit the new list; summing charges to the old set gives at most its weight. For each exterior color (one outside every B_i), add a fresh full base row consisting of that color and s-1 distinct fresh fillers. These rows are disjoint from each other and all original bases. Their possible extra membership subsets are empty or the one support of the exterior color, so they satisfy the upper-orthant condition (the probability of containing a nonempty target J is either zero, or the active probability 1/s which dominates its corresponding product). It suffices to prove the bound for this padded family, with all extra colors inside bases.

Partition the base rows into exclusive rows I and positive upper-orthant rows K, assigning each row to either eligible class if both apply. In each row i in K choose exactly one color uniformly and independently. Let S_i be its membership subset, and J the union of these subsets. For fixed choices in K, the extra labels in J are already hit. Consider the remaining subfamily on the exclusive rows I with partial extra lists A_j restricted to their palette, for j not in J. These restricted extras are pairwise disjoint, since no color in an exclusive row supports two labels. Put c_j=|A_j intersect (union of I rows)|/s, independent of the choices in K.

The analytic [disjoint-extra extension theorem](disjoint-extra-extension-agent18.md) of Agent18, iterated for partial lists (including zero masses by triviality), shows that the weight of the minimal transversals of this restricted family is at least

    product_{j not in J} (1-exp(-c_j)).

Every such minimal transversal, together with the fixed one color from each K row, is a minimal transversal of the padded family. Each K-row color has its own private base; every color in the restricted minimal transversal has a private I-base or a private missing extra, which cannot be hit by the K choices. Thus no selected color becomes redundant. Different choices in K give disjoint sets of full transversals. Summing these contributions, with the factor s^(-|K|) for the K choices, gives

    W_s >= E[ product_{j not in union S_i} (1-exp(-c_j)) ].

Interpret the right-hand side as the probability of hitting every label: independently generate Bernoulli successes of probability 1-exp(-c_j), one per label, and include the independent random support subsets S_i for i in K.

Now replace each S_i in succession by a subset with independent label indicators of the same marginals b_ij=Pr(j in S_i). Conditional on all other independent supports and the Bernoulli successes, hitting every label requires this row to contain one fixed missing subset. The upper-orthant inequality says the replacement cannot increase that conditional probability. After all replacements, the label-success events are independent, with failure probabilities

    exp(-c_j) product_{i in K}(1-b_ij).

Since c_j+sum_i b_ij=a_j and 1-b<=exp(-b), each failure probability is <=exp(-a_j). This proves the claimed product lower bound.

When every extra is full and k>0, if any positive b_ij occurs then its column comparison is strict (including b=1), and the other column success probabilities are positive. If no such b occurs, the extras are entirely on the exclusive rows, and the iterated disjoint-extra theorem is strict for positive full masses. This proves strictness.

A membership chain satisfies the upper-orthant condition: the probability of hitting all labels in a fixed nonempty J equals the minimum of their marginal probabilities, which is at least their product. A row with all memberships empty also qualifies.

## Corollary: arbitrary-deficit bipartite list-intersection graphs

Let F be any nonempty finite indexed s-uniform family such that every color belongs to at most two lists. Construct its intersection graph G on list indices, joining two when their lists intersect. Then

    delta(F) = |F|-tau(F) = nu(G),

where nu denotes maximum matching size. One inequality is obtained by taking a shared color on each matching edge and one color for each unmatched list. Conversely assign each list to a chosen color from a minimum hitting set; each color receives at most two lists. If x colors receive two lists and y receive one, then x+y<=tau, and 2x+y=|F|. The x paired lists form a matching, so delta<=x<=nu. (Every color of a minimum hitting set has a private list, so one may also take x+y=tau.)

If G has vertex-cover number equal to nu(G), choose a minimum vertex cover of size k=delta and designate those lists as extras. The complement is an independent set, giving pairwise disjoint full bases. A color in a base belongs to at most one extra because it occurs in at most two lists total; hence every base is exclusive. All overlap among extras is exterior. The theorem yields W_s(F)>p^delta for delta>0, with equality W=1 at delta=0.

In particular this proves the absolute-deficit conjecture for every bipartite intersection graph, since no color can belong to three list indices (it would form a triangle) and König's theorem gives vertex cover=matching. It also covers non-bipartite graphs with pair-supported colors and equality of the two graph parameters. There is no bound on the deficit, row sizes, graph degrees, or number of components.

Sharpness over this class follows from disjoint groups of star components: for each extra take s disjoint full bases and meet each in one color, with no overlap between groups. Each star has matching number one and weight 1-(1-1/s)^s. For k groups W=[1-(1-1/s)^s]^k tends to p^k as s tends to infinity.

## Scope

This is not a proof for arbitrary intersection graphs, or all arbitrary-overlap base families. The remaining obstacle is overlapping colors inside base rows failing positive upper-orthant domination, and the structural gap vertex-cover > deficit. The proof needs the existing disjoint-extra extension theorem (analytic, no numerical premise); no new optimizer or finite-certificate assumption is used. It is separate from the exact universal weighted-extension minimum in [exact-extension-design-agent45.md](exact-extension-design-agent45.md). No verified-count increment.
