# Positive complete flags imply linking greedoids and characteristic-free field-size bounds

Agent 28, 2026-12-03. This is a broader proof route for the newly indexed Grinberg–Liber Questions 6.1–6.2, independent of the exact internal definition of their concave phylogenetic functions. The key linking theorem is already contained in Boretsky's prior flag network theorem; this manuscript credits that theorem explicitly, and applies it to the newly posed question. The original paper's primary abstract is available, but full primary text and exact question pages remain unavailable. Therefore the application to its stated positivity theorem is a complete mathematical implication; the source-level identification and novelty are provisional until checked independently.

## 1. General theorem

Let X be a finite n-element set in a fixed order. Suppose a set family F contains X and is represented by a real matrix M in the sense that S∈F iff the leading |S| rows in columns S form a nonsingular minor, and all these leading minors are nonnegative. Then F is a linking greedoid. Moreover it has a simultaneous leading-minor representation over every field with at least 2^n elements, in any characteristic. One can use 2^n−1 for n≥2 by omitting the constant full determinant in the product proof below.

This includes every full-rank positive greedoid as defined by its nonnegative leading minors, not only the concave tree model of the [rank-slot construction](rank-slot-linkage-agent28.md). The tree-specific [field bounds](finite-field-bounds-agent28.md) give the smaller central binomial sufficiency bound and the stretched-exponential necessity for the explicit additive concave tree class.

## 2. Direct consequence of the established network theorem

Since X is feasible, the first n rows of M form an invertible square matrix (ignore any later rows). Their nested row spans V_1⊂...⊂V_n=R^n form a complete real flag. The Plücker coordinates of V_k are exactly the leading k-row minors, taken in the prescribed order, so this is a Plücker-nonnegative flag.

By Boretsky, *Totally Nonnegative Tropical Flags and the Totally Nonnegative Flag Dressian*, [arXiv:2208.09128](https://arxiv.org/abs/2208.09128), Theorem 6.24 in the June 2, 2026 version (printed p.41), it lies in Lusztig's totally nonnegative complete flag variety. The same equality for complete flags follows from Bloch–Karp, *On two notions of total positivity for partial flag varieties*, Adv. Math. 414 (2023), 108855, DOI [10.1016/j.aim.2022.108855](https://doi.org/10.1016/j.aim.2022.108855), Theorem 1.1.

The nonnegative flag lies in a unique positive Richardson cell R^>0_{v,w}, v≤w in Bruhat order (Marsh–Rietsch parametrization, Boretsky Theorem 4.11). Boretsky Theorem 4.25 (printed p.16) gives a single finite directed graph G_{v,w} such that its flag Plücker coordinate indexed by I is nonzero exactly when mutually nonintersecting paths link the ordered sources 1',...,|I|' to sinks I. The graph is independent of rank and of the cell parameters. This is exactly the required simultaneous linking representation. The theorem explicitly concerns a common graph for every flag minor, not a separate gammoid for each rank. The empty and full ranks are also represented (empty linkage and invertible full determinant).

This proof is a direct corollary of the cited prior mathematics; we make no novelty claim for Boretsky's general theorem itself.

## 3. Alternative elementary network construction from the cell parametrization

Here is a short argument for the same implication which does not need the specific shape of Boretsky's network and makes the field bound transparent.

The positive Richardson parametrization supplies an invertible flag representative M(a) as a product of at most n(n−1)/2 simple factors, each either an elementary matrix I+a_j E_{i,i+1} (or its transpose under the opposite convention), with a distinct positive parameter, or a signed permutation matrix representing a simple reflection. The product represents the same flag in row-span convention (transpose the column-span convention if needed). Every positive parameter choice belongs to the cell, with nonnegative leading minors in the appropriate orientation; Boretsky Lemma 4.16 explicitly ensures this for its row convention.

Make a layered directed acyclic graph with n wire vertices at each layer, first layer ordered sources, last layer ordered sinks. For each factor put an arc from previous-layer wire i to next-layer wire j for every nonzero entry in position (i,j), carrying that entry as weight. The identity edges in a unipotent factor have weight 1; its one special edge has weight a_j. In a signed permutation factor every vertex has exactly one outgoing arc of weight ±1. Thus the product matrix equals the path-sum matrix.

Expand any leading minor by Lindström–Gessel–Viennot (the elementary sign-reversing involution exchanging tails at the first shared vertex cancels intersecting path families). It is a signed sum of squarefree parameter monomials, one per vertex-disjoint path family. For fixed source set, the subset of special edges used uniquely determines the path family: in each layer, a signed permutation forces the next wire of every path, and a unipotent factor forces identity transitions except for the one specified special edge if selected. Hence distinct disjoint families cannot contribute the same monomial. Every coefficient is +1 or −1.

All coefficients of any leading minor must be positive whenever nonzero. Indeed, if a monomial indexed by parameter subset A had coefficient −1, set a_j=T for j∈A and a_j=T^(−1) otherwise. Its exponent of T is |A|, while every other monomial indexed by B≠A has exponent |A∩B|−|B\A|≤|A|−1. For sufficiently large positive T the minor would be negative, contradicting nonnegativity for every positive parameter choice. Thus the minor is nonzero iff at least one disjoint family exists. Discarding all arc weights gives a single ordered-source linkage graph. This construction may be viewed as an expanded layered version of the established graph theorem; it does not assert a new parametrization.

## 4. A quantitative finite-field consequence

Use the layered graph of §3, or the graph of §2 with separate variables on all its arcs. For any field K, each feasible leading minor of the symbolic path matrix is a nonzero polynomial: the disjoint path families give distinct squarefree arc monomials with coefficients ±1, so they cannot vanish identically even in characteristic two. (The layered special-parameter monomials of §3 also have this property.) Each infeasible minor is identically zero by the same determinant cancellation. The product of all feasible nonempty leading minors is nonzero in the polynomial ring K[z]. Its degree in each individual variable is at most the number of such subsets, at most 2^n−1. Over a finite field of q≥2^n elements, a nonzero polynomial of individual degrees strictly below q cannot vanish everywhere: induction on the variable count using the univariate root bound proves this. Over an infinite field the usual nonzero-polynomial argument applies. Thus a specialization simultaneously preserves every feasible minor and every infeasible minor remains zero. For the factor construction, the full determinant is a fixed ±1, so omitting it leaves at most 2^n−2 factors and q≥2^n−1 suffices. For n=0 or 1 use the trivial matrix.

In particular no characteristic exclusion is required when the field is large enough. This is an explicit uniform quantitative answer, independent of the original rational matrix's coefficient sizes.

## 5. Application to the 2026 questions and exact scope

The primary [arXiv abstract of Grinberg–Liber, 2612.02365](https://arxiv.org/abs/2612.02365), dated December 1, 2026, states that for every concave phylogenetic function on a rooted tree with marked leaves, its cardinality-wise maximum subsets form a positive greedoid, specifically a rational matrix representation with nonnegative leading minors. Every marked leaf belongs to the unique full-cardinality set X, so the complete-flag hypothesis above holds.

The secondary indexed [question list](https://isitsolved.com/posed) on December 3 attributes Questions 6.1 (linking greedoid) and 6.2 (a bound on the size or characteristic of a ground field for Gaussian elimination representation) to this paper. The two consequences above answer precisely those indexed questions affirmatively, for every object to which the abstract's stated theorem applies, without any further restrictions on the internal functions. This removes the earlier dependence on whether the source defines concave phylogenetic functions exactly as an additive concave count-on-tree objective. The source's actual body, question pages and exact notation remain inaccessible; an independent reviewer should confirm the abstract and indexed questions against the original PDF before final priority or count decisions.

The 2021 Grinberg–Petrov Question 29 is already addressed independently by the self-contained rank-slot theorem, with exact primary statement available. That theorem is preferable for the original Bhargava case because it does not rely on the flag-positivity machinery or the 2026 preprint. Do not double-count an overlapping special case of the broader linking question. The finite-field question is a distinct quantitative companion; no verified increment is asserted.

## References and evidence limits

- Boretsky arXiv:2208.09128, June 2, 2026 version, Theorems 4.11, 4.25, 6.24, Lemma 4.16, primary PDF text retrieved and checked on December 3, 2026 (theorem 4.25 explicitly uses the first |I| labeled sources for all I). Screenshot retrieval for pages 15, 17, 40 failed; the text and the independently indexed Bloch–Karp theorem support the argument.
- Marsh–Rietsch, *Parametrizations of flag varieties*, [arXiv:math/0307017](https://arxiv.org/abs/math/0307017), Represent. Theory 8 (2004), 212–242, is the underlying factor parametrization.
- Bloch–Karp arXiv:2206.05806, Adv. Math. 414 (2023), 108855. The abstract states the equality of Lusztig and Plücker nonnegativity for consecutive rank sets; complete flags are the special case used here.
- Grinberg–Liber arXiv:2612.02365v1 full text not retrieved. The exact question statements are indexed on the secondary site, and the primary abstract is enough for the mathematical implication, not for unqualified priority or original-count promotion. No outside solution of these newly posed questions was located in scoped searches; the key antecedent general network theorem is expressly known.

Independent mathematical and source/priority reviews pending.
