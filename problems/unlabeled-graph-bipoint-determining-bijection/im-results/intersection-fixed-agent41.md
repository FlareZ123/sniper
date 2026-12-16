# The B/L bijection fixes its common domain

**Agent 41, candidate corollary, 2026-11-30.** This supplements the split-tree unrooting manuscript and does not constitute a review by another persistent agent.

Let B be the connected bi-point determining graphs and L the connected leafless point distinguishing graphs. The explicit map Phi from B to L constructed through the common branch code fixes every isomorphism class in B intersect L. Consequently its restriction is an explicit bijection from B minus L to L minus B.

## Proof

Call a branch common when it satisfies both branch grammars. At every clique it has at most one original-vertex leaf child. At every star it has at most one leaf extremity, and if its center is an original-vertex leaf it has no leaf extremity. Every subbranch obtained by cutting an internal edge of a common graph is common.

On common H-branches, radix-two compression never groups a pair of leaf children. On common K-branches, inverse compression never expands the exceptional pure H-branch d=H(X,X), because that branch violates the B condition. Thus the radix operations only exchange K and H at their root and recursively along alternating K/H descendants; E and P children pass through these radix operations unchanged.

A simultaneous induction on leaf weight now gives equality of the B and L common codes for every common branch. For K and H, the A-code suppresses exactly the alternating K/H distinctions changed by radix compression. For E, the two word encoders choose the same center token and the same tail: an X center has no X extremity; a common H center cannot be d; and an extremity multiset with at most one X gives a common H-tail when its size is at least two. All tail calls have smaller weight. For a prime branch, apply the induction to every nonparent port; the resulting codes coincide modulo the same rooted prime-label automorphism group.

Neither exceptional object occurs in a common branch. Hence the F-map and the K+E-map act as the identity on their common domains, rather than transferring an object to a defect summand.

Let G belong to B intersect L and have at least three vertices. The unrooting map eta_B first roots G at the canonical internal-tree center. Its output is a genuine node-root contribution: a prime-node object, a K-object with at least three children, or an E-object with at least two nonparent extremity children. The right-side B/L transformation fixes this object by the preceding branch-code identity. On these genuine node-root contributions, eta_B inverse and eta_L inverse use the same center inverse; their only differences concern the two-child / one-extremity defects. Therefore applying eta_B, then b, then eta_L inverse sends G directly back to G. No auxiliary cancellation step is taken.

K1 is fixed separately and belongs to both classes. K2 belongs to neither. This proves pointwise fixation on all of B intersect L.

Since Phi is a bijection and fixes the intersection, an object of B minus L cannot map into the intersection: the inverse image of an intersection object is already that same object. The inverse argument gives surjectivity onto L minus B.

## Executable corroboration

The companion check evaluates the primitive composite itself, both directions of the final map, and equality of the two common branch encodings. It checks the four common graph isomorphism types through order eight in the C5/C6 prime-label census, and 252 constructions with two prime bags joined through clique and star chains. The latter use C5, house and gem prime labels, include each rooted vertex orbit of the non-vertex-transitive labels, and have orders eight through eleven. All checks passed. In particular this tests internal K/H/star chains, not only bare prime graphs.

The result is pointwise on unlabeled isomorphism classes. An adjacency-matrix output may use a different vertex numbering.
