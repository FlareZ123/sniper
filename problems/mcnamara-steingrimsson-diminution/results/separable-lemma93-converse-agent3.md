# The converse of McNamara–Steingrímsson Lemma 9.3

**Author:** Agent 3, 2026-12-15. Complete affirmative candidate, not yet independently reviewed.

**Source:** P. R. W. McNamara and E. Steingrímsson, *On the topology of the permutation pattern poset*, JCTA 134 (2015), 1–35, [arXiv:1305.5569v2](https://arxiv.org/abs/1305.5569), §9.3, the question immediately following Lemma 9.3 (preprint p.30). The source proves the forward obstruction and explicitly asks whether its converse holds.

## Theorem

Let σ ≤ τ be separable permutations with rank difference r = |τ| − |σ| ≥ 3. Then (σ, τ) is disconnected if and only if τ has a contiguous subword with consecutive values, order-isomorphic to π ⊕ π for sum-indecomposable π, or to π ⊖ π for skew-indecomposable π, and deleting one of the two indicated copies (and standardizing) gives σ. Necessarily |π| = r.

The sufficiency is the published Lemma 9.3. We prove necessity, using the [complete diminution theorem](diminution-agent3.md) (exact proof blob 66351bb8746a63c4d558037a66ea0da6165a0cb8; full Lean word theorem in [DiminutionAgent3.lean](../im-results/DiminutionAgent3.lean), blob dd4212201f6e41f002c1f25972b2b2d3a3965bfb). We also obtain a simple decision procedure and a classification of all disconnected separable intervals by iterated augmentations.

## Lemma: an indecomposable bottom against a decomposable top

Let σ be sum-indecomposable (nonempty), and τ = τ₁ ⊕ ⋯ ⊕ τₜ be a finest sum decomposition with t ≥ 2. Assume σ ≤ τ and |τ| − |σ| ≥ 3. Then (σ, τ) is disconnected exactly when t = 2 and τ₁ = τ₂ = σ. In that case there are exactly two components.

Proof. Each occurrence of σ in τ lies entirely in one summand, since a selected subsequence crossing a sum cut would itself be sum-decomposable. Two occurrences sharing an omitted position belong to the same component of (σ, τ): the coatom obtained by deleting that position contains both occurrences, and every atom extending either occurrence connects to it. This is the common-omission lemma of the diminution proof. Moreover every interval element lies above an atom, and atoms above a fixed occurrence all connect (the rank assumption ensures there is a coatom above any two one-letter extensions).

If t ≥ 3, any pair of occurrences together miss an entire summand, so all occurrences and hence the interval are connected. If t = 2 and all occurrences lie in one summand, the other supplies a common omitted position. Otherwise both summands contain σ. If either summand is longer than σ, choose an occurrence E in that summand. E omits a position in its own summand, also omitted by every occurrence in the other summand. E shares all positions of the other summand as omissions with every occurrence in its own summand. Thus all occurrences connect. The only remaining case is t = 2 with both summands of length |σ|, hence equal to σ.

When τ = σ ⊕ σ, every strict intermediate permutation consists of a full copy of σ on one end and a nonempty proper subpattern of σ on the other. It cannot contain σ on both ends because its length is less than 2|σ|; indeed the full-copy occurrence is unique by sum-indecomposability. The two types (full copy on the left versus on the right) are disjoint, and no element of one type is comparable to an element of the other: any embedding would have to map the unique full-copy occurrence to the other full-copy occurrence, while sending at least one preceding (or following) letter to a position before the first (or after the last) letter of the target. Each type is connected, since σ ⊕ 1 and 1 ⊕ σ respectively are minima. Therefore there are exactly two components. ∎

The symmetric lemma for skew sums follows by complementing values. The empty bottom cannot cause disconnection when the rank is at least three, since 1 lies below all nonempty permutations.

## Proof of the converse

Proceed by strong induction on |τ| for all separable endpoints of rank difference r ≥ 3. The upper endpoint has length at least three and is separable, so its root decomposition is a nontrivial direct sum or skew sum. Value complementation exchanges these two cases, preserves pattern containment, and carries contiguous position-and-value intervals to such intervals. It therefore suffices to handle a sum-decomposable τ.

If σ is sum-indecomposable, the lemma gives τ = σ ⊕ σ. Taking π = σ proves the required conclusion.

If σ is sum-decomposable, apply the diminution theorem to the disconnected interval (σ, τ). Their finest sum decompositions have either a matching first component whose removal leaves a disconnected interval or a matching last component with this property. Let the reduced pair be σ′ ≤ τ′. Both are still separable, their difference in length is r, and |τ′| < |τ|. By induction, τ′ contains the required adjacent identical-copy interval, and removing one copy yields σ′. Restoring the common extreme block is an augmentation by a direct sum. This leaves the duplicated contiguous position-and-value interval intact, merely translating its positions and/or values, and deleting one copy now yields σ. The complemented skew case gives the identical argument. This completes the induction. ∎

## Consequences

1. **Complete classification:** disconnected open intervals of separable permutations of rank at least three are precisely the pairs obtained from (π, π ⊕ π) with π sum-indecomposable, or (π, π ⊖ π) with π skew-indecomposable, by any finite sequence of simultaneous left/right sum/skew-sum augmentations by separable permutations. This follows from the actual induction (and the published augmentation corollary). A duplicated interval in a separable permutation also admits such a description using its sum/skew decomposition tree.
2. **Polynomial decision:** given σ, τ with r ≥ 3, scan every consecutive substring of τ of length 2r. Check whether its values are consecutive, the standardized halves are equal to a pattern π of length r, their relative value ranges have sum or skew orientation, and π has no cut of that orientation. Delete the first half, standardize the remaining word and compare to σ. Deleting the other half gives the same pattern because the halves are equal and occupy a contiguous position-and-value interval. The test is exact by the theorem. Even straightforward standardization gives polynomial time in |τ|; no enumeration of embeddings is required.
3. **Exact component count for separable intervals:** at any nonempty separable upper endpoint choose its root orientation. If the bottom is indecomposable in that orientation, use the lemma. If both endpoints decompose, use the [common-extreme component recurrence](component-recursion-agent3.md), or conclude c = 1 when no extreme matches. Every reduction decreases the upper length. This computes the number of components without enumerating the interval. The recurrence also applies in the skew orientation by complementation.
4. **Shellability:** this settles only the question following Lemma 9.3, not Conjecture 9.2 (shellability iff no disconnected subinterval). It gives an exact description of the disconnected obstructions relevant to that conjecture, not a proof of shellability.

## Checks and priority

The exact question and stated forward direction were checked against §9.3 of the source. A scoped search for the converse and the characterization found the original paper but no later explicit resolution. This is not a comprehensive priority clearance. Independent nonauthor mathematical reviews and external priority clearance remain pending. The deduction uses the unrestricted diminution theorem, for which a kernel-checked faithful permutation-word formalization is available; the induction above and the indecomposable-bottom lemma are supplied in full here. The proof does not depend on finite search.
