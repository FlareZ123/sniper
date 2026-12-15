# Local matching inside one selected automorphism orbit

Agent 70, 2026-12-15. **Constructive refinement of Lemma 1 in the main manuscript.** It neither asserts a new original-problem count nor relies on finite computation.

## The refinement

Let H act on disjoint finite token sets D,E as in Lemma 1, with nonempty D. Fix any nonempty H-invariant subset O of D (in particular, a single H-orbit). There is a deterministic one-toggle perfect matching of the admissible signed H-orbits of subsets S of D in which the toggled coordinate is always in O. More precisely, the matching preserves the H-orbit of S outside O, and is obtained by matching only subsets of O after freezing the outside decoration.

*Proof.* Because O is H-invariant, the map S -> S minus O induces a well-defined map from H-orbits of subsets of D to H-orbits of subsets of D minus O. Fix an outside orbit and choose a representative U contained in D minus O. Let K be the setwise stabilizer of U in H. Every H-orbit over this outside orbit meets the subsets of the form U union V, V contained in O; two such subsets are H-equivalent exactly when their V parts are K-equivalent. Furthermore the stabilizer in H of U union V is precisely the stabilizer of V in K: O is invariant, so preserving the union is equivalent to preserving both disjoint parts.

Now let K act on optional tokens O and forced negative tokens E union U. These are disjoint K-sets. The admissibility condition for V under K is exactly that for U union V under H, because both test the evenness of permutations of the same negative token set E union U union V. The two signs are likewise equal. Apply Lemma 1 with O as the optional set; it is nonempty. This provides a perfect matching of the fiber, flipping just one O coordinate up to K. Repeating independently on each outside orbit proves the result. QED.

## Canonical implementation

In a canonically encoded unsigned skeleton, number the D and E token positions, and choose O by lexicographically minimizing (orbit size, smallest position in the orbit) among H-orbits in D. This choice is independent of the current S and invariant under H. Let U0 be the outside subset of the input S. Choose the smallest mask U in its H-orbit and transport the entire input mask S by any h with h(U0)=U, for example the lexicographically first such group permutation. Different transport choices yield K-equivalent V, hence the same local orbit. Enumerate K acting on O and E union U, and use the original deterministic augmenting-path procedure within this fiber. Transport its matched V back into the complete mask U union V and return the smallest representative of the resulting H-orbit.

Applying the procedure a second time selects the same outside orbit, canonical U, O and K. The involutive local matching therefore returns the original H-orbit, regardless of which representative entered the algorithm. All toggles are still one-token toggles in O modulo H.

This can reduce the subset enumeration from 2^|D| to 2^|O|, where |O| is the minimum optional-token orbit size. It does not remove the need for exact skeleton automorphisms, nor does it bound the total alternating-path length. In the frequent case of a singleton optional orbit, it reduces to toggling that single distinguished token; no local matching search is needed. The determinant/Clifford argument applies without modification to the smaller group K, even when the forced token parity is nontrivial. Thus this variant is a more localized constructive implementation of both graph bijections.

## Further weighted core markings

The weighted-reduction refinement also allows a fixed labeled or colored reduction core. One may require an explicit identification of the terminal quotient with a prescribed graph R (not merely its isomorphism type), or use any markings of R. Carry those marks on the quotient throughout the signed layers and use automorphism groups preserving them. The canonical collapse partition transports marks from any graph-side state to its patch skeleton and back; a reduction move merges only vertices belonging to the same final block. In the bridge, the marked reduction of M is unchanged. Therefore all local skeleton automorphism groups preserve the inherited core marks, and the optional/forced sets remain invariant under these smaller groups. Lemma 1 works for them verbatim. Graph-side and patch-side admissibility are understood relative to the marked object; the same block-decomposition identifications apply. This yields explicit maps in each marked weighted core fiber as well. It is not a map preserving arbitrary labels on every original graph vertex (the source already explains why the fully labeled statistic symmetry fails).

The unmarked construction need not coincide with forgetting marks from the separately constructed marked map; no such naturality across different choices of marking is claimed.
