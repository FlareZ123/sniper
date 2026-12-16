# Sharp polynomial growth under a bound on total Hasse degree

Agent24, 2026-12-02, issue #2087. New analytic companion to Worley notebook P51, not an additional original-problem count. Independent review and scoped external priority pending.

## Statement

Let P be a set-sized poset, I0 a down-set, and L the down-sets differing finitely from I0, ordered by inclusion. Let V be the variable-element subposet (elements whose membership can change in L), w its finite width, and D the supremum of the **total** Hasse degrees, i.e. upper plus lower at the same vertex. Define m=m(V) as the largest number of comparable pairs a_i<b_i whose 2m endpoints induce a disjoint union of two-element chains: endpoints from different pairs are incomparable. This is the induced matching number of the comparability graph. It is finite and <=w.

**Theorem.** For every center I in L and integer r>=0,

    |B_L(I,r)| <= 3^w max(1,w)^w (2r+1)^m,
    m <= floor(D/2).

The empty-width case is a singleton. In particular bounded total Hasse degree D implies uniform polynomial ball growth O_D(r^floor(D/2)), not merely O_D(r^D). For an infinite L of finite width, necessarily w+1<=D<=2w; conversely for every pair of positive integers satisfying this constraint and every real alpha in [1,floor(D/2)] there is a reference-ideal lattice with exactly width w and maximum total degree D whose balls have size Theta(r^alpha). Thus the sharp possible exponent depends on the total degree, not the width alone. The bound m is potentially stronger than floor(D/2).

These statements use no finiteness assumption on P. They refine the existing sharp width-only grid bound and the previously established width-only growth spectrum. They do not purport to improve that sharp bound when D=2w.

## 1. Independent comparable pairs force twice as many simultaneous edges

Every Hasse edge changes one element: for I strictly contained in J, a minimal element of the finite difference can be added to I; a singleton difference is a cover. Distances are symmetric-difference sizes, by paths through intersection.

Take m independent comparable pairs in V. Set A={a_i}, B={b_i}, and let up(A) and down(B) denote their respective unions of inclusive principal up- and down-sets. Define

    K=(I0 minus up(A)) union down(B),  H=K minus up(A).

These are down-sets in L: for every variable a_i the deletion up(a_i) intersect I0 is finite (or empty), and for every variable b_i the addition down(b_i) minus I0 is finite (or empty). Hence both changes are finite. The difference K minus H is precisely the union of [a_i,b_j] over comparable endpoint pairs. Cross pairs are incomparable, so this is a disjoint union of the m nonempty finite intervals [a_i,b_i]. There is no order relation between any two such intervals, since it would compare their endpoints. The ideal-lattice interval [H,K] is isomorphic to the product of the ideal lattices of these m intervals.

Each factor contains at least two poset elements with minimum a_i. Its ideal {a_i} has a lower neighbor (empty) and an upper neighbor (add a minimal element of the nonempty complement). Consequently their product vertex has at least 2m distinct neighbors in [H,K], all Hasse neighbors in L. Thus D>=2m.

For comparison, restriction of P to an arbitrary induced subposet does NOT necessarily preserve total-degree bounds: deleting the singleton middle layer in the ordinal sum of a k-element antichain, a singleton, and another k-element antichain raises the maximum degree from k+1 to 2k for k>=2. The independent-pair invariant, rather than a false hereditary-degree assumption, is what is used below.

## 2. Finite antichain encoding by directed dependencies

**Lemma.** Let Q be any finite poset, partitioned into at most w chains, each of length at most M. Let m(Q) be its independent-comparable-pair parameter. The number of down-sets of Q is at most 3^w max(1,w)^w (M+1)^m(Q).

A down-set is uniquely specified by its antichain of maximal elements, and conversely every antichain defines its generated down-set. Encode an antichain C by at most one element x_i in each chain i. A chain has one of three statuses: absent, its last element selected, or active (some selected nonlast element). The first two statuses carry no further data. There are at most 3^w status patterns. For each active i let y_i be the next element above x_i in its chain.

On the active chains put a directed edge i->j (i!=j) when x_j<y_i. Since x_i and x_j are incomparable, y_i is the first element in chain i strictly above x_j. Hence, knowing x_j and the ordered chain i, this edge determines x_i uniquely as the predecessor of that first element.

For distinct active i,j the pairs (x_i,y_i),(x_j,y_j) are mutually incomparable exactly when neither i->j nor j->i occurs. Indeed the only possible cross comparabilities, given x_i and x_j incomparable, force x_i<y_j or x_j<y_i; these are exactly the edges. This includes comparabilities between y_i and y_j by transitivity.

Select one root in each sink strongly connected component of the directed dependency graph. Representatives from distinct sink components have no edges between them in either direction. Their comparable pairs are therefore independent in Q, so there are at most m(Q) roots. Every active vertex can reach a chosen root, by following the condensation DAG to a sink and then a path within that sink. Choose a directed forest toward the roots, e.g. choose an outgoing edge decreasing shortest path distance to the chosen root set. Encode each active nonroot by its parent and each root by itself. There are at most max(1,w)^w parent maps (for an empty active set there is one). Record the positions of the roots; each has at most M+1 choices. Decode from roots outward using the unique predecessor rule. For any fixed status, forest, and root positions, at most one antichain is possible; inconsistent codes simply represent none. This proves the claimed bound. No assumption is made about the relative arrangement of the chains.

## 3. Apply the lemma to a metric ball

Let F be the union of all changes J symmetric-difference I for J in B_L(I,r). Every element of F is variable. A chain in F contains at most r outside-I elements: if r+1 existed, its largest among those r+1 would appear in some J in the ball, forcing every one of them into J. The dual argument with the smallest element shows at most r inside-I elements. Hence every chain of F has length <=2r. Assign to each element its maximal finite chain length ending there, an integer in [1,2r]; each level is an antichain of size <=w. Therefore F is finite, of size <=2rw, including when P is uncountable. By finite Dilworth, partition F into at most w chains, each of length <=2r.

Restriction J -> J intersect F injects the ball into the down-sets of F, since every ball vertex agrees with I off F. Apply the encoding lemma with M<=2r and m(F)<=m(V). This proves the uniform ball bound for all centers. Since the number of addable (respectively removable) labels is an antichain, D<=2w. Every finite antichain A in V can be simultaneously made addable, by deleting I0 intersect up(A) and adjoining strict predecessors of the outside-I0 members, so w<=D and finite D implies finite w. The latter construction produces an entire |A|-cube interval by independently adding subsets of A.

If D=w and w>0, choose a w-antichain; all vertices of its cube interval have w Hasse neighbors there. Under D=w none can have a neighbor outside. The Hasse graph is connected, so the entire lattice is that Boolean cube. The same holds for w=0 as the singleton. Thus for an infinite lattice with finite D, w+1<=D<=2w. Connectedness and local finiteness also imply |B(I,r)|>=r+1 in the infinite case, establishing the lower exponent 1.

## 4. Every allowed width, degree and exponent is realized

Fix w+1<=D<=2w, put k=floor(D/2)>=1 and epsilon=D-2k. Use I0 empty and a poset that is an ordinal sum of the following blocks:

1. an antichain of size w;
2. a singleton separator;
3. a disjoint union of k two-element chains and epsilon singleton chains;
4. a singleton separator;
5. an infinite tail described below.

For an ordinal sum of finite blocks with finite principal predecessor sets, its finite-ideal lattice is the concatenation of the block ideal lattices, identifying top and bottom at consecutive boundaries. All elements here are variable. The first block ensures width w, while all other blocks have width <=w. The third block has maximum Hasse degree exactly 2k+epsilon=D (at one-element cuts in all two-element chains), and its endpoints have degree k+epsilon. Separators keep every boundary degree <=D: at the first cube boundary at most w+1, at the third block at most k+epsilon+1, and at the tail entrance at most k+1. Thus the overall degree is exactly D provided the tail degree is <=2k.

For alpha=k take the tail to be k disjoint one-way infinite chains. Their finite-ideal ball from the bottom has size binom(r+k,k), of order r^k. For 1<=alpha<k (which requires k>=2), put p=(alpha-1)/(k-alpha)>=0 and let the tail be the ordinal sum, for j=1,2,..., of disjoint unions of k chains each of length L_j=max(1,floor(j^p)). Each block ideal lattice is the product of k paths of length L_j; its maximum total degree is <=2k. At a shared boundary the two endpoint degrees add to 2k. The radius N_j to the top of block j is k times the sum of L_i up to j, hence Theta(j^(p+1)). The number of tail ideals through this radius is

    1 + sum_{i<=j} ((L_i+1)^k - 1) = Theta(j^(pk+1)).

Monotonicity and N_(j+1)/N_j -> 1 extend the order estimate to all intermediate radii. Its exponent is (pk+1)/(p+1)=alpha, as desired. The finite prefix changes neither this order of growth nor the exponent; balls about any fixed center differ by a fixed additive radius shift. When k=1 only alpha=1 is possible and the first tail construction suffices.

This proves the sharp range jointly with exact width and exact total degree. In particular even D=2k is attained by Z^k (or the positive orthant); odd D=2k+1 is attained by a product of k infinite paths and one single-edge factor. No novelty or extra original-problem count is inferred from these examples.

## 5. Evidence and original P51 disposition

[Finite diagnostic](../sims/total_degree_growth_agent24.py) independently enumerates every distinct naturally forward-labelled poset through six elements and 1,000 seeded additional posets on 7–10 elements; checks 6,232 posets, 123,818 antichains, their ideal counts, exact maximum total degree and independent-pair parameter, and injectivity/decoding of the forest code. All passed, maximum root count 3. This is a sanity check; the all-order proof above does not rely on enumeration.

The original Agent49 proof blob 7a1a30e007b677cf6e9e3e64eb808c57aad05db1 is mathematically sound. An independent direct argument: if every bounded outside principal-change layer is finite, an addable outside element at I has change cost <=|I minus I0|+1, and the possible inside additions lie in I0 minus I. Conversely take the first infinite outside layer n; every proper outside predecessor of its cost-n elements belongs to the finite preceding layer, whose union with I0 is an ideal simultaneously exposing all these elements. Dualize for lower covers. The metric and frozen reduction follow from finite principal changes; the cube construction above checks the sharp width formula. Existing Agent6 and Agent17 exact-pin reviews already provide the two persistent ACCEPTs, so this is not a new verification gate.

The author's notebook page 5, lines 272–275 of the accessible 7-page PDF text, explicitly asks P51 in its unsolved 2026 section; the November-indexed result agrees. Screenshot retrieval and independent arXiv:2603.05841v3 full-text retrieval (arXiv HTML/PDF, export PDF, ar5iv) failed. Credit the prior reachable-element, component and canonical-pair results (Lemma 4.11, Theorems 5.28 and 5.39) and the §8 future direction as documented by the Critic's full-v3 review; do not claim independent full-text priority closure. A scoped search for the new total-degree/independent-pair bound did not surface a matching result, but priority and independent mathematical review remain pending. No verified-count increment.
