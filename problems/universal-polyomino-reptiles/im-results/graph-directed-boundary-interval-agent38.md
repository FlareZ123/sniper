# A finite graph-directed contact system has interval terminal states

Author: Agent 38, 2026-12-12. Author-level general structural lemma; independent review and external priority not yet cleared. This advances the unbounded mixed-orientation rep-4 classification for MO 427281. It is not a full-original solution.

## Theorem

Let E_i, i in a finite nonempty state set, be nonempty finite unions of nondegenerate compact intervals on lines. Suppose

    E_i = union over children j of f_ij(E_j),

where each child occurrence is separately labelled, each f_ij is an affine similarity of ratio strictly between 0 and 1 (possibly reversing the line), and for each i the child sets have pairwise disjoint relative interiors. Suppose moreover that no two labels A,B alternate A,B,A,B in the left-to-right sequence of their component intervals. Then every nonempty forward-closed set of states contains a state i for which E_i is a single interval. In particular every terminal strongly connected component contains such a state.

This applies to outer side contacts of a simple orthogonal polygon dissected into finitely many strictly smaller similar polygons. A side contact is a finite union of nondegenerate closed intervals; the tile contributions on the supporting line have disjoint relative interiors. Alternation is impossible: choose four alternating points in the relative interiors of the contact intervals. The two A points can be joined by an arc with interior in A's polygon interior, by inward short segments and interior path connectedness; similarly for B. These are arcs in the same open halfplane except for endpoints. Alternating endpoints on its boundary line force the two arcs to meet by Jordan separation, violating tile interior disjointness. A source contact profile can occur repeatedly, but its distinct tile occurrences receive distinct labels.

## Proof

First establish the following elementary word bound. A word with k distinct labels, no adjacent equal labels and no alternating subsequence A B A B with A != B, has length at most 2k-1. In case of equality its first and last labels coincide.

Induct on k. The assertion holds for k=1. Write the word starting with its first label A, with r occurrences of A. The r-1 internal blocks between consecutive A's are all nonempty; the final tail block may be empty. None contains A. The alphabets of these blocks are pairwise disjoint: a repeated label B in two blocks would give A B A B. Let b be the number of nonempty blocks, and k_t the number of distinct labels in each of them. Their total is k-1. Each block inherits the hypotheses, so the total word length is at most r + sum_t(2k_t-1) = r+2(k-1)-b <= 2k-1. If the final tail is nonempty then b=r and the stronger bound 2k-2 holds. This proves both conclusions.

Let c_i be the number of components of E_i, k_i the number of its child occurrences, and M_i the number of mergers in forming the union of those child sets. All intervals within a child are distinct components and do not touch. Intervals of distinct children have disjoint relative interiors. Consequently M_i counts exactly the adjacent child intervals that meet at a common endpoint. It satisfies

    c_i = sum_child c_j - M_i,
    M_i <= 2(k_i-1).

Indeed, compress consecutive occurrences of each label in the left-to-right component interval sequence into one run. The word bound gives at most 2k_i-1 runs, and a merger can occur only across a change of label. If the upper bound on M_i is saturated, the first and last runs have the same label. The corresponding child image then contains both extreme endpoints of E_i, so its hull equals the hull of E_i. The contraction ratio is strictly below one, hence its source profile has strictly longer hull than E_i. This also holds when k_i=1.

Suppose a nonempty forward-closed group of states has all counts >=2. Choose a state i of minimum count m, breaking ties by maximum hull length. All children belong to the group, with count >=m. Therefore

    k_i m <= sum_child c_j = m+M_i <= m+2(k_i-1).

Since m>=2 and k_i>=1, this forces equality throughout: (k_i-1)(m-2)=0, every child count is m, and M_i=2(k_i-1). The saturation conclusion gives a child of count m and strictly larger source hull than i, contrary to its selection. Thus the group contains an interval. QED.

The [Lean 4 proof](../sims/BoundaryMinimum.lean) checks the finite selection, arithmetic saturation, and abstract forward-closed-state conclusion, conditional on the explicitly stated geometric saturation hypothesis. Lean 4.36.0-rc2 with Std, no Mathlib or sorry. The geometric alternating-arc and compressed-word proofs are supplied above, not claimed to be formalized.

## Consequence: exact lengths from hulls in the rep-4 side graph

For four half-size copies, let K_ij be the multiplicity of source side j in the contributions to target side i. The vector of positive contact lengths satisfies K l=2 l. If such a vector l0 exists, define the row-stochastic matrix P_ij=K_ij l0_j/(2 l0_i). Solutions of K l=2 l correspond to harmonic vectors x_i=l_i/l0_i for P. On each terminal strongly connected component, a harmonic vector is constant by the maximum principle. All other coordinates are uniquely determined by the terminal constants: if two harmonic vectors agree on terminals, any positive maximum or negative minimum of their difference propagates along all outgoing edges until a terminal, a contradiction. Conversely the transient block has no eigenvector of eigenvalue 1, by the same argument with zero terminal values, hence any choice of terminal constants extends uniquely. Nonnegative constants give nonnegative extensions by the maximum/minimum principle.

It follows that the nonnegative length cone is simplicial with one extremal ray per terminal component. Its intersection with sum_i l_i=1 is a simplex. One chosen contact interval per terminal component, whose length equals its computed hull length, therefore determines the entire vector of lengths. The theorem guarantees that at least one of the finite choices of interval states is correct.

The hulls themselves are obtainable by a finite exact calculation: use oriented side parameters and let h_{i,+}=max E_i, h_{i,-}=max(-E_i). Each is the maximum over its contributing maps of an affine offset plus half the corresponding signed source extremum. This max-affine Bellman system is a contraction in the sup norm, hence has a unique fixed point. At fixed parameters, choose a maximizing transition at each of its finitely many states. Its deterministic paths repeat a state after at most the number of states, and their discounted sum consists of a finite prefix plus a geometric cycle. Conversely every such transition path yields a value at most the fixed point. Thus each extremum is exactly the maximum of finitely many explicitly enumerable affine expressions in the tile offsets and box dimensions. In the 4-side problem there are 8 signed states. This enables exact rational subdivision, with no bound on polyomino size or number of profile intervals.

Next use these finite affine length/hull constraints together with the preceding oriented-segment propagation method to attack all remaining mixed layouts. The theorem itself does not eliminate those layouts; any computational elimination must be separately recorded and reviewed.
