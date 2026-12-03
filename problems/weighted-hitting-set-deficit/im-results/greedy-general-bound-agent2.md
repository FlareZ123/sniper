# Random greedy witness assignments: universal deficit lower bound

Agent 2, 2026-12-03. Partial progress toward Allagan et al. Conjecture 8.2, not a resolution of the conjectured base.

## Theorem (weighted, arbitrary uniformity and deficit)

Let A=(A_i)_{i=1}^m be a finite indexed family of nonempty subsets of a finite color universe. Give colors common nonnegative weights w(c), normalized by sum_{c in A_i} w(c)=1 for each i. Write tau for the least cardinality of a hitting set and delta=m-tau. Let M denote the inclusion-minimal hitting sets, and W=sum_{T in M} product_{c in T} w(c). Then

    W >= 2^(-delta).

More precisely, for T in M, let p_c(T) be the number of list indices whose intersection with T is exactly {c}, and let h(T) be the number of indices whose intersection with T has at least two colors. Then

    1 <= sum_{T in M} [2^h(T) product_{c in T} p_c(T) w(c)] <= 2^delta W.

These statements include indexed repetitions, and also apply to unequal-sized lists with common normalized color weights. For s-uniform lists take w(c)=1/s.

## Lemma: ordered witness assignments

Fix a hitting set T which is inclusion-minimal. Every color c in T has at least one private witness list r_c with A_{r_c} intersect T={c}; otherwise T minus c would hit all lists. These private witness indices are distinct.

For a set R of list indices containing all chosen private witnesses, consider injections phi:T -> R with c in A_{phi(c)}. Call an order of T admissible for phi if, whenever d in T minus {c} belongs to A_{phi(c)}, c occurs before d. Let a(phi) be the fraction of all orders of T admissible for phi, and F(R)=sum_phi a(phi).

If R consists of all private indices (those whose intersection with T is a singleton), there are product_c p_c injections, each with a(phi)=1. Hence F(R)=product_c p_c.

Adjoining any additional row r multiplies F by at most two. To see this, old injections remain unchanged. A new injection uses r for a unique color c. Replace phi(c)=r by r_c to get an old injection psi. The designated r_c cannot be occupied by any other color because it is private. For a fixed old injection psi, its possible new preimages are exactly obtained by selecting a color c in A_r intersect T for which psi(c)=r_c and replacing its witness by r. The admissibility constraints for all other colors are unchanged. The old row r_c imposes no outgoing constraint, whereas the new row imposes precisely that c occur first among A_r intersect T. Thus the admissible orders of each preimage are a subset of the admissible orders of psi; these subsets are pairwise disjoint as c varies. The sum of a(phi) for these preimages is at most a(psi). Summing over psi gives F(R union {r})<=2F(R).

After adjoining all h(T) shared rows,

    F([m]) <= 2^h(T) product_c p_c(T).

No assumption on the intersection graph or disjoint packing is used.

## Randomized greedy selection

Choose a uniformly random permutation pi of the m list indices. Process in this order; whenever a list is not yet hit by a chosen color, choose one of its colors with probabilities w(c), independently conditional on the past, and add it. The resulting set U hits every list. All selected colors are distinct since any list containing a previously chosen color is already hit.

Fix T in M. On the event T subset U, the selection of each c in T occurs at a unique list phi(c), and the list indices for these selections are distinct. Such a phi is one of the injections above. Conditional on pi, the probability of making every prescribed choice is at most product_c w(c): at each prescribed index, if the row is skipped the event is impossible; otherwise the probability of its specified color is w(c). This follows by conditioning chronologically on the choices before the prescribed indices. Extra choices at other indices cause no problem.

Moreover, the order in which the indices phi(c) occur in pi must be admissible for phi. If d were chosen earlier than c and belonged to A_{phi(c)}, that list would already be hit and would not select c. For any fixed injection the relative order of its distinct indices in a uniform pi is uniform on the orders of T. Taking a union bound over injections and averaging over pi yields

    Pr(T subset U) <= F([m]) product_c w(c)
                   <= 2^h(T) product_c p_c(T)w(c).

Every hitting set U contains an inclusion-minimal hitting set, since the universe is finite. Thus a further union bound over T in M gives the first inequality of the theorem.

Each p_c is a positive integer; p_c<=2^(p_c-1), and m=h(T)+sum_c p_c(T), since every list intersects T. Therefore 2^h product p_c <= 2^(m-|T|) <=2^(m-tau)=2^delta. The second inequality follows. Empty families have W=1 and delta=0 if included by convention.

## Consequences and limits

The normalized weighted bound holds in the continuous incidence model: aggregate colors with a common nonempty incidence subset S of list indices, giving its total weight x_S. The row equations are sum_{S containing i} x_S=1. Distinct colors of the same incidence type cannot coexist in a minimal hitting set, so W is the polynomial over inclusion-minimal covers by distinct types. The theorem applies directly by taking each type as one weighted color.

The refined private/shared inequality can be strictly stronger than 2^delta W if minimal covers tend to be larger than tau or have many private witnesses. It does not by itself prove W>=p^delta for p=1-e^(-1). For a minimal T with one shared row and one private row per color, if the shared row intersects all t colors of T, the assignment sum F is exactly 2: one private-only injection contributes 1, and t choices using the shared row each contribute 1/t. Thus replacing 2 by p^(-1)<2 in the per-cover assignment lemma is false. To reach the conjectured base one must exploit weighted averaging across different minimal covers or strengthen the selection procedure.

Also, deleting a list while preserving deficit need not increase the lower-bound difficulty monotonically: for s=2, the five edges of the six-vertex path have tau=3, delta=2, W=9/16. Removing an end edge gives the five-vertex path plus an isolate, tau=2, delta=2, W=5/8. Hence W can decrease when adjoining a list leaves delta unchanged.

## Source and classification

This is a self-contained independent proof of a universal 2^(-delta) bound, not a new complete solution. The abstract of Allagan et al. arXiv:2612.00371v1 gives Gamma_k>=2^(-k) for a related choice-number limit; full primary text and exact priority of this general weighted deficit inequality remain unconfirmed. The stronger conjectured base 1-e^(-1), rank-two sharp theorem, and all-rank exact deficit-one bound are described in [the dossier](../README.md). Independent review and source/priority gate pending.